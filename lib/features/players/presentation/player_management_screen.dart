import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../shared/models/enums.dart';
import '../data/team_repository.dart';
import '../providers/player_provider.dart';
import '../providers/team_provider.dart';

/// Teams and players management with tabs.
class PlayerManagementScreen extends ConsumerWidget {
  const PlayerManagementScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Teams & Players'),
          bottom: const TabBar(
            tabs: [Tab(text: 'Teams'), Tab(text: 'Players')],
          ),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () => _showAddTeam(context, ref),
          child: const Icon(Icons.add),
        ),
        body: const TabBarView(
          children: [_TeamsTab(), _PlayersTab()],
        ),
      ),
    );
  }

  Future<void> _showAddTeam(BuildContext context, WidgetRef ref) async {
    final controller = TextEditingController();
    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('New Team'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(labelText: 'Team name'),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          FilledButton(
            onPressed: () async {
              final name = controller.text.trim();
              if (name.isEmpty) return;
              await ref.read(teamRepositoryProvider).create(
                    name: name,
                    colorHex: '#000000',
                    sport: SportType.cricket,
                  );
              if (ctx.mounted) Navigator.pop(ctx);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }
}

class _TeamsTab extends ConsumerWidget {
  const _TeamsTab();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final teams = ref.watch(teamsStreamProvider);
    return teams.when(
      data: (list) => ListView.builder(
        itemCount: list.length,
        itemBuilder: (context, i) {
          final team = list[i];
          return Dismissible(
            key: ValueKey(team.id),
            direction: DismissDirection.endToStart,
            confirmDismiss: (_) async {
              return await showDialog<bool>(
                    context: context,
                    builder: (ctx) => AlertDialog(
                      title: const Text('Delete team?'),
                      actions: [
                        TextButton(
                            onPressed: () => Navigator.pop(ctx, false),
                            child: const Text('Cancel')),
                        FilledButton(
                            onPressed: () => Navigator.pop(ctx, true),
                            child: const Text('Delete')),
                      ],
                    ),
                  ) ??
                  false;
            },
            onDismissed: (_) =>
                ref.read(teamRepositoryProvider).delete(team.id),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Color(
                  int.parse(team.colorHex.replaceFirst('#', ''), radix: 16) |
                      0xFF000000,
                ),
              ),
              title: Text(team.name),
              subtitle: Text(team.sport.label),
              onTap: () => context.push('/players/team/${team.id}'),
            ),
          );
        },
      ),
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Text('$e'),
    );
  }
}

class _PlayersTab extends ConsumerStatefulWidget {
  const _PlayersTab();

  @override
  ConsumerState<_PlayersTab> createState() => _PlayersTabState();
}

class _PlayersTabState extends ConsumerState<_PlayersTab> {
  String? _teamFilter;
  final _search = TextEditingController();

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final playersAsync = ref.watch(allPlayersStreamProvider);
    final teamsAsync = ref.watch(teamsStreamProvider);

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(8),
          child: TextField(
            controller: _search,
            decoration: const InputDecoration(
              labelText: 'Search players',
              prefixIcon: Icon(Icons.search),
            ),
            onChanged: (_) => setState(() {}),
          ),
        ),
        teamsAsync.when(
          data: (teams) => DropdownButton<String?>(
            value: _teamFilter,
            hint: const Text('Filter by team'),
            items: [
              const DropdownMenuItem(value: null, child: Text('All teams')),
              ...teams.map(
                (t) => DropdownMenuItem(value: t.id, child: Text(t.name)),
              ),
            ],
            onChanged: (v) => setState(() => _teamFilter = v),
          ),
          loading: () => const SizedBox.shrink(),
          error: (e, st) => const SizedBox.shrink(),
        ),
        Expanded(
          child: playersAsync.when(
            data: (players) {
              final q = _search.text.toLowerCase();
              var filtered = players.where((p) {
                if (_teamFilter != null && p.teamId != _teamFilter) {
                  return false;
                }
                return p.name.toLowerCase().contains(q) || q.isEmpty;
              }).toList();
              return ListView.builder(
                itemCount: filtered.length,
                itemBuilder: (context, i) {
                  final p = filtered[i];
                  return ListTile(
                    title: Text(p.name),
                    subtitle: Text('#${p.jerseyNumber}'),
                  );
                },
              );
            },
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => Text('$e'),
          ),
        ),
      ],
    );
  }
}
