import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sqflite/sqflite.dart';

import 'package:scoremate/core/database/db_service.dart';
import 'package:scoremate/features/match/providers/match_event_provider.dart';
import 'package:scoremate/shared/models/basketball_match_data.dart';
import 'package:scoremate/shared/models/enums.dart';

/// Manages basketball scores, fouls, and timeouts in SQLite.
class BasketballScoreNotifier
    extends FamilyAsyncNotifier<BasketballMatchData, String> {
  String get _matchId => arg;

  Future<Database> get _db => DbService.instance.database;

  @override
  Future<BasketballMatchData> build(String matchId) => _loadOrCreate(matchId);

  Future<BasketballMatchData> _loadOrCreate(String matchId) async {
    final db = await _db;
    final rows = await db.query(
      'basketball_match_data',
      where: 'match_id = ?',
      whereArgs: [matchId],
    );
    if (rows.isNotEmpty) return _fromRow(rows.first);

    final data = BasketballMatchData(
      matchId: matchId,
      quarters: [
        const QuarterScore(quarter: 1),
      ],
    );
    await db.insert('basketball_match_data', _toRow(data));
    return data;
  }

  Future<void> _persist(BasketballMatchData data) async {
    final db = await _db;
    await db.update(
      'basketball_match_data',
      _toRow(data),
      where: 'match_id = ?',
      whereArgs: [_matchId],
    );
    state = AsyncData(data);
  }

  /// Adds points for a team and logs the scoring event.
  Future<void> addScore({
    required bool isTeam1,
    required MatchEventType type,
    required int points,
    String? playerId,
  }) async {
    final data = state.valueOrNull;
    if (data == null) return;

    var team1Total = data.team1Total;
    var team2Total = data.team2Total;
    if (isTeam1) {
      team1Total += points;
    } else {
      team2Total += points;
    }

    final quarters = List<QuarterScore>.from(data.quarters);
    final qIndex = data.currentQuarter - 1;
    if (qIndex < quarters.length) {
      final q = quarters[qIndex];
      quarters[qIndex] = isTeam1
          ? q.copyWith(team1Points: q.team1Points + points)
          : q.copyWith(team2Points: q.team2Points + points);
    }

    final updated = data.copyWith(
      team1Total: team1Total,
      team2Total: team2Total,
      quarters: quarters,
    );
    await _persist(updated);
    await ref.read(matchEventsProvider(_matchId).notifier).logEvent(
          eventType: type,
          value: points,
          playerId: playerId,
          teamId: isTeam1 ? 'team1' : 'team2',
        );
  }

  Future<void> addFoul({required bool isTeam1, String? playerId}) async {
    final data = state.valueOrNull;
    if (data == null) return;
    final updated = isTeam1
        ? data.copyWith(team1Fouls: data.team1Fouls + 1)
        : data.copyWith(team2Fouls: data.team2Fouls + 1);
    await _persist(updated);
    await ref.read(matchEventsProvider(_matchId).notifier).logEvent(
          eventType: MatchEventType.foul,
          playerId: playerId,
          teamId: isTeam1 ? 'team1' : 'team2',
        );
  }

  Future<void> useTimeout({required bool isTeam1}) async {
    final data = state.valueOrNull;
    if (data == null) return;
    if (isTeam1 && data.team1Timeouts <= 0) return;
    if (!isTeam1 && data.team2Timeouts <= 0) return;

    final updated = isTeam1
        ? data.copyWith(team1Timeouts: data.team1Timeouts - 1)
        : data.copyWith(team2Timeouts: data.team2Timeouts - 1);
    await _persist(updated);
    await ref.read(matchEventsProvider(_matchId).notifier).logEvent(
          eventType: MatchEventType.timeout,
          teamId: isTeam1 ? 'team1' : 'team2',
        );
  }

  Future<void> startNextQuarter() async {
    final data = state.valueOrNull;
    if (data == null) return;

    final quarters = List<QuarterScore>.from(data.quarters);
    final currentIdx = data.currentQuarter - 1;
    if (currentIdx < quarters.length) {
      quarters[currentIdx] = quarters[currentIdx].copyWith(completed: true);
    }

    final nextQuarter = data.currentQuarter + 1;
    quarters.add(QuarterScore(quarter: nextQuarter));

    await _persist(
      data.copyWith(
        quarters: quarters,
        currentQuarter: nextQuarter,
        quarterElapsedSeconds: 0,
        team1Fouls: 0,
        team2Fouls: 0,
      ),
    );
  }

  Future<void> setPaused(bool paused) async {
    final data = state.valueOrNull;
    if (data == null) return;
    await _persist(data.copyWith(isPaused: paused));
  }

  Future<void> syncQuarterElapsed(int seconds) async {
    final data = state.valueOrNull;
    if (data == null || data.quarterElapsedSeconds == seconds) return;
    await _persist(data.copyWith(quarterElapsedSeconds: seconds));
  }

  Future<void> undoLast() async {
    await ref.read(matchEventsProvider(_matchId).notifier).undoLast();
    state = await AsyncValue.guard(() => _loadOrCreate(_matchId));
  }

  BasketballMatchData _fromRow(Map<String, Object?> row) {
    return BasketballMatchData(
      matchId: row['match_id']! as String,
      quarters: (DbService.decodeJson(row['quarters_json']! as String) as List)
          .map((e) => QuarterScore.fromJson(e as Map<String, dynamic>))
          .toList(),
      team1Fouls: row['team1_fouls']! as int,
      team2Fouls: row['team2_fouls']! as int,
      team1Timeouts: row['team1_timeouts']! as int,
      team2Timeouts: row['team2_timeouts']! as int,
      currentQuarter: row['current_quarter']! as int,
      quarterElapsedSeconds: row['quarter_elapsed_seconds']! as int,
      isPaused: (row['is_paused']! as int) == 1,
      team1Total: row['team1_total']! as int,
      team2Total: row['team2_total']! as int,
    );
  }

  Map<String, Object?> _toRow(BasketballMatchData data) => {
        'match_id': data.matchId,
        'quarters_json':
            DbService.encodeJson(data.quarters.map((q) => q.toJson()).toList()),
        'team1_fouls': data.team1Fouls,
        'team2_fouls': data.team2Fouls,
        'team1_timeouts': data.team1Timeouts,
        'team2_timeouts': data.team2Timeouts,
        'current_quarter': data.currentQuarter,
        'quarter_elapsed_seconds': data.quarterElapsedSeconds,
        'is_paused': data.isPaused ? 1 : 0,
        'team1_total': data.team1Total,
        'team2_total': data.team2Total,
      };
}

/// Basketball score provider keyed by match id.
final basketballScoreProvider = AsyncNotifierProvider.family<
    BasketballScoreNotifier, BasketballMatchData, String>(
  BasketballScoreNotifier.new,
);
