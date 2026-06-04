import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sqflite/sqflite.dart';
import '../../../core/database/db_service.dart';
import '../../../shared/models/enums.dart';
import '../../../shared/models/player.dart';
import '../../../shared/models/match_event.dart';
import '../../../shared/models/player_career_stats.dart';
import '../../../shared/utils/fantasy_rules.dart';
import 'player_repository.dart';
import 'team_repository.dart';

class PlayerStatsRepository {
  PlayerStatsRepository(this._db);

  final Future<Database> _db;

  /// Watch rankings for a specific sport.
  Stream<List<PlayerCareerStats>> watchRankings(SportType sport) async* {
    while (true) {
      yield await getRankings(sport);
      await Future<void>.delayed(const Duration(seconds: 1));
    }
  }

  /// Watch career stats for a single player.
  Stream<PlayerCareerStats?> watchPlayerCareerStats(String playerId) async* {
    while (true) {
      yield await getPlayerCareerStats(playerId);
      await Future<void>.delayed(const Duration(seconds: 1));
    }
  }

  /// Fetches rankings for a given sport sorted by fantasy points.
  Future<List<PlayerCareerStats>> getRankings(SportType sport) async {
    final db = await _db;
    
    // 1. Fetch all teams of this sport
    final teamRows = await db.query(
      'teams',
      where: 'sport = ?',
      whereArgs: [sport.name],
    );
    final teamsMap = {for (final row in teamRows) row['id']! as String: row['name']! as String};
    if (teamsMap.isEmpty) return [];

    // 2. Fetch all players on these teams
    final teamIds = teamsMap.keys.toList();
    final placeholders = List.filled(teamIds.length, '?').join(',');
    final playerRows = await db.query(
      'players',
      where: 'team_id IN ($placeholders)',
      whereArgs: teamIds,
    );
    
    final players = playerRows.map((row) => Player(
      id: row['id']! as String,
      teamId: row['team_id']! as String,
      name: row['name']! as String,
      jerseyNumber: row['jersey_number']! as int,
      position: row['position'] as String?,
      createdAt: DateTime.parse(row['created_at']! as String),
    )).toList();

    // 3. Fetch all active match events for these players/matches
    final eventRows = await db.rawQuery('''
      SELECT me.* FROM match_events me
      JOIN matches m ON me.match_id = m.id
      WHERE m.sport = ? AND me.is_undone = 0
    ''', [sport.name]);

    final events = eventRows.map((row) => MatchEvent(
      id: row['id']! as String,
      matchId: row['match_id']! as String,
      playerId: row['player_id'] as String?,
      teamId: row['team_id'] as String?,
      eventType: MatchEventType.values.byName(row['event_type']! as String),
      value: row['value']! as int,
      timestamp: DateTime.parse(row['timestamp']! as String),
      isUndone: (row['is_undone']! as int) == 1,
      metadata: row['metadata'] as String?,
    )).toList();

    // 4. Compile stats for each player
    final list = <PlayerCareerStats>[];
    for (final player in players) {
      final teamName = teamsMap[player.teamId] ?? 'Unknown Team';
      final playerStats = _compileStatsForPlayer(player, teamName, events);
      list.add(playerStats);
    }

    // Sort by fantasy points descending, then name ascending
    list.sort((a, b) {
      final comp = b.fantasyPoints.compareTo(a.fantasyPoints);
      if (comp != 0) return comp;
      return a.player.name.compareTo(b.player.name);
    });

    return list;
  }

