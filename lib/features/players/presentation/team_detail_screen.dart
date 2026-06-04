import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/colors.dart';
import '../data/team_repository.dart';
import '../providers/player_provider.dart';
import 'widgets/add_player_bottom_sheet.dart';

/// Edit team details and manage roster.
class TeamDetailScreen extends ConsumerWidget {
  const TeamDetailScreen({super.key, required this.teamId});

  final String teamId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return FutureBuilder(
      future: ref.read(teamRepositoryProvider).getById(teamId),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        final team = snapshot.data!;
        final players = ref.watch(playersByTeamStreamProvider(teamId));

        return Scaffold(
          appBar: AppBar(
            title: Text(team.name),
            actions: [
              IconButton(
                icon: const Icon(Icons.delete),
                onPressed: () => _deleteTeam(context, ref, team.id),
              ),
            ],
          ),
          floatingActionButton: FloatingActionButton(
            onPressed: () => showModalBottomSheet<void>(
              context: context,
              isScrollControlled: true,
              builder: (_) => AddPlayerBottomSheet(teamId: teamId),
            ),
            child: const Icon(Icons.person_add),
          ),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text('Team color', style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: AppColors.teamPresets.map((c) {
                  return CircleAvatar(backgroundColor: c, radius: 20);
                }).toList(),
              ),
              const SizedBox(height: 24),
              Text('Roster', style: Theme.of(context).textTheme.titleMedium),
              players.when(
                data: (list) => Column(
                  children: list
                      .map(
                        (p) => ListTile(
                          leading: CircleAvatar(child: Text('${p.jerseyNumber}')),
                          title: Text(p.name),
                          subtitle: Text(p.position ?? ''),
                        ),
                      )
                      .toList(),
                ),
                loading: () => const CircularProgressIndicator(),
                error: (e, _) => Text('$e'),
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _deleteTeam(
    BuildContext context,
    WidgetRef ref,
    String id,
  ) async {
    final used = await ref.read(teamRepositoryProvider).isUsedInMatches(id);
    if (!context.mounted) return;
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete team?'),
        content: Text(used
            ? 'This team was used in past matches. Delete anyway?'
            : 'Remove this team and all players?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
          FilledButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Delete')),
        ],
      ),
    );
    if (ok == true) {
      await ref.read(teamRepositoryProvider).delete(id);
      if (context.mounted) context.pop();
    }
  }
}
