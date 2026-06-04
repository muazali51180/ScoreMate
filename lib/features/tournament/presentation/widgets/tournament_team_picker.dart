import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/colors.dart';
import '../../../../shared/models/enums.dart';
import '../../../players/data/team_repository.dart';
import '../../../players/providers/team_provider.dart';

/// Selects teams for a tournament (minimum [minTeams]).
class TournamentTeamPicker extends ConsumerWidget {
  const TournamentTeamPicker({
    super.key,
    required this.sport,
    required this.selectedIds,
    required this.onChanged,
    this.minTeams = 3,
  });

  final SportType sport;
  final List<String> selectedIds;
  final ValueChanged<List<String>> onChanged;
  final int minTeams;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final teamsAsync = ref.watch(teamsBySportStreamProvider(sport));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Teams (${selectedIds.length}/$minTeams+)',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            TextButton.icon(
              onPressed: () => _createTeam(context, ref),
              icon: const Icon(Icons.add),
              label: const Text('Add team'),
            ),
          ],
        ),
        const SizedBox(height: 8),
        teamsAsync.when(
          data: (teams) {
            final forSport = teams.where((t) => t.sport == sport).toList();
            if (forSport.isEmpty) {
              return const Text(
                'No teams for this sport yet. Tap "Add team" to create one.',
              );
            }
            return Column(
              children: forSport.map((team) {
                final selected = selectedIds.contains(team.id);
                return CheckboxListTile(
                  value: selected,
                  title: Text(team.name),
                  secondary: CircleAvatar(
                    backgroundColor: _colorFromHex(team.colorHex),
                    radius: 16,
                  ),
                  onChanged: (checked) {
                    final next = List<String>.from(selectedIds);
                    if (checked == true) {
                      if (!next.contains(team.id)) next.add(team.id);
                    } else {
                      next.remove(team.id);
                    }
                    onChanged(next);
                  },
                );
              }).toList(),
            );
          },
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => Text('Error: $e'),
        ),
        if (selectedIds.length < minTeams)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Text(
              'Select at least $minTeams teams',
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          ),
      ],
    );
  }

  Color _colorFromHex(String hex) {
    final value = int.parse(hex.replaceFirst('#', ''), radix: 16);
    return Color(0xFF000000 | value);
  }

  Future<void> _createTeam(BuildContext context, WidgetRef ref) async {
    final nameController = TextEditingController();
    var color = AppColors.teamPresets.first;

    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('New team'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: 'Team name'),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              children: AppColors.teamPresets.map((c) {
                return GestureDetector(
                  onTap: () => color = c,
                  child: CircleAvatar(backgroundColor: c, radius: 16),
                );
              }).toList(),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () async {
              final name = nameController.text.trim();
              if (name.isEmpty) return;
              final hex =
                  '#${color.toARGB32().toRadixString(16).substring(2).padLeft(6, '0')}';
              final team = await ref.read(teamRepositoryProvider).create(
                    name: name,
                    colorHex: hex,
                    sport: sport,
                  );
              final next = List<String>.from(selectedIds)..add(team.id);
              onChanged(next);
              if (ctx.mounted) Navigator.pop(ctx);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }
}