  /// Fetches career stats for a single player.
  Future<PlayerCareerStats?> getPlayerCareerStats(String playerId) async {
    final db = await _db;
    
    // 1. Fetch player
    final pRows = await db.query('players', where: 'id = ?', whereArgs: [playerId]);
    if (pRows.isEmpty) return null;
    final row = pRows.first;
    final player = Player(
      id: row['id']! as String,
      teamId: row['team_id']! as String,
      name: row['name']! as String,
      jerseyNumber: row['jersey_number']! as int,
      position: row['position'] as String?,
      createdAt: DateTime.parse(row['created_at']! as String),
    );

    // 2. Fetch team name
    final tRows = await db.query('teams', where: 'id = ?', whereArgs: [player.teamId]);
    final teamName = tRows.isNotEmpty ? (tRows.first['name']! as String) : 'Unknown Team';

    // 3. Fetch all events involving player
    final eventRows = await db.query(
      'match_events',
      where: '(player_id = ? OR metadata = ?) AND is_undone = 0',
      whereArgs: [playerId, playerId],
    );
    final events = eventRows.map((row) => MatchEvent(
      id: row['id']! as String,
      matchId: row['match_id']! as String,
      playerId: row['player_id'] as String?,
      teamId: row['team_id'] as String?,
      eventType: MatchEventType.values.byName(row['event_type']! as String),
      value: row['value']! as int,
      timestamp: DateTime.parse(row['timestamp']! as String),
      isUndone: (row['is_undone']! as int) == 1,
      metadata: row['metadata'] as String?,
    )).toList();

    return _compileStatsForPlayer(player, teamName, events);
  }

