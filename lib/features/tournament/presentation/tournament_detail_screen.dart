import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../shared/models/enums.dart';
import '../../../shared/models/fixture.dart';
import '../../players/providers/teams_map_provider.dart';
import '../providers/tournament_provider.dart';

/// Tournament detail with fixtures, points table, and bracket.
class TournamentDetailScreen extends ConsumerWidget {
  const TournamentDetailScreen({super.key, required this.tournamentId});

  final String tournamentId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tournament = ref.watch(tournamentByIdProvider(tournamentId));
    final fixtures = ref.watch(fixturesStreamProvider(tournamentId));
    final teamsAsync = ref.watch(teamsMapProvider);

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: tournament.when(
            data: (t) => Text(t?.name ?? 'Tournament'),
            loading: () => const Text('Tournament'),
            error: (e, st) => const Text('Tournament'),
          ),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Fixtures'),
              Tab(text: 'Points Table'),
              Tab(text: 'Bracket'),
            ],
          ),
        ),
        body: teamsAsync.when(
          data: (teams) => TabBarView(
            children: [
              fixtures.when(
                data: (list) {
                  final byRound = <int, List<Fixture>>{};
                  for (final f in list) {
                    byRound.putIfAbsent(f.round, () => []).add(f);
                  }
                  final rounds = byRound.keys.toList()..sort();
                  return ListView(
                    children: rounds.expand((round) {
                      final items = byRound[round]!;
                      return [
                        Padding(
                          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                          child: Text(
                            'Round $round',
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                        ),
                        ...items.map((f) {
                          final t1 = teamName(teams, f.team1Id);
                          final t2 = teamName(teams, f.team2Id);
                          return ListTile(
                            title: Text('$t1 vs $t2'),
                            trailing: Chip(label: Text(f.status.name)),
                            onTap: () {
                              if (f.status == FixtureStatus.scheduled) {
                                tournament.whenData((t) {
                                  if (t != null) {
                                    context.push(
                                      '/match/setup?sport=${t.sport.name}&tournamentId=$tournamentId&fixtureId=${f.id}',
                                    );
                                  }
                                });
                              } else if (f.matchId != null) {
                                context.push(
                                  '/match/summary?matchId=${f.matchId}',
                                );
                              }
                            },
                          );
                        }),
                      ];
                    }).toList(),
                  );
                },
                loading: () =>
                    const Center(child: CircularProgressIndicator()),
                error: (e, _) => Center(child: Text('$e')),
              ),
              ref.watch(pointsTableProvider(tournamentId)).when(
                    data: (rows) => SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: DataTable(
                        columns: const [
                          DataColumn(label: Text('Pos')),
                          DataColumn(label: Text('Team')),
                          DataColumn(label: Text('P')),
                          DataColumn(label: Text('W')),
                          DataColumn(label: Text('D')),
                          DataColumn(label: Text('L')),
                          DataColumn(label: Text('Pts')),
                        ],
                        rows: List.generate(rows.length, (i) {
                          final r = rows[i];
                          return DataRow(
                            cells: [
                              DataCell(Text('${i + 1}')),
                              DataCell(Text(teamName(teams, r.teamId))),
                              DataCell(Text('${r.played}')),
                              DataCell(Text('${r.won}')),
                              DataCell(Text('${r.drawn}')),
                              DataCell(Text('${r.lost}')),
                              DataCell(Text('${r.points}')),
                            ],
                          );
                        }),
                      ),
                    ),
                    loading: () =>
                        const Center(child: CircularProgressIndicator()),
                    error: (e, _) => Text('$e'),
                  ),
              const Center(child: Text('Knockout bracket (CustomPainter)')),
            ],
          ),
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => Center(child: Text('$e')),
        ),
      ),
    );
  }
}
