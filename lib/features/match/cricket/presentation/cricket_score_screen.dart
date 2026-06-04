import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/utils/sound_service.dart';
import '../../../../shared/models/enums.dart';
import '../../../../shared/models/player.dart';
import '../../../../shared/models/match.dart';
import '../../data/match_repository.dart';
import '../providers/cricket_score_provider.dart';
import '../../../players/presentation/widgets/add_player_bottom_sheet.dart';
import '../../../players/providers/player_provider.dart';
import '../../../players/providers/teams_map_provider.dart';
import '../../providers/match_event_provider.dart';

/// Future provider to fetch match by ID.
final matchFutureProvider = FutureProvider.family<GameMatch?, String>((ref, id) {
  return ref.watch(matchRepositoryProvider).getById(id);
});

/// Live cricket scoring screen.
class CricketScoreScreen extends ConsumerWidget {
  const CricketScoreScreen({super.key, required this.matchId});

  final String matchId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scoreAsync = ref.watch(cricketScoreProvider(matchId));

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        appBar: AppBar(
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () {
              HapticFeedback.lightImpact();
              context.pop();
            },
          ),
          title: Text(
            'CRICKET LIVE',
            style: TextStyle(
              color: Theme.of(context).colorScheme.onSurface,
              fontWeight: FontWeight.bold,
            ),
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.undo),
              onPressed: () {
                ref.read(cricketScoreProvider(matchId).notifier).undoLastBall();
              },
            ),
            IconButton(
              icon: const Icon(Icons.lock_outline),
              onPressed: () => _showLockDialog(context, ref),
            ),
          ],
          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.sports_cricket), text: 'Scoring Board'),
              Tab(icon: Icon(Icons.table_chart), text: 'Scorecard'),
            ],
          ),
        ),
        body: scoreAsync.when(
          data: (state) => TabBarView(
            children: [
              _ScoringBoardTab(matchId: matchId, state: state),
              _ScorecardTab(matchId: matchId, state: state),
            ],
          ),
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => Center(child: Text('Error: $e')),
        ),
      ),
    );
  }

  void _showLockDialog(BuildContext context, WidgetRef ref) {
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Referee Lock'),
        content: const Text('Referee Lock is enabled for official scoring matches.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('OK')),
        ],
      ),
    );
  }
}

class _ScoringBoardTab extends ConsumerWidget {
  const _ScoringBoardTab({required this.matchId, required this.state});
  final String matchId;
  final CricketScoreState state;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final innings = state.currentInnings;
    final scoreExt = Theme.of(context).extension<ScoreDisplayThemeExtension>();

