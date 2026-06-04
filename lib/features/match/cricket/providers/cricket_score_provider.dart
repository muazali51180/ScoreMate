import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sqflite/sqflite.dart';
import 'package:uuid/uuid.dart';

import 'package:scoremate/core/database/db_service.dart';
import 'package:scoremate/features/match/providers/match_event_provider.dart';
import 'package:scoremate/shared/models/cricket_extras.dart';
import 'package:scoremate/shared/models/cricket_innings.dart';
import 'package:scoremate/shared/models/enums.dart';

/// Cricket scoring state for a match, including active batsmen and bowler.
class CricketScoreState {
  const CricketScoreState({
    required this.matchId,
    this.innings = const [],
    this.currentInningsIndex = 0,
    this.errorMessage,
    this.strikerId,
    this.nonStrikerId,
    this.bowlerId,
  });

  final String matchId;
  final List<CricketInnings> innings;
  final int currentInningsIndex;
  final String? errorMessage;
  final String? strikerId;
  final String? nonStrikerId;
  final String? bowlerId;

  CricketInnings? get currentInnings => innings.isEmpty
      ? null
      : innings[currentInningsIndex.clamp(0, innings.length - 1)];

  CricketScoreState copyWith({
    List<CricketInnings>? innings,
    int? currentInningsIndex,
    String? errorMessage,
    bool clearError = false,
    String? strikerId,
    String? nonStrikerId,
    String? bowlerId,
    bool clearStriker = false,
    bool clearNonStriker = false,
    bool clearBowler = false,
  }) {
    return CricketScoreState(
      matchId: matchId,
      innings: innings ?? this.innings,
      currentInningsIndex: currentInningsIndex ?? this.currentInningsIndex,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      strikerId: clearStriker ? null : (strikerId ?? this.strikerId),
      nonStrikerId: clearNonStriker ? null : (nonStrikerId ?? this.nonStrikerId),
      bowlerId: clearBowler ? null : (bowlerId ?? this.bowlerId),
    );
  }
}

/// Loads and updates cricket innings in SQLite.
class CricketScoreNotifier extends FamilyAsyncNotifier<CricketScoreState, String> {
  static const _uuid = Uuid();

  String get _matchId => arg;

  Future<Database> get _db => DbService.instance.database;

  @override
  Future<CricketScoreState> build(String matchId) => _load(matchId);

  Future<CricketScoreState> _load(String matchId) async {
    final db = await _db;
    final rows = await db.query(
      'cricket_innings',
      where: 'match_id = ?',
      whereArgs: [matchId],
      orderBy: 'innings_number ASC',
    );
    final innings = rows.map(_inningsFromRow).toList();
    return CricketScoreState(
      matchId: matchId,
      innings: innings,
      currentInningsIndex: innings.isEmpty ? 0 : innings.length - 1,
    );
  }

  /// Ensures at least one innings exists for [battingTeamId].
  Future<void> startInnings({
    required String battingTeamId,
    required int inningsNumber,
  }) async {
    final current = state.valueOrNull;
    if (current == null) return;

    final innings = CricketInnings(
      id: _uuid.v4(),
      matchId: _matchId,
      battingTeamId: battingTeamId,
      inningsNumber: inningsNumber,
    );
    final db = await _db;
    await db.insert('cricket_innings', _inningsToRow(innings));
    final updated = [...current.innings, innings];
    state = AsyncData(
      current.copyWith(
        innings: updated,
        currentInningsIndex: updated.length - 1,
        clearError: true,
      ),
    );
  }

  void setStriker(String? id) {
    final current = state.valueOrNull;
    if (current == null) return;
    state = AsyncData(current.copyWith(
      strikerId: id,
      clearStriker: id == null,
    ));
  }

  void setNonStriker(String? id) {
    final current = state.valueOrNull;
    if (current == null) return;
    state = AsyncData(current.copyWith(
      nonStrikerId: id,
      clearNonStriker: id == null,
    ));
  }

  void setBowler(String? id) {
    final current = state.valueOrNull;
    if (current == null) return;
    state = AsyncData(current.copyWith(
      bowlerId: id,
      clearBowler: id == null,
    ));
  }

  void swapBatsmen() {
    final current = state.valueOrNull;
    if (current == null) return;
    state = AsyncData(current.copyWith(
      strikerId: current.nonStrikerId,
      nonStrikerId: current.strikerId,
    ));
  }

