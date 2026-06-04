import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sqflite/sqflite.dart';
import 'package:uuid/uuid.dart';

import '../../../core/database/db_service.dart';
import '../../../shared/models/enums.dart';
import '../../../shared/models/team.dart';

/// CRUD operations for teams in SQLite.
class TeamRepository {
  TeamRepository(this._db);

  final Future<Database> _db;
  static const _uuid = Uuid();

  /// Watches all teams, optionally filtered by sport.
  Stream<List<Team>> watchTeams({SportType? sport}) async* {
    while (true) {
      yield await getTeams(sport: sport);
      await Future<void>.delayed(const Duration(milliseconds: 500));
    }
  }

  /// Returns all teams.
  Future<List<Team>> getTeams({SportType? sport}) async {
    final db = await _db;
    final rows = await db.query(
      'teams',
      where: sport != null ? 'sport = ?' : null,
      whereArgs: sport != null ? [sport.name] : null,
      orderBy: 'name ASC',
    );
    return rows.map(_fromRow).toList();
  }

  Future<Team?> getById(String id) async {
    final db = await _db;
    final rows = await db.query('teams', where: 'id = ?', whereArgs: [id]);
    if (rows.isEmpty) return null;
    return _fromRow(rows.first);
  }

  Future<Team> create({
    required String name,
    required String colorHex,
    required SportType sport,
  }) async {
    final team = Team(
      id: _uuid.v4(),
      name: name,
      colorHex: colorHex,
      sport: sport,
      createdAt: DateTime.now(),
    );
    final db = await _db;
    await db.insert('teams', _toRow(team));
    return team;
  }

  Future<void> update(Team team) async {
    final db = await _db;
    await db.update('teams', _toRow(team), where: 'id = ?', whereArgs: [team.id]);
  }

  Future<void> delete(String id) async {
    final db = await _db;
    await db.delete('teams', where: 'id = ?', whereArgs: [id]);
  }

  Future<bool> isUsedInMatches(String teamId) async {
    final db = await _db;
    final rows = await db.rawQuery(
      'SELECT COUNT(*) as c FROM matches WHERE team1_id = ? OR team2_id = ?',
      [teamId, teamId],
    );
    return (rows.first['c'] as int) > 0;
  }

  Team _fromRow(Map<String, Object?> row) {
    return Team(
      id: row['id']! as String,
      name: row['name']! as String,
      colorHex: row['color_hex']! as String,
      sport: SportType.values.byName(row['sport']! as String),
      createdAt: DateTime.parse(row['created_at']! as String),
    );
  }

  Map<String, Object?> _toRow(Team team) => {
        'id': team.id,
        'name': team.name,
        'color_hex': team.colorHex,
        'sport': team.sport.name,
        'created_at': team.createdAt.toIso8601String(),
      };
}

final teamRepositoryProvider = Provider<TeamRepository>(
  (ref) => TeamRepository(DbService.instance.database),
);
