import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:scoremate/features/players/data/player_repository.dart';
import 'package:scoremate/shared/models/player.dart';

/// Watches players belonging to a single team.
final playersByTeamStreamProvider =
    StreamProvider.family<List<Player>, String>((ref, teamId) {
  final repository = ref.watch(playerRepositoryProvider);
  return repository.watchByTeam(teamId);
});

/// Watches every player across all teams.
final allPlayersStreamProvider = StreamProvider<List<Player>>((ref) {
  final repository = ref.watch(playerRepositoryProvider);
  return repository.watchAll();
});
