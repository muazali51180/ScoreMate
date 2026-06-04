import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sqflite/sqflite.dart';
import 'package:uuid/uuid.dart';

import 'package:scoremate/core/database/db_service.dart';
import 'package:scoremate/shared/models/enums.dart';
import 'package:scoremate/shared/models/fixture.dart';
import 'package:scoremate/shared/models/tournament.dart';

/// CRUD for tournaments and fixtures in SQLite.
class TournamentRepository {
  TournamentRepository(this._db);

  final Future<Database> _db;
  static const _uuid = Uuid();

  Stream<List<Tournament>> watchTournaments({TournamentStatus? status}) async* {
    while (true) {
      yield await getTournaments(status: status);
      await Future<void>.delayed(const Duration(milliseconds: 500));
    }
  }

  Future<List<Tournament>> getTournaments({TournamentStatus? status}) async {
    final db = await _db;
    final rows = await db.query(
      'tournaments',
      where: status != null ? 'status = ?' : null,
      whereArgs: status != null ? [status.name] : null,
      orderBy: 'created_at DESC',
    );
    return rows.map(_tournamentFromRow).toList();
  }

  Future<Tournament?> getById(String id) async {
    final db = await _db;
    final rows = await db.query(
      'tournaments',
      where: 'id = ?',
      whereArgs: [id],
    );
    if (rows.isEmpty) return null;
    return _tournamentFromRow(rows.first);
  }

  Future<Tournament> create({
    required String name,
    required SportType sport,
    required TournamentFormat format,
    required List<String> teams,
    int pointsPerWin = 2,
    int pointsPerDraw = 1,
    int pointsPerLoss = 0,
  }) async {
    final tournament = Tournament(
      id: _uuid.v4(),
      name: name,
      sport: sport,
      format: format,
      teams: teams,
      createdAt: DateTime.now(),
      pointsPerWin: pointsPerWin,
      pointsPerDraw: pointsPerDraw,
      pointsPerLoss: pointsPerLoss,
    );
    final db = await _db;
    await db.insert('tournaments', _tournamentToRow(tournament));
    return tournament;
  }

  Future<void> update(Tournament tournament) async {
    final db = await _db;
    await db.update(
      'tournaments',
      _tournamentToRow(tournament),
      where: 'id = ?',
      whereArgs: [tournament.id],
    );
  }

  Future<void> delete(String id) async {
    final db = await _db;
    await db.delete('fixtures', where: 'tournament_id = ?', whereArgs: [id]);
    await db.delete('tournaments', where: 'id = ?', whereArgs: [id]);
  }

  Future<List<Fixture>> getFixtures(String tournamentId) async {
    final db = await _db;
    final rows = await db.query(
      'fixtures',
      where: 'tournament_id = ?',
      whereArgs: [tournamentId],
      orderBy: 'round ASC, id ASC',
    );
    return rows.map(_fixtureFromRow).toList();
  }

  Stream<List<Fixture>> watchFixtures(String tournamentId) async* {
    while (true) {
      yield await getFixtures(tournamentId);
      await Future<void>.delayed(const Duration(milliseconds: 500));
    }
  }

  Future<void> saveFixtures(List<Fixture> fixtures) async {
    final db = await _db;
    final batch = db.batch();
    for (final fixture in fixtures) {
      batch.insert(
        'fixtures',
        _fixtureToRow(fixture),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    }
    await batch.commit(noResult: true);
  }

  Future<void> updateFixture(Fixture fixture) async {
    final db = await _db;
    await db.update(
      'fixtures',
      _fixtureToRow(fixture),
      where: 'id = ?',
      whereArgs: [fixture.id],
    );
  }

  Future<void> deleteFixture(String fixtureId) async {
    final db = await _db;
    await db.delete('fixtures', where: 'id = ?', whereArgs: [fixtureId]);
  }

  Future<void> linkFixtureToMatch({
    required String fixtureId,
    required String matchId,
    FixtureStatus status = FixtureStatus.live,
  }) async {
    final db = await _db;
    await db.update(
      'fixtures',
      {'match_id': matchId, 'status': status.name},
      where: 'id = ?',
      whereArgs: [fixtureId],
    );
  }

  Tournament _tournamentFromRow(Map<String, Object?> row) {
    final teamsJson = DbService.decodeJson(row['teams_json']! as String) as List;
    return Tournament(
      id: row['id']! as String,
      name: row['name']! as String,
      sport: SportType.values.byName(row['sport']! as String),
      format: TournamentFormat.values.byName(row['format']! as String),
      status: TournamentStatus.values.byName(row['status']! as String),
      teams: teamsJson.cast<String>(),
      createdAt: DateTime.parse(row['created_at']! as String),
      pointsPerWin: row['points_per_win']! as int,
      pointsPerDraw: row['points_per_draw']! as int,
      pointsPerLoss: row['points_per_loss']! as int,
    );
  }

  Map<String, Object?> _tournamentToRow(Tournament t) => {
        'id': t.id,
        'name': t.name,
        'sport': t.sport.name,
        'format': t.format.name,
        'status': t.status.name,
        'teams_json': DbService.encodeJson(t.teams),
        'created_at': t.createdAt.toIso8601String(),
        'points_per_win': t.pointsPerWin,
        'points_per_draw': t.pointsPerDraw,
        'points_per_loss': t.pointsPerLoss,
      };

  Fixture _fixtureFromRow(Map<String, Object?> row) {
    return Fixture(
      id: row['id']! as String,
      tournamentId: row['tournament_id']! as String,
      team1Id: row['team1_id']! as String,
      team2Id: row['team2_id']! as String,
      matchId: row['match_id'] as String?,
      round: row['round']! as int,
      status: FixtureStatus.values.byName(row['status']! as String),
    );
  }

  Map<String, Object?> _fixtureToRow(Fixture f) => {
        'id': f.id,
        'tournament_id': f.tournamentId,
        'team1_id': f.team1Id,
        'team2_id': f.team2Id,
        'match_id': f.matchId,
        'round': f.round,
        'status': f.status.name,
      };
}

/// Provides [TournamentRepository] backed by SQLite.
final tournamentRepositoryProvider = Provider<TournamentRepository>(
  (ref) => TournamentRepository(DbService.instance.database),
);