  /// Core helper to compile stats from lists of events.
  PlayerCareerStats _compileStatsForPlayer(
    Player player,
    String teamName,
    List<MatchEvent> allEvents,
  ) {
    // Filter events involving this player as scorer/batsman
    final scoringEvents = allEvents.where((e) => e.playerId == player.id).toList();
    // Filter events involving this player as bowler (in metadata)
    final bowlingEvents = allEvents.where((e) => e.metadata == player.id).toList();

    final matchesInvolved = <String>{};
    for (final e in scoringEvents) {
      matchesInvolved.add(e.matchId);
    }
    for (final e in bowlingEvents) {
      matchesInvolved.add(e.matchId);
    }

    // --- CRICKET ---
    var cricketRuns = 0;
    var cricketBallsFaced = 0;
    var cricketFours = 0;
    var cricketSixes = 0;
    var isDismissed = false;

    // We can count how many runs are batsman runs: run1, run2, run3, run4, run6
    for (final e in scoringEvents) {
      if (e.eventType == MatchEventType.run1 ||
          e.eventType == MatchEventType.run2 ||
          e.eventType == MatchEventType.run3 ||
          e.eventType == MatchEventType.run4 ||
          e.eventType == MatchEventType.run6 ||
          e.eventType == MatchEventType.run0) {
        if (e.eventType != MatchEventType.run0 && e.eventType != MatchEventType.wicket) {
          cricketRuns += e.value;
        }
        cricketBallsFaced++;
        if (e.eventType == MatchEventType.run4) cricketFours++;
        if (e.eventType == MatchEventType.run6) cricketSixes++;
      } else if (e.eventType == MatchEventType.noBall) {
        // No-balls face a ball, but batsman only gets credit for runs scored off the bat (value - 1)
        cricketBallsFaced++;
        if (e.value > 1) {
          final batRuns = e.value - 1;
          cricketRuns += batRuns;
          if (batRuns == 4) cricketFours++;
          if (batRuns == 6) cricketSixes++;
        }
      } else if (e.eventType == MatchEventType.bye || e.eventType == MatchEventType.legBye) {
        // Byes/legbyes face a ball, but 0 runs go to batsman
        cricketBallsFaced++;
      } else if (e.eventType == MatchEventType.wicket) {
        cricketBallsFaced++;
        isDismissed = true;
      }
    }

    var cricketBallsBowled = 0;
    var cricketRunsConceded = 0;
    var cricketWickets = 0;
    
    for (final e in bowlingEvents) {
      final isExtraBall = e.eventType == MatchEventType.wide || e.eventType == MatchEventType.noBall;
      
      if (!isExtraBall && e.eventType != MatchEventType.penalty && e.eventType != MatchEventType.undo) {
        cricketBallsBowled++;
      }

      if (e.eventType == MatchEventType.wicket) {
        cricketWickets++;
      } else if (e.eventType != MatchEventType.bye &&
                 e.eventType != MatchEventType.legBye &&
                 e.eventType != MatchEventType.penalty &&
                 e.eventType != MatchEventType.undo) {
        cricketRunsConceded += e.value;
      }
    }

    // Maiden calculation
    var cricketMaidens = 0;
    final bowlerEventsByMatch = <String, List<MatchEvent>>{};
    for (final e in bowlingEvents) {
      bowlerEventsByMatch.putIfAbsent(e.matchId, () => []).add(e);
    }
    for (final matchEvents in bowlerEventsByMatch.values) {
      matchEvents.sort((a, b) => a.timestamp.compareTo(b.timestamp));
      cricketMaidens += _calculateMaidensForMatch(matchEvents);
    }

    // --- FOOTBALL ---
    var footballGoals = 0;
    var footballYellow = 0;
    var footballRed = 0;

    for (final e in scoringEvents) {
      if (e.eventType == MatchEventType.goal) footballGoals++;
      if (e.eventType == MatchEventType.yellowCard) footballYellow++;
      if (e.eventType == MatchEventType.redCard) footballRed++;
    }

    // --- BASKETBALL ---
    var basketballPoints = 0;
    var basketballFouls = 0;
    var basketballTwoPointer = 0;
    var basketballThreePointer = 0;
    var basketballFreeThrow = 0;

    for (final e in scoringEvents) {
      if (e.eventType == MatchEventType.twoPointer) {
        basketballPoints += 2;
        basketballTwoPointer++;
      } else if (e.eventType == MatchEventType.threePointer) {
        basketballPoints += 3;
        basketballThreePointer++;
      } else if (e.eventType == MatchEventType.freeThrow) {
        basketballPoints += 1;
        basketballFreeThrow++;
      } else if (e.eventType == MatchEventType.foul) {
        basketballFouls++;
      }
    }

    // --- FANTASY POINTS ---
    // Calculate per match points to apply bonuses correctly
    var totalFantasyPoints = 0.0;

    // Group scoring events by match to compute match-specific milestones
    final scoringEventsByMatch = <String, List<MatchEvent>>{};
    for (final e in scoringEvents) {
      scoringEventsByMatch.putIfAbsent(e.matchId, () => []).add(e);
    }

    final uniqueMatches = matchesInvolved.toList();
    for (final mId in uniqueMatches) {
      final mScoring = scoringEventsByMatch[mId] ?? [];
      final mBowling = bowlerEventsByMatch[mId] ?? [];

      // Calculate Cricket Match Points
      var mRuns = 0;
      var mFours = 0;
      var mSixes = 0;
      var mBallsFaced = 0;
      var mIsDismissed = false;

      for (final e in mScoring) {
        if (e.eventType == MatchEventType.run1 ||
            e.eventType == MatchEventType.run2 ||
            e.eventType == MatchEventType.run3 ||
            e.eventType == MatchEventType.run4 ||
            e.eventType == MatchEventType.run6 ||
            e.eventType == MatchEventType.run0) {
          if (e.eventType != MatchEventType.run0) mRuns += e.value;
          mBallsFaced++;
          if (e.eventType == MatchEventType.run4) mFours++;
          if (e.eventType == MatchEventType.run6) mSixes++;
        } else if (e.eventType == MatchEventType.noBall) {
          mBallsFaced++;
          if (e.value > 1) {
            final batRuns = e.value - 1;
            mRuns += batRuns;
            if (batRuns == 4) mFours++;
            if (batRuns == 6) mSixes++;
          }
        } else if (e.eventType == MatchEventType.bye || e.eventType == MatchEventType.legBye) {
          mBallsFaced++;
        } else if (e.eventType == MatchEventType.wicket) {
          mBallsFaced++;
          mIsDismissed = true;
        }
      }

      var mWickets = 0;
      for (final e in mBowling) {
        if (e.eventType == MatchEventType.wicket) mWickets++;
      }
      final mMaidens = _calculateMaidensForMatch(mBowling);

      totalFantasyPoints += FantasyRules.calculateCricketPoints(
        runs: mRuns,
        fours: mFours,
        sixes: mSixes,
        wickets: mWickets,
        maidens: mMaidens,
        ballsFaced: mBallsFaced,
        isDismissed: mIsDismissed,
      );

      // Calculate Football Match Points
      var mGoals = 0;
      var mYellow = 0;
      var mRed = 0;
      for (final e in mScoring) {
        if (e.eventType == MatchEventType.goal) mGoals++;
        if (e.eventType == MatchEventType.yellowCard) mYellow++;
        if (e.eventType == MatchEventType.redCard) mRed++;
      }
      totalFantasyPoints += FantasyRules.calculateFootballPoints(
        goals: mGoals,
        yellowCards: mYellow,
        redCards: mRed,
      );

      // Calculate Basketball Match Points
      var mPts = 0;
      var m3p = 0;
      var mFouls = 0;
      for (final e in mScoring) {
        if (e.eventType == MatchEventType.twoPointer) {
          mPts += 2;
        } else if (e.eventType == MatchEventType.threePointer) {
          mPts += 3;
          m3p++;
        } else if (e.eventType == MatchEventType.freeThrow) {
          mPts += 1;
        } else if (e.eventType == MatchEventType.foul) {
          mFouls++;
        }
      }
      totalFantasyPoints += FantasyRules.calculateBasketballPoints(
        points: mPts,
        threePointersMade: m3p,
        fouls: mFouls,
      );
    }

    return PlayerCareerStats(
      player: player,
      teamName: teamName,
      matchesPlayed: matchesInvolved.length,
      fantasyPoints: totalFantasyPoints,
      cricketRuns: cricketRuns,
      cricketBallsFaced: cricketBallsFaced,
      cricketFours: cricketFours,
      cricketSixes: cricketSixes,
      cricketBallsBowled: cricketBallsBowled,
      cricketRunsConceded: cricketRunsConceded,
      cricketWickets: cricketWickets,
      cricketMaidens: cricketMaidens,
      footballGoals: footballGoals,
      footballYellowCards: footballYellow,
      footballRedCards: footballRed,
      basketballPoints: basketballPoints,
      basketballFouls: basketballFouls,
      basketballTwoPointers: basketballTwoPointer,
      basketballThreePointers: basketballThreePointer,
      basketballFreeThrows: basketballFreeThrow,
    );
  }

