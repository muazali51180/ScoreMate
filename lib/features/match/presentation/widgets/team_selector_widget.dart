import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/colors.dart';
import '../../../../shared/models/enums.dart';
import '../../../players/data/team_repository.dart';
import '../../../players/providers/team_provider.dart';

/// Select or create a single team.
class TeamSelectorWidget extends ConsumerStatefulWidget {
  const TeamSelectorWidget({
    super.key,
    required this.sport,
    required this.selectedTeamId,
    this.excludedTeamId,
    required this.onTeamSelected,
  });

  final SportType sport;
  final String? selectedTeamId;
  final String? excludedTeamId;
  final void Function(String teamId) onTeamSelected;

  @override
  ConsumerState<TeamSelectorWidget> createState() =>
      _TeamSelectorWidgetState();
}

class _TeamSelectorWidgetState extends ConsumerState<TeamSelectorWidget> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final teamsAsync = ref.watch(teamsBySportStreamProvider(widget.sport));
    final query = _searchController.text.toLowerCase();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextField(
          controller: _searchController,
          decoration: const InputDecoration(
            labelText: 'Search teams',
            prefixIcon: Icon(Icons.search),
            border: OutlineInputBorder(),
          ),
          onChanged: (_) => setState(() {}),
        ),
        const SizedBox(height: 8),
        Align(
          alignment: Alignment.centerRight,
          child: TextButton.icon(
            onPressed: () => _showCreateTeam(context),
            icon: const Icon(Icons.add),
            label: const Text('Create New Team'),
          ),
        ),
        Expanded(
          child: teamsAsync.when(
            data: (teams) {
              final filtered = teams
                  .where((t) =>
                      (t.name.toLowerCase().contains(query) || query.isEmpty) &&
                      t.id != widget.excludedTeamId)
                  .toList();
              
              if (filtered.isEmpty) {
                return const Center(child: Text('No available teams. Create one!'));
              }
              
              return ListView.builder(
                itemCount: filtered.length,
                itemBuilder: (context, i) {
                  final team = filtered[i];
                  final isSelected = widget.selectedTeamId == team.id;
                  
                  return Card(
                    elevation: isSelected ? 2 : 0,
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                      side: BorderSide(
                        color: isSelected 
                            ? Theme.of(context).colorScheme.primary 
                            : Theme.of(context).colorScheme.outline.withValues(alpha: 0.3),
                        width: isSelected ? 2 : 1,
                      ),
                    ),
                    child: ListTile(
                      onTap: () => widget.onTeamSelected(team.id),
                      leading: CircleAvatar(
                        backgroundColor: _colorFromHex(team.colorHex),
                        child: isSelected 
                            ? Icon(Icons.check, color: _iconColorForBackground(team.colorHex))
                            : null,
                      ),
                      title: Text(
                        team.name,
                        style: TextStyle(
                          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                        ),
                      ),
                      trailing: isSelected 
                          ? const Text('Selected', style: TextStyle(fontWeight: FontWeight.bold))
                          : null,
                    ),
                  );
                },
              );
            },
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => Text('Error: $e'),
          ),
        ),
      ],
    );
  }

  Color _colorFromHex(String hex) {
    final value = int.parse(hex.replaceFirst('#', ''), radix: 16);
    return Color(0xFF000000 | value);
  }

  Color _iconColorForBackground(String hex) {
    final bg = _colorFromHex(hex);
    return bg.computeLuminance() > 0.5 ? Colors.black : Colors.white;
  }

  Future<void> _showCreateTeam(BuildContext context) async {
    final nameController = TextEditingController();
    var selectedColor = AppColors.teamPresets.first;

    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Create Team'),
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
                  onTap: () => selectedColor = c,
                  child: CircleAvatar(
                    backgroundColor: c,
                    radius: 16,
                  ),
                );
              }).toList(),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          FilledButton(
            onPressed: () async {
              final name = nameController.text.trim();
              if (name.isEmpty) return;
              final hex =
                  '#${selectedColor.toARGB32().toRadixString(16).substring(2).padLeft(6, '0')}';
              
              // Create the team
              final team = await ref.read(teamRepositoryProvider).create(
                    name: name,
                    colorHex: hex,
                    sport: widget.sport,
                  );
                  
              // Automatically select the newly created team
              widget.onTeamSelected(team.id);
              
              if (ctx.mounted) Navigator.pop(ctx);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }
}
