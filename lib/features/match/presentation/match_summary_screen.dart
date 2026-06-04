import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/db_service.dart';
import '../../../core/theme/colors.dart';
import '../../../shared/models/enums.dart';
import '../../../shared/models/football_match_data.dart';
import '../../../shared/models/match.dart';
import '../../../shared/models/team.dart';
import '../../../shared/widgets/shareable_scorecard_widget.dart';
import '../../players/providers/teams_map_provider.dart';
import '../../players/providers/player_provider.dart';
import '../data/match_repository.dart';
import '../providers/match_event_provider.dart';

/// Post-match summary with scorecard, events, and stats tabs.
class MatchSummaryScreen extends ConsumerStatefulWidget {
  const MatchSummaryScreen({super.key, required this.matchId});

  final String matchId;

  @override
  ConsumerState<MatchSummaryScreen> createState() => _MatchSummaryScreenState();
}

class _MatchSummaryScreenState extends ConsumerState<MatchSummaryScreen> {
  final _shareKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    final events = ref.watch(matchEventsProvider(widget.matchId));
    final teamsAsync = ref.watch(teamsMapProvider);

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Match Summary'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Scorecard'),
              Tab(text: 'Events'),
              Tab(text: 'Player Stats'),
            ],
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.share),
              onPressed: () => ShareableScorecard.share(_shareKey),
            ),
          ],
        ),
        body: Stack(
          children: [
            FutureBuilder(
              future: ref.read(matchRepositoryProvider).getById(widget.matchId),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }
                final match = snapshot.data!;
                return teamsAsync.when(
                  data: (teams) => TabBarView(
                    children: [
                      _ScorecardTab(match: match, teams: teams),
                      events.isLoading
                          ? const Center(child: CircularProgressIndicator())
                          : ListView.builder(
                              itemCount: events.events.length,
                              itemBuilder: (context, i) {
                                final e = events.events[i];
                                return ListTile(
                                  title: Text(e.eventType.name),
                                  subtitle: Text(e.timestamp.toString()),
                                  trailing: e.isUndone
                                      ? Text(
                                          'undone',
                                          style: TextStyle(
                                            color: Theme.of(context)
                                                .colorScheme
                                                .secondary,
                                          ),
                                        )
                                      : null,
                                );
                              },
                            ),
                      _PlayerStatsTab(match: match),
                    ],
                  ),
                  loading: () =>
                      const Center(child: CircularProgressIndicator()),
                  error: (e, _) => Center(child: Text('$e')),
                );
              },
            ),
            // Off-screen widget for share capture
            Positioned(
              left: -10000,
              top: 0,
              child: SizedBox(
                width: 400,
                child: ShareableScorecard(
                  matchId: widget.matchId,
                  boundaryKey: _shareKey,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ScorecardTab extends ConsumerWidget {
  const _ScorecardTab({required this.match, required this.teams});

  final GameMatch match;
  final Map<String, Team> teams;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t1 = teamName(teams, match.team1Id, fallback: 'Team A');
    final t2 = teamName(teams, match.team2Id, fallback: 'Team B');

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Text(
                  '$t1 vs $t2',
                  style: Theme.of(context).textTheme.titleLarge,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text('${match.sport.label} · ${match.format.label}'),
                Text('Status: ${match.status.name}'),
                if (match.winnerId != null)
                  Text(
                    'Winner: ${teamName(teams, match.winnerId)}',
                    style: const TextStyle(
                      color: AppColors.success,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        switch (match.sport) {
          SportType.cricket => _CricketScorecard(matchId: match.id),
          SportType.football => _FootballScorecard(matchId: match.id),
          SportType.basketball => _BasketballScorecard(matchId: match.id),
        },
      ],
    );
  }
}

class _CricketScorecard extends ConsumerWidget {
  const _CricketScorecard({required this.matchId});
  final String matchId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return FutureBuilder(
      future: DbService.instance.database.then((db) => db.query(
            'cricket_innings',
            where: 'match_id = ?',
            whereArgs: [matchId],
          )),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const LinearProgressIndicator();
        }
        final rows = snapshot.data!;
        if (rows.isEmpty) {
          return const Text('No innings data recorded.');
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: rows.map((row) {
            return ListTile(
              title: Text(
                'Innings ${row['innings_number']}: '
                '${row['total_runs']}/${row['wickets']} '
                '(${row['overs']}.${row['balls']} ov)',
              ),
            );
          }).toList(),
        );
      },
    );
  }
}

