import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/colors.dart';
import '../../../core/utils/formatters.dart';
import '../../../shared/models/enums.dart';
import '../../../shared/models/match.dart';
import '../../../shared/models/team.dart';
import '../../match/data/match_repository.dart';
import '../../players/providers/teams_map_provider.dart';

/// Browse and search completed matches.
class MatchHistoryScreen extends ConsumerStatefulWidget {
  const MatchHistoryScreen({super.key});

  @override
  ConsumerState<MatchHistoryScreen> createState() => _MatchHistoryScreenState();
}

class _MatchHistoryScreenState extends ConsumerState<MatchHistoryScreen> {
  final _search = TextEditingController();
  SportType? _sportFilter;
  bool _recentFirst = true;
  List<GameMatch> _matches = [];
  Map<String, Team> _teams = {};
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => _loading = true);
    final list =
        await ref.read(matchRepositoryProvider).getAll(sport: _sportFilter);
    final teams = await ref.read(teamsMapProvider.future);
    if (!mounted) return;
    setState(() {
      _matches = list;
      _teams = teams;
      _loading = false;
    });
  }

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  String _matchTitle(GameMatch m) {
    final a = teamName(_teams, m.team1Id, fallback: 'Team A');
    final b = teamName(_teams, m.team2Id, fallback: 'Team B');
    return '$a vs $b';
  }

  bool _matchesSearch(GameMatch m, String q) {
    if (q.isEmpty) return true;
    final title = _matchTitle(m).toLowerCase();
    return title.contains(q) || m.id.toLowerCase().contains(q);
  }

  @override
  Widget build(BuildContext context) {
    var filtered = _matches.where((m) => _matchesSearch(m, _search.text.toLowerCase())).toList();
    if (!_recentFirst) filtered = filtered.reversed.toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Match History'),
        actions: [
          IconButton(
            icon: Icon(_recentFirst ? Icons.arrow_downward : Icons.arrow_upward),
            tooltip: _recentFirst ? 'Recent first' : 'Oldest first',
            onPressed: () => setState(() => _recentFirst = !_recentFirst),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8),
            child: TextField(
              controller: _search,
              decoration: const InputDecoration(
                labelText: 'Search by team name',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: (_) => setState(() {}),
            ),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Row(
              children: [
                FilterChip(
                  label: const Text('All'),
                  selected: _sportFilter == null,
                  onSelected: (_) {
                    setState(() => _sportFilter = null);
                    _load();
                  },
                ),
                ...SportType.values.map((s) {
                  return Padding(
                    padding: const EdgeInsets.only(left: 4),
                    child: FilterChip(
                      label: Text(s.label),
                      selected: _sportFilter == s,
                      onSelected: (_) {
                        setState(() => _sportFilter = s);
                        _load();
                      },
                    ),
                  );
                }),
              ],
            ),
          ),
          Expanded(
            child: _loading
                ? const Center(child: CircularProgressIndicator())
                : filtered.isEmpty
                    ? const Center(
                        child: Text('No matches yet. Start your first match!'),
                      )
                    : RefreshIndicator(
                        onRefresh: _load,
                        child: ListView.builder(
                          itemCount: filtered.length,
                          itemBuilder: (context, i) {
                            final m = filtered[i];
                            final t1 = teamName(_teams, m.team1Id);
                            final t2 = teamName(_teams, m.team2Id);
                            final winner = m.winnerId == m.team1Id
                                ? t1
                                : m.winnerId == m.team2Id
                                    ? t2
                                    : null;

                            return Dismissible(
                              key: ValueKey(m.id),
                              direction: DismissDirection.endToStart,
                              confirmDismiss: (_) => _confirmDelete(context),
                              onDismissed: (_) async {
                                await ref
                                    .read(matchRepositoryProvider)
                                    .delete(m.id);
                                _load();
                              },
                              child: Card(
                                margin: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 6,
                                ),
                                child: ListTile(
                                  leading: Text(
                                    _sportEmoji(m.sport),
                                    style: const TextStyle(fontSize: 28),
                                  ),
                                  title: Text(_matchTitle(m)),
                                  subtitle: Text(
                                    '${m.format.label} · '
                                    '${m.startedAt != null ? Formatters.dateShort.format(m.startedAt!) : "—"}',
                                  ),
                                  trailing: winner != null
                                      ? Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.end,
                                          children: [
                                            const Icon(Icons.emoji_events,
                                                color: AppColors.success,
                                                size: 20),
                                            Text(
                                              winner,
                                              style: const TextStyle(
                                                color: AppColors.success,
                                                fontSize: 12,
                                              ),
                                            ),
                                          ],
                                        )
                                      : null,
                                  onTap: () => context.push(
                                    '/match/summary?matchId=${m.id}',
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
          ),
        ],
      ),
    );
  }

  String _sportEmoji(SportType sport) {
    switch (sport) {
      case SportType.cricket:
        return '🏏';
      case SportType.football:
        return '⚽';
      case SportType.basketball:
        return '🏀';
    }
  }

  Future<bool> _confirmDelete(BuildContext context) async {
    return await showDialog<bool>(
          context: context,
          builder: (ctx) => AlertDialog(
            title: const Text('Delete match?'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx, false),
                child: const Text('Cancel'),
              ),
              FilledButton(
                onPressed: () => Navigator.pop(ctx, true),
                child: const Text('Delete'),
              ),
            ],
          ),
        ) ??
        false;
  }
}