    if (innings == null) {
      return Center(
        child: FutureBuilder<GameMatch?>(
          future: ref.read(matchRepositoryProvider).getById(matchId),
          builder: (context, snapshot) {
            if (!snapshot.hasData) return const CircularProgressIndicator();
            final match = snapshot.data!;
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('Match setup complete. Ready to begin?'),
                const SizedBox(height: 16),
                FilledButton(
                  onPressed: () async {
                    await ref.read(cricketScoreProvider(matchId).notifier).startInnings(
                          battingTeamId: match.tossDec == TossDecision.bat
                              ? match.tossWinnerId!
                              : (match.tossWinnerId == match.team1Id ? match.team2Id : match.team1Id),
                          inningsNumber: 1,
                        );
                  },
                  child: const Text('Start First Innings'),
                ),
              ],
            );
          },
        ),
      );
    }

    final battingPlayersAsync = ref.watch(playersByTeamStreamProvider(innings.battingTeamId));
    final matchFuture = ref.watch(matchFutureProvider(matchId));
    final match = matchFuture.valueOrNull;
    final bowlingTeamId = match != null
        ? (match.team1Id == innings.battingTeamId ? match.team2Id : match.team1Id)
        : '';
    final bowlingPlayersAsync = ref.watch(playersByTeamStreamProvider(bowlingTeamId));

    String getPlayerName(AsyncValue<List<Player>> playersAsync, String? id) {
      if (id == null) return 'Select Player';
      return playersAsync.when(
        data: (list) {
          final found = list.where((p) => p.id == id);
          return found.isNotEmpty ? found.first.name : 'Unknown Player';
        },
        loading: () => 'Loading...',
        error: (e, st) => 'Error',
      );
    }

    final strikerName = getPlayerName(battingPlayersAsync, state.strikerId);
    final nonStrikerName = getPlayerName(battingPlayersAsync, state.nonStrikerId);
    final bowlerName = getPlayerName(bowlingPlayersAsync, state.bowlerId);

    return Column(
      children: [
        // Live score display
        Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  FutureBuilder<GameMatch?>(
                    future: ref.read(matchRepositoryProvider).getById(matchId),
                    builder: (context, snapshot) {
                      final t1 = snapshot.data?.team1Id ?? 'Team A';
                      return Consumer(
                        builder: (context, ref, _) {
                          final map = ref.watch(teamsMapProvider).valueOrNull ?? {};
                          return _TeamScore(
                            label: map[t1]?.name ?? 'Team A',
                            score: innings.battingTeamId == t1
                                ? '${innings.totalRuns}/${innings.wickets}'
                                : '—/—',
                            fontSize: scoreExt?.scoreFontSize ?? 48,
                            isActive: innings.battingTeamId == t1,
                          );
                        },
                      );
                    },
                  ),
                  Text(
                    'vs',
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.onSurface,
                      fontSize: 16,
                    ),
                  ),
                  FutureBuilder<GameMatch?>(
                    future: ref.read(matchRepositoryProvider).getById(matchId),
                    builder: (context, snapshot) {
                      final t2 = snapshot.data?.team2Id ?? 'Team B';
                      return Consumer(
                        builder: (context, ref, _) {
                          final map = ref.watch(teamsMapProvider).valueOrNull ?? {};
                          return _TeamScore(
                            label: map[t2]?.name ?? 'Team B',
                            score: innings.battingTeamId == t2
                                ? '${innings.totalRuns}/${innings.wickets}'
                                : '—/—',
                            fontSize: scoreExt?.scoreFontSize ?? 48,
                            isActive: innings.battingTeamId == t2,
                          );
                        },
                      );
                    },
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                '${Formatters.formatOvers(innings.overs, innings.balls)} overs',
                style: const TextStyle(color: AppColors.textSecondaryDark, fontSize: 14),
              ),
            ],
          ),
        ),

        // Batsmen and Bowler selection cards
        Card(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: _PlayerTile(
                        label: 'Striker 🏏',
                        name: strikerName,
                        onTap: () => _showPlayerSelection(
                          context: context,
                          ref: ref,
                          teamId: innings.battingTeamId,
                          title: 'Select Striker',
                          selectedId: state.strikerId,
                          onSelected: (id) => ref.read(cricketScoreProvider(matchId).notifier).setStriker(id),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _PlayerTile(
                        label: 'Non-Striker',
                        name: nonStrikerName,
                        onTap: () => _showPlayerSelection(
                          context: context,
                          ref: ref,
                          teamId: innings.battingTeamId,
                          title: 'Select Non-Striker',
                          selectedId: state.nonStrikerId,
                          onSelected: (id) => ref.read(cricketScoreProvider(matchId).notifier).setNonStriker(id),
                        ),
                      ),
                    ),
                  ],
                ),
                const Divider(height: 20),
                _PlayerTile(
                  label: 'Active Bowler ⚾',
                  name: bowlerName,
                  onTap: () => _showPlayerSelection(
                    context: context,
                    ref: ref,
                    teamId: bowlingTeamId,
                    title: 'Select Bowler',
                    selectedId: state.bowlerId,
                    onSelected: (id) => ref.read(cricketScoreProvider(matchId).notifier).setBowler(id),
                  ),
                ),
              ],
            ),
          ),
        ),

        Divider(color: Theme.of(context).colorScheme.outline),

        // Scoring keys grid
        Expanded(
          child: GridView.count(
            crossAxisCount: 4,
            padding: const EdgeInsets.all(12),
            mainAxisSpacing: 8,
            crossAxisSpacing: 8,
            children: [
              _ScoreBtn('0', () => _record(context, ref, MatchEventType.run0, 0)),
              _ScoreBtn('1', () => _record(context, ref, MatchEventType.run1, 1)),
              _ScoreBtn('2', () => _record(context, ref, MatchEventType.run2, 2)),
              _ScoreBtn('3', () => _record(context, ref, MatchEventType.run3, 3)),
              _ScoreBtn('4', () => _record(context, ref, MatchEventType.run4, 4)),
              _ScoreBtn('6', () => _record(context, ref, MatchEventType.run6, 6)),
              _ScoreBtn('W', () => _record(context, ref, MatchEventType.wicket, 0, wicket: true)),
              _ScoreBtn('Wd', () => _record(context, ref, MatchEventType.wide, 1, countsBall: false)),
              _ScoreBtn('Nb', () => _record(context, ref, MatchEventType.noBall, 1, countsBall: false)),
              _ScoreBtn('LB', () => _record(context, ref, MatchEventType.legBye, 1)),
              _ScoreBtn('B', () => _record(context, ref, MatchEventType.bye, 1)),
              _ScoreBtn('Pen', () => _record(context, ref, MatchEventType.penalty, 1)),
            ],
          ),
        ),
      ],
    );
  }

  void _showPlayerSelection({
    required BuildContext context,
    required WidgetRef ref,
    required String teamId,
    required String title,
    required String? selectedId,
    required ValueChanged<String?> onSelected,
  }) {
    showDialog<void>(
      context: context,
      builder: (ctx) {
        return Consumer(
          builder: (context, ref, _) {
            final playersAsync = ref.watch(playersByTeamStreamProvider(teamId));
            final teamsMapAsync = ref.watch(teamsMapProvider);
            final teamNameStr = teamsMapAsync.valueOrNull?[teamId]?.name ?? 'Team';

            return AlertDialog(
              title: Text('$title ($teamNameStr)'),
              content: Container(
                width: double.maxFinite,
                constraints: const BoxConstraints(maxHeight: 400),
                child: playersAsync.when(
                  data: (players) {
                    return Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (players.isEmpty)
                          const Padding(
                            padding: EdgeInsets.symmetric(vertical: 24),
                            child: Text('No players registered on this team.', style: TextStyle(fontSize: 14)),
                          )
                        else
                          Expanded(
                            child: ListView.builder(
                              shrinkWrap: true,
                              itemCount: players.length,
                              itemBuilder: (context, idx) {
                                final player = players[idx];
                                final isSelected = player.id == selectedId;
                                return ListTile(
                                  leading: CircleAvatar(
                                    child: Text('${player.jerseyNumber}'),
                                  ),
                                  title: Text(player.name),
                                  subtitle: player.position != null ? Text(player.position!) : null,
                                  trailing: isSelected ? const Icon(Icons.check, color: Colors.green) : null,
                                  onTap: () {
                                    onSelected(player.id);
                                    Navigator.pop(ctx);
                                  },
                                );
                              },
                            ),
                          ),
                        const SizedBox(height: 12),
                        FilledButton.icon(
                          onPressed: () {
                            Navigator.pop(ctx);
                            showModalBottomSheet<void>(
                              context: context,
                              isScrollControlled: true,
                              builder: (context) => AddPlayerBottomSheet(teamId: teamId),
                            );
                          },
                          icon: const Icon(Icons.add),
                          label: const Text('Quick Add Player'),
                        ),
                      ],
                    );
                  },
                  loading: () => const Center(child: CircularProgressIndicator()),
                  error: (e, _) => Center(child: Text('Error: $e')),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(ctx),
                  child: const Text('Cancel'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  Future<void> _record(
    BuildContext context,
    WidgetRef ref,
    MatchEventType type,
    int runs, {
    bool countsBall = true,
    bool wicket = false,
  }) async {
    // Safety check that striker, non-striker, bowler are selected
    if (state.strikerId == null || state.nonStrikerId == null || state.bowlerId == null) {
      HapticFeedback.vibrate();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select Striker, Non-Striker, and Bowler first!'),
          backgroundColor: Colors.orange,
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    HapticFeedback.mediumImpact();
    if (wicket) HapticFeedback.heavyImpact();
    final sound = ref.read(soundServiceProvider);
    if (wicket) {
      await sound.playWicket();
    } else {
      await sound.playScore();
    }
    await ref.read(cricketScoreProvider(matchId).notifier).recordBall(
          eventType: type,
          runs: runs,
          countsBall: countsBall && type != MatchEventType.wide && type != MatchEventType.noBall,
        );
  }
}

class _PlayerTile extends StatelessWidget {
  const _PlayerTile({
    required this.label,
    required this.name,
    required this.onTap,
  });

  final String label;
  final String name;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isUnselected = name == 'Select Player' || name == 'Loading...';
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
        decoration: BoxDecoration(
          border: Border.all(color: scheme.outline.withValues(alpha: 0.3)),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: TextStyle(
                color: scheme.onSurface.withValues(alpha: 0.6),
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                Expanded(
                  child: Text(
                    name,
                    style: TextStyle(
                      color: isUnselected ? scheme.primary : scheme.onSurface,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Icon(Icons.arrow_drop_down, color: scheme.primary),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _TeamScore extends StatelessWidget {
  const _TeamScore({
    required this.label,
    required this.score,
    required this.fontSize,
    required this.isActive,
  });
  final String label;
  final String score;
  final double fontSize;
  final bool isActive;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          label,
          style: TextStyle(
            color: isActive ? Theme.of(context).colorScheme.primary : AppColors.textSecondaryDark,
            fontSize: 14,
            fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
          ),
        ),
        Text(
          score,
          style: TextStyle(
            color: isActive ? AppColors.white : AppColors.textSecondaryDark,
            fontSize: fontSize,
            fontWeight: FontWeight.bold,
            fontFeatures: AppTheme.tabularFigures,
          ),
        ),
      ],
    );
  }
}

class _ScoreBtn extends StatelessWidget {
  const _ScoreBtn(this.label, this.onTap);
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: AppTheme.cricketScoreButtonSize,
      height: AppTheme.cricketScoreButtonSize,
      child: FilledButton(
        onPressed: onTap,
        style: FilledButton.styleFrom(
          backgroundColor: Theme.of(context).colorScheme.surfaceContainerHighest,
          minimumSize: const Size(AppTheme.cricketScoreButtonSize, AppTheme.cricketScoreButtonSize),
        ),
        child: Text(label, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
      ),
    );
  }
}

/// Statistics classes helper.
class _BatsmanStats {
  _BatsmanStats({required this.name, required this.runs, required this.balls});
  final String name;
  int runs;
  int balls;
}

class _BowlerStats {
  _BowlerStats({required this.name, required this.runsConceded, required this.ballsBowled, required this.wickets});
  final String name;
  int runsConceded;
  int ballsBowled;
  int wickets;
}

class _ScorecardTab extends ConsumerWidget {
  const _ScorecardTab({required this.matchId, required this.state});
  final String matchId;
  final CricketScoreState state;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final innings = state.currentInnings;
    if (innings == null) {
      return const Center(child: Text('No live innings started yet.'));
    }

    final battingPlayersAsync = ref.watch(playersByTeamStreamProvider(innings.battingTeamId));
    final matchFuture = ref.watch(matchFutureProvider(matchId));
    final match = matchFuture.valueOrNull;
    final bowlingTeamId = match != null
        ? (match.team1Id == innings.battingTeamId ? match.team2Id : match.team1Id)
        : '';
    final bowlingPlayersAsync = ref.watch(playersByTeamStreamProvider(bowlingTeamId));

    final eventsState = ref.watch(matchEventsProvider(matchId));
    final events = eventsState.activeEvents;

    final battingPlayers = battingPlayersAsync.valueOrNull ?? [];
    final bowlingPlayers = bowlingPlayersAsync.valueOrNull ?? [];

    final Map<String, _BatsmanStats> batsmanStatsMap = {};
    final Map<String, _BowlerStats> bowlerStatsMap = {};

    for (final event in events) {
      if (event.playerId != null) {
        final player = battingPlayers.firstWhere(
          (p) => p.id == event.playerId,
          orElse: () => Player(id: event.playerId!, teamId: '', name: 'Unknown', jerseyNumber: 0, createdAt: DateTime.now()),
        );
        final stats = batsmanStatsMap.putIfAbsent(
          event.playerId!,
          () => _BatsmanStats(name: player.name, runs: 0, balls: 0),
        );
        if (event.eventType != MatchEventType.wide) {
          stats.balls++;
        }
        if (event.eventType != MatchEventType.wicket) {
          stats.runs += event.value;
        }
      }

      if (event.metadata != null && event.metadata!.isNotEmpty) {
        final bowlerId = event.metadata!;
        final bowler = bowlingPlayers.firstWhere(
          (p) => p.id == bowlerId,
          orElse: () => Player(id: bowlerId, teamId: '', name: 'Unknown', jerseyNumber: 0, createdAt: DateTime.now()),
        );
        final stats = bowlerStatsMap.putIfAbsent(
          bowlerId,
          () => _BowlerStats(name: bowler.name, runsConceded: 0, ballsBowled: 0, wickets: 0),
        );
        if (event.eventType != MatchEventType.wide && event.eventType != MatchEventType.noBall) {
          stats.ballsBowled++;
        }
        if (event.eventType == MatchEventType.wicket) {
          stats.wickets++;
        } else {
          stats.runsConceded += event.value;
        }
      }
    }

    final battingList = batsmanStatsMap.values.toList();
    final bowlingList = bowlerStatsMap.values.toList();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'BATTING',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold, color: Theme.of(context).colorScheme.primary),
          ),
          const SizedBox(height: 8),
          if (battingList.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 16),
              child: Text('No batting events recorded yet.'),
            )
          else
            Table(
              columnWidths: const {
                0: FlexColumnWidth(3),
                1: FlexColumnWidth(1),
                2: FlexColumnWidth(1),
                3: FlexColumnWidth(1),
              },
              children: [
                TableRow(
                  decoration: BoxDecoration(color: Theme.of(context).colorScheme.surfaceContainerHighest),
                  children: const [
                    Padding(padding: EdgeInsets.all(8), child: Text('Batsman', style: TextStyle(fontWeight: FontWeight.bold))),
                    Padding(padding: EdgeInsets.all(8), child: Text('R', style: TextStyle(fontWeight: FontWeight.bold))),
                    Padding(padding: EdgeInsets.all(8), child: Text('B', style: TextStyle(fontWeight: FontWeight.bold))),
                    Padding(padding: EdgeInsets.all(8), child: Text('SR', style: TextStyle(fontWeight: FontWeight.bold))),
                  ],
                ),
                ...battingList.map((stat) {
                  final sr = stat.balls > 0 ? (stat.runs / stat.balls * 100).toStringAsFixed(1) : '0.0';
                  return TableRow(
                    children: [
                      Padding(padding: const EdgeInsets.all(8), child: Text(stat.name)),
                      Padding(padding: const EdgeInsets.all(8), child: Text('${stat.runs}')),
                      Padding(padding: const EdgeInsets.all(8), child: Text('${stat.balls}')),
                      Padding(padding: const EdgeInsets.all(8), child: Text(sr)),
                    ],
                  );
                }),
              ],
            ),
          const SizedBox(height: 32),
          Text(
            'BOWLING',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold, color: Theme.of(context).colorScheme.primary),
          ),
          const SizedBox(height: 8),
          if (bowlingList.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 16),
              child: Text('No bowling events recorded yet.'),
            )
          else
            Table(
              columnWidths: const {
                0: FlexColumnWidth(3),
                1: FlexColumnWidth(1.2),
                2: FlexColumnWidth(1),
                3: FlexColumnWidth(1),
                4: FlexColumnWidth(1),
              },
              children: [
                TableRow(
                  decoration: BoxDecoration(color: Theme.of(context).colorScheme.surfaceContainerHighest),
                  children: const [
                    Padding(padding: EdgeInsets.all(8), child: Text('Bowler', style: TextStyle(fontWeight: FontWeight.bold))),
                    Padding(padding: EdgeInsets.all(8), child: Text('O', style: TextStyle(fontWeight: FontWeight.bold))),
                    Padding(padding: EdgeInsets.all(8), child: Text('R', style: TextStyle(fontWeight: FontWeight.bold))),
                    Padding(padding: EdgeInsets.all(8), child: Text('W', style: TextStyle(fontWeight: FontWeight.bold))),
                    Padding(padding: EdgeInsets.all(8), child: Text('Econ', style: TextStyle(fontWeight: FontWeight.bold))),
                  ],
                ),
                ...bowlingList.map((stat) {
                  final oversStr = Formatters.formatOvers(stat.ballsBowled ~/ 6, stat.ballsBowled % 6);
                  final doubleOvers = (stat.ballsBowled ~/ 6) + (stat.ballsBowled % 6) / 6.0;
                  final econ = doubleOvers > 0 ? (stat.runsConceded / doubleOvers).toStringAsFixed(2) : '0.00';
                  return TableRow(
                    children: [
                      Padding(padding: const EdgeInsets.all(8), child: Text(stat.name)),
                      Padding(padding: const EdgeInsets.all(8), child: Text(oversStr)),
                      Padding(padding: const EdgeInsets.all(8), child: Text('${stat.runsConceded}')),
                      Padding(padding: const EdgeInsets.all(8), child: Text('${stat.wickets}')),
                      Padding(padding: const EdgeInsets.all(8), child: Text(econ)),
                    ],
                  );
                }),
              ],
            ),
        ],
      ),
    );
  }
}