  /// Records a ball outcome and persists immediately.
  Future<void> recordBall({
    required MatchEventType eventType,
    required int runs,
    bool countsBall = true,
  }) async {
    final current = state.valueOrNull;
    final innings = current?.currentInnings;
    if (current == null || innings == null) return;

    var updated = innings.copyWith(totalRuns: innings.totalRuns + runs);

    if (eventType == MatchEventType.wicket) {
      updated = updated.copyWith(wickets: updated.wickets + 1);
      final fow = FallOfWicket(
        wicketNumber: updated.wickets,
        runsAtFall: updated.totalRuns,
        batsmanId: current.strikerId ?? 'Unknown Player',
        oversAtFall: updated.overs + (updated.balls / 10.0),
      );
      updated = updated.copyWith(
        fallOfWickets: [...updated.fallOfWickets, fow],
      );
    }

    var overCompleted = false;
    if (countsBall) {
      var balls = updated.balls + 1;
      var overs = updated.overs;
      if (balls >= 6) {
        balls = 0;
        overs += 1;
        overCompleted = true;
      }
      updated = updated.copyWith(overs: overs, balls: balls);
    }

    updated = _applyExtras(updated, eventType, runs);
    await _saveInnings(updated);

    await ref.read(matchEventsProvider(_matchId).notifier).logEvent(
          eventType: eventType,
          value: runs,
          playerId: current.strikerId,
          teamId: innings.battingTeamId,
          metadata: current.bowlerId,
        );

    final list = List<CricketInnings>.from(current.innings);
    list[current.currentInningsIndex] = updated;

    var newStrikerId = current.strikerId;
    var newNonStrikerId = current.nonStrikerId;
    var newBowlerId = current.bowlerId;

    if (eventType == MatchEventType.wicket) {
      newStrikerId = null;
    } else {
      if (runs == 1 || runs == 3) {
        final temp = newStrikerId;
        newStrikerId = newNonStrikerId;
        newNonStrikerId = temp;
      }
    }

    if (overCompleted) {
      final temp = newStrikerId;
      newStrikerId = newNonStrikerId;
      newNonStrikerId = temp;
      newBowlerId = null;
    }

    state = AsyncData(current.copyWith(
      innings: list,
      strikerId: newStrikerId,
      nonStrikerId: newNonStrikerId,
      bowlerId: newBowlerId,
      clearStriker: newStrikerId == null,
      clearBowler: newBowlerId == null,
      clearError: true,
    ));
  }

  CricketInnings _applyExtras(
    CricketInnings innings,
    MatchEventType type,
    int runs,
  ) {
    final extras = innings.extras;
    switch (type) {
      case MatchEventType.wide:
        return innings.copyWith(
          extras: extras.copyWith(wides: extras.wides + runs),
        );
      case MatchEventType.noBall:
        return innings.copyWith(
          extras: extras.copyWith(noBalls: extras.noBalls + runs),
        );
      case MatchEventType.bye:
        return innings.copyWith(
          extras: extras.copyWith(byes: extras.byes + runs),
        );
      case MatchEventType.legBye:
        return innings.copyWith(
          extras: extras.copyWith(legByes: extras.legByes + runs),
        );
      default:
        return innings;
    }
  }

  /// Reverts the last ball via the shared event undo trail.
  Future<void> undoLastBall() async {
    final undone =
        await ref.read(matchEventsProvider(_matchId).notifier).undoLast();
    if (undone == null) return;
    state = await AsyncValue.guard(() => _load(_matchId));
  }

  Future<void> refresh() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() => _load(_matchId));
  }

  Future<void> _saveInnings(CricketInnings innings) async {
    final db = await _db;
    await db.update(
      'cricket_innings',
      _inningsToRow(innings),
      where: 'id = ?',
      whereArgs: [innings.id],
    );
  }

  CricketInnings _inningsFromRow(Map<String, Object?> row) {
    return CricketInnings(
      id: row['id']! as String,
      matchId: row['match_id']! as String,
      battingTeamId: row['batting_team_id']! as String,
      inningsNumber: row['innings_number']! as int,
      totalRuns: row['total_runs']! as int,
      wickets: row['wickets']! as int,
      overs: row['overs']! as int,
      balls: row['balls']! as int,
      extras: CricketExtras.fromJson(
        DbService.decodeJson(row['extras_json']! as String)
            as Map<String, dynamic>,
      ),
      partnerships: (DbService.decodeJson(row['partnerships_json']! as String)
              as List)
          .map((e) => Partnership.fromJson(e as Map<String, dynamic>))
          .toList(),
      fallOfWickets:
          (DbService.decodeJson(row['fall_of_wickets_json']! as String) as List)
              .map((e) => FallOfWicket.fromJson(e as Map<String, dynamic>))
              .toList(),
    );
  }

  Map<String, Object?> _inningsToRow(CricketInnings innings) => {
        'id': innings.id,
        'match_id': innings.matchId,
        'batting_team_id': innings.battingTeamId,
        'innings_number': innings.inningsNumber,
        'total_runs': innings.totalRuns,
        'wickets': innings.wickets,
        'overs': innings.overs,
        'balls': innings.balls,
        'extras_json': DbService.encodeJson(innings.extras.toJson()),
        'partnerships_json': DbService.encodeJson(
          innings.partnerships.map((p) => p.toJson()).toList(),
        ),
        'fall_of_wickets_json': DbService.encodeJson(
          innings.fallOfWickets.map((f) => f.toJson()).toList(),
        ),
      };
}

/// Cricket score provider keyed by match id.
final cricketScoreProvider = AsyncNotifierProvider.family<
    CricketScoreNotifier, CricketScoreState, String>(
  CricketScoreNotifier.new,
);