  /// Internal helper to calculate maidens from a list of chronologically sorted bowling events in a match.
  int _calculateMaidensForMatch(List<MatchEvent> sortedMatchBowlingEvents) {
    var maidens = 0;
    var validBallsInOver = 0;
    var runsInOver = 0;

    for (final event in sortedMatchBowlingEvents) {
      final isExtraBall = event.eventType == MatchEventType.wide || event.eventType == MatchEventType.noBall;

      var runsConceded = 0;
      if (event.eventType != MatchEventType.bye &&
          event.eventType != MatchEventType.legBye &&
          event.eventType != MatchEventType.wicket &&
          event.eventType != MatchEventType.penalty &&
          event.eventType != MatchEventType.undo) {
        runsConceded = event.value;
      }

      runsInOver += runsConceded;

      if (!isExtraBall && event.eventType != MatchEventType.penalty && event.eventType != MatchEventType.undo) {
        validBallsInOver++;
        if (validBallsInOver == 6) {
          if (runsInOver == 0) {
            maidens++;
          }
          validBallsInOver = 0;
          runsInOver = 0;
        }
      }
    }
    return maidens;
  }
}

/// Provider for PlayerStatsRepository
final playerStatsRepositoryProvider = Provider<PlayerStatsRepository>(
  (ref) => PlayerStatsRepository(DbService.instance.database),
);

/// Watch rankings provider
final rankingsProvider = StreamProvider.family<List<PlayerCareerStats>, SportType>((ref, sport) {
  final repo = ref.watch(playerStatsRepositoryProvider);
  return repo.watchRankings(sport);
});

/// Watch player career stats provider
final playerCareerStatsProvider = StreamProvider.family<PlayerCareerStats?, String>((ref, playerId) {
  final repo = ref.watch(playerStatsRepositoryProvider);
  return repo.watchPlayerCareerStats(playerId);
});
