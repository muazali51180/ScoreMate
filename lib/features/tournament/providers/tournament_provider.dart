import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:scoremate/features/tournament/data/tournament_repository.dart';
import 'package:scoremate/features/tournament/domain/fixture_generator.dart';
import 'package:scoremate/shared/models/enums.dart';
import 'package:scoremate/shared/models/fixture.dart';
import 'package:scoremate/shared/models/tournament.dart';

/// Watches all tournaments.
final tournamentsStreamProvider = StreamProvider<List<Tournament>>((ref) {
  final repo = ref.watch(tournamentRepositoryProvider);
  return repo.watchTournaments();
});

/// Watches active tournaments only.
final activeTournamentsStreamProvider =
    StreamProvider<List<Tournament>>((ref) {
  final repo = ref.watch(tournamentRepositoryProvider);
  return repo.watchTournaments(status: TournamentStatus.active);
});

/// Watches fixtures for a tournament.
final fixturesStreamProvider =
    StreamProvider.family<List<Fixture>, String>((ref, tournamentId) {
  final repo = ref.watch(tournamentRepositoryProvider);
  return repo.watchFixtures(tournamentId);
});

/// Single tournament by id.
final tournamentByIdProvider =
    FutureProvider.family<Tournament?, String>((ref, id) async {
  final repo = ref.read(tournamentRepositoryProvider);
  return repo.getById(id);
});

/// Creates a tournament and generates fixtures based on format.
class TournamentActionsNotifier extends AsyncNotifier<void> {
  @override
  Future<void> build() async {}

  Future<Tournament?> createTournament({
    required String name,
    required SportType sport,
    required TournamentFormat format,
    required List<String> teamIds,
    int pointsPerWin = 2,
    int pointsPerDraw = 1,
    int pointsPerLoss = 0,
  }) async {
    state = const AsyncLoading();
    try {
      final repo = ref.read(tournamentRepositoryProvider);
      final generator = FixtureGenerator();
      final tournament = await repo.create(
        name: name,
        sport: sport,
        format: format,
        teams: teamIds,
        pointsPerWin: pointsPerWin,
        pointsPerDraw: pointsPerDraw,
        pointsPerLoss: pointsPerLoss,
      );

      final fixtures = switch (format) {
        TournamentFormat.league => generator.generateRoundRobin(
            tournamentId: tournament.id,
            teamIds: teamIds,
          ),
        TournamentFormat.knockout => generator.generateKnockout(
            tournamentId: tournament.id,
            teamIds: teamIds,
          ),
        TournamentFormat.leagueAndKnockout =>
          generator.generateLeagueAndKnockout(
            tournamentId: tournament.id,
            teamIds: teamIds,
          ),
      };

      await repo.saveFixtures(fixtures);
      state = const AsyncData(null);
      ref.invalidate(tournamentsStreamProvider);
      return tournament;
    } catch (e, st) {
      state = AsyncError(e, st);
      return null;
    }
  }

  Future<void> completeFixture({
    required String fixtureId,
    required String matchId,
    String? winnerId,
  }) async {
    final repo = ref.read(tournamentRepositoryProvider);
    final fixtures = await repo.getFixtures(
      (await _fixtureTournamentId(repo, fixtureId)) ?? '',
    );
    final fixture = fixtures.firstWhere((f) => f.id == fixtureId);
    await repo.updateFixture(
      fixture.copyWith(
        matchId: matchId,
        status: FixtureStatus.completed,
      ),
    );
    ref.invalidate(fixturesStreamProvider(fixture.tournamentId));

    if (winnerId != null) {
      await _maybeAdvanceKnockout(repo, fixture.tournamentId, winnerId);
    }
  }

  Future<String?> _fixtureTournamentId(
    TournamentRepository repo,
    String fixtureId,
  ) async {
    final tournaments = await repo.getTournaments();
    for (final t in tournaments) {
      final fixtures = await repo.getFixtures(t.id);
      if (fixtures.any((f) => f.id == fixtureId)) return t.id;
    }
    return null;
  }

  Future<void> _maybeAdvanceKnockout(
    TournamentRepository repo,
    String tournamentId,
    String winnerId,
  ) async {
    final tournament = await repo.getById(tournamentId);
    if (tournament == null ||
        tournament.format == TournamentFormat.league) {
      return;
    }

    final fixtures = await repo.getFixtures(tournamentId);
    final completedRound = fixtures
        .where((f) => f.status == FixtureStatus.completed)
        .map((f) => f.round)
        .fold<int>(0, (a, b) => a > b ? a : b);

    final roundFixtures =
        fixtures.where((f) => f.round == completedRound).toList();
    if (roundFixtures.any((f) => f.status != FixtureStatus.completed)) {
      return;
    }

    final winners = <String>[];
    for (final f in roundFixtures) {
      if (f.matchId != null) {
        winners.add(winnerId);
      }
    }

    if (winners.length < 2) return;

    final generator = FixtureGenerator();
    final next = generator.generateKnockoutRound(
      tournamentId: tournamentId,
      teamIds: winners,
      round: completedRound + 1,
    );
    if (next.isNotEmpty) {
      await repo.saveFixtures(next);
    }
  }

  Future<void> cancelTournament(String id) async {
    final repo = ref.read(tournamentRepositoryProvider);
    final t = await repo.getById(id);
    if (t == null) return;
    await repo.update(
      t.copyWith(status: TournamentStatus.cancelled),
    );
    ref.invalidate(tournamentsStreamProvider);
  }
}

/// Tournament create / update actions.
final tournamentActionsProvider =
    AsyncNotifierProvider<TournamentActionsNotifier, void>(
  TournamentActionsNotifier.new,
);

/// League points table row.
class PointsTableRow {
  const PointsTableRow({
    required this.teamId,
    required this.played,
    required this.won,
    required this.drawn,
    required this.lost,
    required this.goalsFor,
    required this.goalsAgainst,
    required this.points,
  });

  final String teamId;
  final int played;
  final int won;
  final int drawn;
  final int lost;
  final int goalsFor;
  final int goalsAgainst;
  final int points;

  int get goalDifference => goalsFor - goalsAgainst;
}

/// Points table for a league tournament (computed from completed fixtures).
final pointsTableProvider =
    FutureProvider.family<List<PointsTableRow>, String>(
  (ref, tournamentId) async {
    final tournament =
        await ref.watch(tournamentByIdProvider(tournamentId).future);
    if (tournament == null) return [];

    final rows = <String, PointsTableRow>{};
    for (final teamId in tournament.teams) {
      rows[teamId] = PointsTableRow(
        teamId: teamId,
        played: 0,
        won: 0,
        drawn: 0,
        lost: 0,
        goalsFor: 0,
        goalsAgainst: 0,
        points: 0,
      );
    }

    return rows.values.toList()
      ..sort((a, b) {
        final byPts = b.points.compareTo(a.points);
        if (byPts != 0) return byPts;
        return b.goalDifference.compareTo(a.goalDifference);
      });
  },
);
