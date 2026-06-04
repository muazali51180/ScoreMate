import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sqflite/sqflite.dart';

import 'package:scoremate/core/database/db_service.dart';
import 'package:scoremate/features/match/data/match_repository.dart';
import 'package:scoremate/features/match/providers/match_event_provider.dart';
import 'package:scoremate/shared/models/enums.dart';
import 'package:scoremate/shared/models/football_match_data.dart';

/// Manages football match scores and cards in SQLite.
class FootballScoreNotifier
    extends FamilyAsyncNotifier<FootballMatchData, String> {
  String get _matchId => arg;

  Future<Database> get _db => DbService.instance.database;

  @override
  Future<FootballMatchData> build(String matchId) => _loadOrCreate(matchId);

  Future<FootballMatchData> _loadOrCreate(String matchId) async {
    final db = await _db;
    final rows = await db.query(
      'football_match_data',
      where: 'match_id = ?',
      whereArgs: [matchId],
    );
    if (rows.isNotEmpty) return _fromRow(rows.first);

    final data = FootballMatchData(matchId: matchId);
    await db.insert('football_match_data', _toRow(data));
    return data;
  }

  Future<void> _persist(FootballMatchData data) async {
    final db = await _db;
    await db.update(
      'football_match_data',
      _toRow(data),
      where: 'match_id = ?',
      whereArgs: [_matchId],
    );
    state = AsyncData(data);
  }

  /// Records a goal for [teamId] (team1 or team2).
  Future<void> addGoal({
    required bool isTeam1,
    required String playerId,
    required int minute,
  }) async {
    final data = state.valueOrNull;
    if (data == null) return;

    final updated = isTeam1
        ? data.copyWith(team1Goals: data.team1Goals + 1)
        : data.copyWith(team2Goals: data.team2Goals + 1);

    await _persist(updated);

    final match = await ref.read(matchRepositoryProvider).getById(_matchId);
    final teamId = match != null
        ? (isTeam1 ? match.team1Id : match.team2Id)
        : (isTeam1 ? 'team1' : 'team2');

    await ref.read(matchEventsProvider(_matchId).notifier).logEvent(
          eventType: MatchEventType.goal,
          value: 1,
          playerId: playerId,
          teamId: teamId,
          metadata: '$minute',
        );
  }

  /// Records a yellow or red card.
  Future<void> addCard({
    required bool isTeam1,
    required String playerId,
    required String cardType,
    required int minute,
  }) async {
    final data = state.valueOrNull;
    if (data == null) return;

    final card = FootballCard(
      playerId: playerId,
      type: cardType,
      minute: minute,
    );
    final updated = isTeam1
        ? data.copyWith(team1Cards: [...data.team1Cards, card])
        : data.copyWith(team2Cards: [...data.team2Cards, card]);

    await _persist(updated);

    final match = await ref.read(matchRepositoryProvider).getById(_matchId);
    final teamId = match != null
        ? (isTeam1 ? match.team1Id : match.team2Id)
        : (isTeam1 ? 'team1' : 'team2');

    await ref.read(matchEventsProvider(_matchId).notifier).logEvent(
          eventType: cardType == 'red'
              ? MatchEventType.redCard
              : MatchEventType.yellowCard,
          playerId: playerId,
          teamId: teamId,
          metadata: '$minute',
        );
  }

  /// Records a substitution.
  Future<void> addSubstitution({
    required String teamId,
    required String playerOutId,
    required String playerInId,
    required int minute,
  }) async {
    final data = state.valueOrNull;
    if (data == null) return;

    final sub = FootballSubstitution(
      playerOutId: playerOutId,
      playerInId: playerInId,
      minute: minute,
      teamId: teamId,
    );
    final updated =
        data.copyWith(substitutions: [...data.substitutions, sub]);
    await _persist(updated);
    await ref.read(matchEventsProvider(_matchId).notifier).logEvent(
          eventType: MatchEventType.substitution,
          teamId: teamId,
          playerId: playerOutId,
          metadata: '$minute|$playerInId',
        );
  }

  Future<void> setHalf(int half) async {
    final data = state.valueOrNull;
    if (data == null) return;
    await _persist(data.copyWith(currentHalf: half));
  }

  Future<void> setPaused(bool paused) async {
    final data = state.valueOrNull;
    if (data == null) return;
    await _persist(data.copyWith(isPaused: paused));
  }

  Future<void> syncElapsedSeconds(int seconds) async {
    final data = state.valueOrNull;
    if (data == null || data.elapsedSeconds == seconds) return;
    await _persist(data.copyWith(elapsedSeconds: seconds));
  }

  Future<void> addStoppageTime(int half, int minutes) async {
    final data = state.valueOrNull;
    if (data == null) return;
    final updated = half == 1
        ? data.copyWith(stoppageTime1: data.stoppageTime1 + minutes)
        : data.copyWith(stoppageTime2: data.stoppageTime2 + minutes);
    await _persist(updated);
  }

  Future<void> undoLast() async {
    await ref.read(matchEventsProvider(_matchId).notifier).undoLast();
    state = await AsyncValue.guard(() => _loadOrCreate(_matchId));
  }

  FootballMatchData _fromRow(Map<String, Object?> row) {
    return FootballMatchData(
      matchId: row['match_id']! as String,
      team1Goals: row['team1_goals']! as int,
      team2Goals: row['team2_goals']! as int,
      team1Cards: (DbService.decodeJson(row['team1_cards_json']! as String)
              as List)
          .map((e) => FootballCard.fromJson(e as Map<String, dynamic>))
          .toList(),
      team2Cards: (DbService.decodeJson(row['team2_cards_json']! as String)
              as List)
          .map((e) => FootballCard.fromJson(e as Map<String, dynamic>))
          .toList(),
      substitutions:
          (DbService.decodeJson(row['substitutions_json']! as String) as List)
              .map(
                (e) =>
                    FootballSubstitution.fromJson(e as Map<String, dynamic>),
              )
              .toList(),
      stoppageTime1: row['stoppage_time1']! as int,
      stoppageTime2: row['stoppage_time2']! as int,
      currentHalf: row['current_half']! as int,
      elapsedSeconds: row['elapsed_seconds']! as int,
      isPaused: (row['is_paused']! as int) == 1,
    );
  }

  Map<String, Object?> _toRow(FootballMatchData data) => {
        'match_id': data.matchId,
        'team1_goals': data.team1Goals,
        'team2_goals': data.team2Goals,
        'team1_cards_json':
            DbService.encodeJson(data.team1Cards.map((c) => c.toJson()).toList()),
        'team2_cards_json':
            DbService.encodeJson(data.team2Cards.map((c) => c.toJson()).toList()),
        'substitutions_json': DbService.encodeJson(
          data.substitutions.map((s) => s.toJson()).toList(),
        ),
        'stoppage_time1': data.stoppageTime1,
        'stoppage_time2': data.stoppageTime2,
        'current_half': data.currentHalf,
        'elapsed_seconds': data.elapsedSeconds,
        'is_paused': data.isPaused ? 1 : 0,
      };
}

/// Football score state keyed by match id.
final footballScoreProvider = AsyncNotifierProvider.family<
    FootballScoreNotifier, FootballMatchData, String>(
  FootballScoreNotifier.new,
);
