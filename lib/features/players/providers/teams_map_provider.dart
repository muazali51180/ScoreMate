import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:scoremate/features/players/data/team_repository.dart';
import 'package:scoremate/shared/models/team.dart';

/// All teams indexed by id for fast name lookup in lists and scorecards.
final teamsMapProvider = FutureProvider<Map<String, Team>>((ref) async {
  final teams = await ref.watch(teamRepositoryProvider).getTeams();
  return {for (final t in teams) t.id: t};
});

/// Resolves a team id to its display name.
String teamName(Map<String, Team> map, String? teamId, {String fallback = 'Team'}) {
  if (teamId == null) return fallback;
  return map[teamId]?.name ?? fallback;
}
