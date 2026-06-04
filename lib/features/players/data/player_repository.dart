import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sqflite/sqflite.dart';
import 'package:uuid/uuid.dart';

import '../../../core/database/db_service.dart';
import '../../../shared/models/player.dart';

/// CRUD operations for players in SQLite.
class PlayerRepository {
  PlayerRepository(this._db);

  final Future<Database> _db;
  static const _uuid = Uuid();

  Stream<List<Player>> watchByTeam(String teamId) async* {
    while (true) {
      yield await getByTeam(teamId);
      await Future<void>.delayed(const Duration(milliseconds: 500));
    }
  }

  Stream<List<Player>> watchAll() async* {
    while (true) {
      yield await getAll();
      await Future<void>.delayed(const Duration(milliseconds: 500));
    }
  }

  Future<List<Player>> getAll() async {
    final db = await _db;
    final rows = await db.query('players', orderBy: 'name ASC');
    return rows.map(_fromRow).toList();
  }

  Future<List<Player>> getByTeam(String teamId) async {
    final db = await _db;
    final rows = await db.query(
      'players',
      where: 'team_id = ?',
      whereArgs: [teamId],
      orderBy: 'jersey_number ASC',
    );
    return rows.map(_fromRow).toList();
  }

  Future<bool> hasJerseyNumber(String teamId, int number, {String? excludeId}) async {
    final db = await _db;
    final rows = await db.query(
      'players',
      where: excludeId != null
          ? 'team_id = ? AND jersey_number = ? AND id != ?'
          : 'team_id = ? AND jersey_number = ?',
      whereArgs: excludeId != null
          ? [teamId, number, excludeId]
          : [teamId, number],
    );
    return rows.isNotEmpty;
  }

  Future<Player> create({
    required String teamId,
    required String name,
    required int jerseyNumber,
    String? position,
  }) async {
    final player = Player(
      id: _uuid.v4(),
      teamId: teamId,
      name: name,
      jerseyNumber: jerseyNumber,
      position: position,
      createdAt: DateTime.now(),
    );
    final db = await _db;
    await db.insert('players', _toRow(player));
    return player;
  }

  Future<void> update(Player player) async {
    final db = await _db;
    await db.update(
      'players',
      _toRow(player),
      where: 'id = ?',
      whereArgs: [player.id],
    );
  }

  Future<void> delete(String id) async {
    final db = await _db;
    await db.delete('players', where: 'id = ?', whereArgs: [id]);
  }

  Player _fromRow(Map<String, Object?> row) {
    return Player(
      id: row['id']! as String,
      teamId: row['team_id']! as String,
      name: row['name']! as String,
      jerseyNumber: row['jersey_number']! as int,
      position: row['position'] as String?,
      createdAt: DateTime.parse(row['created_at']! as String),
    );
  }

  Map<String, Object?> _toRow(Player player) => {
        'id': player.id,
        'team_id': player.teamId,
        'name': player.name,
        'jersey_number': player.jerseyNumber,
        'position': player.position,
        'created_at': player.createdAt.toIso8601String(),
      };
}

final playerRepositoryProvider = Provider<PlayerRepository>(
  (ref) => PlayerRepository(DbService.instance.database),
);