class _FootballScorecard extends ConsumerWidget {
  const _FootballScorecard({required this.matchId});
  final String matchId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return FutureBuilder(
      future: DbService.instance.database.then((db) async {
        final rows = await db.query(
          'football_match_data',
          where: 'match_id = ?',
          whereArgs: [matchId],
        );
        if (rows.isEmpty) return null;
        final row = rows.first;
        return FootballMatchData(
          matchId: matchId,
          team1Goals: row['team1_goals']! as int,
          team2Goals: row['team2_goals']! as int,
        );
      }),
      builder: (context, snapshot) {
        final data = snapshot.data;
        if (data == null) return const Text('No football data.');
        return Text(
          'Final score: ${data.team1Goals} — ${data.team2Goals}',
          style: Theme.of(context).textTheme.titleMedium,
        );
      },
    );
  }
}

class _BasketballScorecard extends ConsumerWidget {
  const _BasketballScorecard({required this.matchId});
  final String matchId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return FutureBuilder(
      future: DbService.instance.database.then((db) => db.query(
            'basketball_match_data',
            where: 'match_id = ?',
            whereArgs: [matchId],
          )),
      builder: (context, snapshot) {
        if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return const Text('No basketball data.');
        }
        final row = snapshot.data!.first;
        return Text(
          'Final: ${row['team1_total']} — ${row['team2_total']}',
          style: Theme.of(context).textTheme.titleMedium,
        );
      },
    );
  }
}

class _PlayerStatsTab extends ConsumerWidget {
  const _PlayerStatsTab({required this.match});
  final GameMatch match;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final eventsState = ref.watch(matchEventsProvider(match.id));
    final playersAsync = ref.watch(allPlayersStreamProvider);

    if (eventsState.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    return playersAsync.when(
      data: (players) {
        final playersMap = {for (var p in players) p.id: p};
        final Map<String, Map<MatchEventType, int>> statsByPlayer = {};

        for (final e in eventsState.activeEvents) {
          final pid = e.playerId;
          if (pid != null) {
            statsByPlayer.putIfAbsent(pid, () => {});
            final current = statsByPlayer[pid]![e.eventType] ?? 0;
            // if event has value > 0 (like points or runs), we add the value, else we just count occurrences
            statsByPlayer[pid]![e.eventType] = current + (e.value > 0 ? e.value : 1);
          }
        }

        if (statsByPlayer.isEmpty) {
          return const Center(child: Text('No player stats available.'));
        }

        return ListView.builder(
          itemCount: statsByPlayer.length,
          itemBuilder: (context, i) {
            final pid = statsByPlayer.keys.elementAt(i);
            final player = playersMap[pid];
            final stats = statsByPlayer[pid]!;

            if (player == null) return const SizedBox.shrink();

            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: ListTile(
                leading: CircleAvatar(child: Text(player.jerseyNumber.toString())),
                title: Text(player.name),
                subtitle: Text(_formatStats(stats, match.sport)),
              ),
            );
          },
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Center(child: Text('Error loading players: $e')),
    );
  }

  String _formatStats(Map<MatchEventType, int> stats, SportType sport) {
    final parts = <String>[];

    if (sport == SportType.basketball) {
      final pts = (stats[MatchEventType.freeThrow] ?? 0) +
          (stats[MatchEventType.twoPointer] ?? 0) +
          (stats[MatchEventType.threePointer] ?? 0);
      if (pts > 0) parts.add('$pts Pts');

      final fouls = stats[MatchEventType.foul] ?? 0;
      if (fouls > 0) parts.add('$fouls Fouls');
    } else if (sport == SportType.football) {
      final goals = stats[MatchEventType.goal] ?? 0;
      if (goals > 0) parts.add('$goals Goals');

      final yellow = stats[MatchEventType.yellowCard] ?? 0;
      if (yellow > 0) parts.add('$yellow Yellow');

      final red = stats[MatchEventType.redCard] ?? 0;
      if (red > 0) parts.add('$red Red');
    } else if (sport == SportType.cricket) {
      final runs = (stats[MatchEventType.run1] ?? 0) +
          (stats[MatchEventType.run2] ?? 0) +
          (stats[MatchEventType.run3] ?? 0) +
          (stats[MatchEventType.run4] ?? 0) +
          (stats[MatchEventType.run6] ?? 0);
      if (runs > 0) parts.add('$runs Runs');

      final wickets = stats[MatchEventType.wicket] ?? 0;
      if (wickets > 0) parts.add('$wickets Wickets');
    }

    if (parts.isEmpty) {
      for (final entry in stats.entries) {
        parts.add('${entry.key.name}: ${entry.value}');
      }
    }

    return parts.join(' • ');
  }
}
