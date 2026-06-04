import 'package:uuid/uuid.dart';

import 'package:scoremate/shared/models/enums.dart';
import 'package:scoremate/shared/models/fixture.dart';

/// Generates round-robin and knockout fixture schedules offline.
class FixtureGenerator {
  FixtureGenerator({Uuid? uuid}) : _uuid = uuid ?? const Uuid();

  final Uuid _uuid;

  /// Round-robin: each team plays every other team once.
  /// Returns fixtures grouped by round (matchday).
  List<Fixture> generateRoundRobin({
    required String tournamentId,
    required List<String> teamIds,
    int startRound = 1,
  }) {
    if (teamIds.length < 2) return [];

    final teams = List<String>.from(teamIds);
    final hasBye = teams.length.isOdd;
    if (hasBye) {
      teams.add('_bye_');
    }

    final n = teams.length;
    final rounds = n - 1;
    final half = n ~/ 2;
    final rotating = List<String>.from(teams.sublist(1));
    final fixed = teams.first;

    final fixtures = <Fixture>[];
    var roundNumber = startRound;

    for (var r = 0; r < rounds; r++) {
      final pairings = <List<String>>[];
      var home = fixed;
      var away = rotating.first;
      if (away != '_bye_' && home != '_bye_') {
        pairings.add([home, away]);
      }

      for (var i = 1; i < half; i++) {
        final t1 = rotating[i];
        final t2 = rotating[rotating.length - i];
        if (t1 != '_bye_' && t2 != '_bye_') {
          pairings.add([t1, t2]);
        }
      }

      for (final pair in pairings) {
        fixtures.add(
          Fixture(
            id: _uuid.v4(),
            tournamentId: tournamentId,
            team1Id: pair[0],
            team2Id: pair[1],
            round: roundNumber,
            status: FixtureStatus.scheduled,
          ),
        );
      }

      roundNumber++;
      rotating.insert(0, rotating.removeLast());
    }

    return fixtures;
  }

  /// First knockout round: pairs teams in seed order (odd count → bye).
  List<Fixture> generateKnockout({
    required String tournamentId,
    required List<String> teamIds,
    int round = 1,
  }) {
    return generateKnockoutRound(
      tournamentId: tournamentId,
      teamIds: teamIds,
      round: round,
    );
  }

  /// Pairs [teamIds] for a single knockout round.
  List<Fixture> generateKnockoutRound({
    required String tournamentId,
    required List<String> teamIds,
    required int round,
  }) {
    if (teamIds.length < 2) return [];

    final fixtures = <Fixture>[];
    for (var i = 0; i < teamIds.length - 1; i += 2) {
      fixtures.add(
        Fixture(
          id: _uuid.v4(),
          tournamentId: tournamentId,
          team1Id: teamIds[i],
          team2Id: teamIds[i + 1],
          round: round,
          status: FixtureStatus.scheduled,
        ),
      );
    }
    return fixtures;
  }

  /// Teams that receive a bye when [teamIds].length is odd (last seed).
  String? knockoutByeTeam(List<String> teamIds) {
    if (teamIds.length.isEven || teamIds.isEmpty) return null;
    return teamIds.last;
  }

  /// League fixtures plus an empty knockout slot round after league ends.
  List<Fixture> generateLeagueAndKnockout({
    required String tournamentId,
    required List<String> teamIds,
    int leagueStartRound = 1,
  }) {
    return generateRoundRobin(
      tournamentId: tournamentId,
      teamIds: teamIds,
      startRound: leagueStartRound,
    );
  }

  /// Total knockout rounds needed for [teamCount] teams.
  static int knockoutRoundCount(int teamCount) {
    if (teamCount < 2) return 0;
    var n = teamCount;
    var rounds = 0;
    while (n > 1) {
      n = (n / 2).ceil();
      rounds++;
    }
    return rounds;
  }
}
