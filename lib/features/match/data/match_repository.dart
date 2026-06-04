import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sqflite/sqflite.dart';

import '../../../core/database/db_service.dart';
import '../../../shared/models/enums.dart';
import '../../../shared/models/match.dart';
import '../../../shared/models/match_event.dart';

/// CRUD for matches and events.
class MatchRepository {
  MatchRepository(this._db);

  final Future<Database> _db;

  Future<List<GameMatch>> getRecent({int limit = 5}) async {
    final db = await _db;
    final rows = await db.query(
      'matches',
      orderBy: 'started_at DESC',
      limit: limit,
    );
    return rows.map(_matchFromRow).toList();
  }

  Future<List<GameMatch>> getInProgress() async {
    final db = await _db;
    final rows = await db.query(
      'matches',
      where: 'status IN (?, ?, ?, ?)',
      whereArgs: ['live', 'toss', 'halftime', 'paused'],
    );
    return rows.map(_matchFromRow).toList();
  }

  Future<List<GameMatch>> getAll({SportType? sport}) async {
    final db = await _db;
    final rows = await db.query(
      'matches',
      where: sport != null ? 'sport = ?' : null,
      whereArgs: sport != null ? [sport.name] : null,
      orderBy: 'started_at DESC',
    );
    return rows.map(_matchFromRow).toList();
  }

  Future<int> countCompleted() async {
    final db = await _db;
    final r = await db.rawQuery(
      "SELECT COUNT(*) as c FROM matches WHERE status = 'completed'",
    );
    return r.first['c']! as int;
  }

  Future<GameMatch?> getById(String id) async {
    final db = await _db;
    final rows = await db.query('matches', where: 'id = ?', whereArgs: [id]);
    if (rows.isEmpty) return null;
    return _matchFromRow(rows.first);
  }

  Future<GameMatch> create(GameMatch match) async {
    final db = await _db;
    await db.insert('matches', _matchToRow(match));
    return match;
  }

  Future<void> update(GameMatch match) async {
    final db = await _db;
    await db.update(
      'matches',
      _matchToRow(match),
      where: 'id = ?',
      whereArgs: [match.id],
    );
  }

  Future<void> delete(String id) async {
    final db = await _db;
    await db.delete('matches', where: 'id = ?', whereArgs: [id]);
  }

  Future<void> logEvent(MatchEvent event) async {
    final db = await _db;
    await db.insert('match_events', {
      'id': event.id,
      'match_id': event.matchId,
      'player_id': event.playerId,
      'team_id': event.teamId,
      'event_type': event.eventType.name,
      'value': event.value,
      'timestamp': event.timestamp.toIso8601String(),
      'is_undone': event.isUndone ? 1 : 0,
      'metadata': event.metadata,
    });
  }

  Future<List<MatchEvent>> getEvents(String matchId) async {
    final db = await _db;
    final rows = await db.query(
      'match_events',
      where: 'match_id = ?',
      whereArgs: [matchId],
      orderBy: 'timestamp ASC',
    );
    return rows.map((row) {
      return MatchEvent(
        id: row['id']! as String,
        matchId: row['match_id']! as String,
        playerId: row['player_id'] as String?,
        teamId: row['team_id'] as String?,
        eventType: MatchEventType.values.byName(row['event_type']! as String),
        value: row['value']! as int,
        timestamp: DateTime.parse(row['timestamp']! as String),
        isUndone: (row['is_undone']! as int) == 1,
        metadata: row['metadata'] as String?,
      );
    }).toList();
  }

  Future<MatchEvent?> getLastActiveEvent(String matchId) async {
    final db = await _db;
    final rows = await db.query(
      'match_events',
      where: 'match_id = ? AND is_undone = 0',
      whereArgs: [matchId],
      orderBy: 'timestamp DESC',
      limit: 1,
    );
    if (rows.isEmpty) return null;
    final row = rows.first;
    return MatchEvent(
      id: row['id']! as String,
      matchId: row['match_id']! as String,
      playerId: row['player_id'] as String?,
      teamId: row['team_id'] as String?,
      eventType: MatchEventType.values.byName(row['event_type']! as String),
      value: row['value']! as int,
      timestamp: DateTime.parse(row['timestamp']! as String),
      isUndone: false,
      metadata: row['metadata'] as String?,
    );
  }

  Future<void> markEventUndone(String eventId) async {
    final db = await _db;
    await db.update(
      'match_events',
      {'is_undone': 1},
      where: 'id = ?',
      whereArgs: [eventId],
    );
  }

  GameMatch _matchFromRow(Map<String, Object?> row) {
    return GameMatch(
      id: row['id']! as String,
      sport: SportType.values.byName(row['sport']! as String),
      format: MatchFormat.values.byName(row['format']! as String),
      team1Id: row['team1_id']! as String,
      team2Id: row['team2_id']! as String,
      status: MatchStatus.values.byName(row['status']! as String),
      winnerId: row['winner_id'] as String?,
      tossWinnerId: row['toss_winner_id'] as String?,
      tossDec: row['toss_dec'] != null
          ? TossDecision.values.byName(row['toss_dec']! as String)
          : null,
      startedAt: row['started_at'] != null
          ? DateTime.parse(row['started_at']! as String)
          : null,
      completedAt: row['completed_at'] != null
          ? DateTime.parse(row['completed_at']! as String)
          : null,
      notes: row['notes'] as String?,
      customOvers: row['custom_overs'] as int?,
    );
  }

  Map<String, Object?> _matchToRow(GameMatch match) => {
        'id': match.id,
        'sport': match.sport.name,
        'format': match.format.name,
        'team1_id': match.team1Id,
        'team2_id': match.team2Id,
        'status': match.status.name,
        'winner_id': match.winnerId,
        'toss_winner_id': match.tossWinnerId,
        'toss_dec': match.tossDec?.name,
        'started_at': match.startedAt?.toIso8601String(),
        'completed_at': match.completedAt?.toIso8601String(),
        'notes': match.notes,
        'custom_overs': match.customOvers,
      };
}

final matchRepositoryProvider = Provider<MatchRepository>(
  (ref) => MatchRepository(DbService.instance.database),
);
