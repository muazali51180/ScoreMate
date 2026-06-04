import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:scoremate/features/players/data/team_repository.dart';
import 'package:scoremate/shared/models/enums.dart';
import 'package:scoremate/shared/models/team.dart';

/// Watches all teams from the local database.
final teamsStreamProvider = StreamProvider<List<Team>>((ref) {
  final repository = ref.watch(teamRepositoryProvider);
  return repository.watchTeams();
});

/// Watches teams filtered by sport.
final teamsBySportStreamProvider =
    StreamProvider.family<List<Team>, SportType>((ref, sport) {
  final repository = ref.watch(teamRepositoryProvider);
  return repository.watchTeams(sport: sport);
});
