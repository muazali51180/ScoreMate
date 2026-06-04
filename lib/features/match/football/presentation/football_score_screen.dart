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
import '../providers/football_score_provider.dart';
import '../providers/match_timer_provider.dart';
import '../../../players/presentation/widgets/add_player_bottom_sheet.dart';
import '../../../players/providers/player_provider.dart';
import '../../../players/providers/teams_map_provider.dart';

/// Private future provider to fetch match by ID.
final _matchFutureProvider = FutureProvider.family<GameMatch?, String>((ref, id) {
  return ref.watch(matchRepositoryProvider).getById(id);
});

/// Live football scoring screen.
class FootballScoreScreen extends ConsumerStatefulWidget {
  const FootballScoreScreen({super.key, required this.matchId});

  final String matchId;

  @override
  ConsumerState<FootballScoreScreen> createState() => _FootballScoreScreenState();
}

class _FootballScoreScreenState extends ConsumerState<FootballScoreScreen> {
  MatchFormat? _format;

  @override
  void initState() {
    super.initState();
    Future.microtask(() async {
      final match =
          await ref.read(matchRepositoryProvider).getById(widget.matchId);
      if (mounted && match != null) setState(() => _format = match.format);
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_format == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    final params = MatchTimerParams(matchId: widget.matchId, format: _format!);
    final dataAsync = ref.watch(footballScoreProvider(widget.matchId));
    final timer = ref.watch(matchTimerProvider(params));

    return Scaffold(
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
          timer.currentHalf == 1 ? '1ST HALF' : '2ND HALF',
          style: TextStyle(
              color: Theme.of(context).colorScheme.onSurface,
              fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.undo),
            onPressed: () => ref
                .read(footballScoreProvider(widget.matchId).notifier)
                .undoLast(),
          ),
          IconButton(icon: const Icon(Icons.lock_outline), onPressed: () {}),
        ],
      ),
      body: dataAsync.when(
        data: (data) {
          final timerParams =
              MatchTimerParams(matchId: widget.matchId, format: _format!);
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    FutureBuilder<GameMatch?>(
                      future: ref.read(matchRepositoryProvider).getById(widget.matchId),
                      builder: (context, snapshot) {
                        final t1 = snapshot.data?.team1Id ?? '';
                        return Consumer(
                          builder: (context, ref, _) {
                            final map = ref.watch(teamsMapProvider).valueOrNull ?? {};
                            return _ScoreDisplay(
                              label: map[t1]?.name ?? 'Team A',
                              goals: data.team1Goals,
                            );
                          },
                        );
                      },
                    ),
                    const Text('—', style: TextStyle(color: AppColors.white, fontSize: 24)),
                    FutureBuilder<GameMatch?>(
                      future: ref.read(matchRepositoryProvider).getById(widget.matchId),
                      builder: (context, snapshot) {
                        final t2 = snapshot.data?.team2Id ?? '';
                        return Consumer(
                          builder: (context, ref, _) {
                            final map = ref.watch(teamsMapProvider).valueOrNull ?? {};
                            return _ScoreDisplay(
                              label: map[t2]?.name ?? 'Team B',
                              goals: data.team2Goals,
                            );
                          },
                        );
                      },
                    ),
                  ],
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    Formatters.formatDuration(timer.elapsedSeconds),
                    style: TextStyle(
                      color: AppColors.white,
                      fontSize: 32,
                      fontFeatures: AppTheme.tabularFigures,
                    ),
                  ),
                  const SizedBox(width: 16),
                  IconButton(
                    icon: Icon(timer.isRunning ? Icons.pause : Icons.play_arrow),
                    onPressed: () {
                      final n = ref.read(matchTimerProvider(timerParams).notifier);
                      if (timer.isRunning) {
                        n.pause();
                      } else {
                        n.start();
                      }
                    },
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [1, 2, 3, 4, 5].map((m) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: OutlinedButton(
                      onPressed: () =>
                          ref
                              .read(matchTimerProvider(timerParams).notifier)
                              .addStoppageMinutes(m),
                      child: Text('+$m'),
                    ),
                  );
                }).toList(),
              ),
              Expanded(
                child: Row(
                  children: [
                    Expanded(
                      child: _TeamActions(
                        matchId: widget.matchId,
                        format: _format!,
                        isTeam1: true,
                        elapsedSeconds: timer.elapsedSeconds,
                      ),
                    ),
                    Expanded(
                      child: _TeamActions(
                        matchId: widget.matchId,
                        format: _format!,
                        isTeam1: false,
                        elapsedSeconds: timer.elapsedSeconds,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('$e')),
      ),
    );
  }
}

class _ScoreDisplay extends StatelessWidget {
  const _ScoreDisplay({required this.label, required this.goals});
  final String label;
  final int goals;

  @override
  Widget build(BuildContext context) {
    final ext = Theme.of(context).extension<ScoreDisplayThemeExtension>();
    return Column(
      children: [
        Text(label, style: const TextStyle(color: AppColors.textSecondaryDark, fontSize: 14)),
        Text(
          '[$goals]',
          style: TextStyle(
            color: AppColors.white,
            fontSize: ext?.scoreFontSize ?? 48,
            fontWeight: FontWeight.bold,
            fontFeatures: AppTheme.tabularFigures,
          ),
        ),
      ],
    );
  }
}

class _TeamActions extends ConsumerWidget {
  const _TeamActions({
    required this.matchId,
    required this.format,
    required this.isTeam1,
    required this.elapsedSeconds,
  });

  final String matchId;
  final MatchFormat format;
  final bool isTeam1;
  final int elapsedSeconds;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final matchFuture = ref.watch(_matchFutureProvider(matchId));
    final match = matchFuture.valueOrNull;
    if (match == null) return const SizedBox.shrink();

    final teamId = isTeam1 ? match.team1Id : match.team2Id;

    return Padding(
      padding: const EdgeInsets.all(8),
      child: Column(
        children: [
          Consumer(
            builder: (context, ref, _) {
              final map = ref.watch(teamsMapProvider).valueOrNull ?? {};
              return Text(
                map[teamId]?.name ?? (isTeam1 ? 'TEAM A' : 'TEAM B'),
                style: TextStyle(
                  color: Theme.of(context).colorScheme.onSurface,
                  fontWeight: FontWeight.bold,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              );
            },
          ),
          const SizedBox(height: 8),
          _ActionBtn('⚽ Goal', () {
            _selectPlayer(
              context: context,
              ref: ref,
              teamId: teamId,
              title: 'Select Goal Scorer',
              onSelected: (player) async {
                HapticFeedback.heavyImpact();
                await ref.read(soundServiceProvider).playGoal();
                await ref.read(footballScoreProvider(matchId).notifier).addGoal(
                      isTeam1: isTeam1,
                      playerId: player.id,
                      minute: elapsedSeconds ~/ 60,
                    );
              },
            );
          }),
          _ActionBtn('🟡 Yellow', () {
            _selectPlayer(
              context: context,
              ref: ref,
              teamId: teamId,
              title: 'Yellow Card to',
              onSelected: (player) async {
                await ref.read(soundServiceProvider).playCard();
                await ref.read(footballScoreProvider(matchId).notifier).addCard(
                      isTeam1: isTeam1,
                      playerId: player.id,
                      cardType: 'yellow',
                      minute: elapsedSeconds ~/ 60,
                    );
              },
            );
          }),
          _ActionBtn('🔴 Red', () {
            _selectPlayer(
              context: context,
              ref: ref,
              teamId: teamId,
              title: 'Red Card to',
              onSelected: (player) async {
                await ref.read(soundServiceProvider).playCard();
                await ref.read(footballScoreProvider(matchId).notifier).addCard(
                      isTeam1: isTeam1,
                      playerId: player.id,
                      cardType: 'red',
                      minute: elapsedSeconds ~/ 60,
                    );
              },
            );
          }),
          _ActionBtn('🔄 Sub', () {
            _selectPlayer(
              context: context,
              ref: ref,
              teamId: teamId,
              title: 'Player Out',
              onSelected: (playerOut) {
                _selectPlayer(
                  context: context,
                  ref: ref,
                  teamId: teamId,
                  title: 'Player In',
                  onSelected: (playerIn) async {
                    await ref.read(footballScoreProvider(matchId).notifier).addSubstitution(
                          teamId: teamId,
                          playerOutId: playerOut.id,
                          playerInId: playerIn.id,
                          minute: elapsedSeconds ~/ 60,
                        );
                  },
                );
              },
            );
          }),
        ],
      ),
    );
  }

  void _selectPlayer({
    required BuildContext context,
    required WidgetRef ref,
    required String teamId,
    required String title,
    required ValueChanged<Player> onSelected,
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
                                return ListTile(
                                  leading: CircleAvatar(
                                    child: Text('${player.jerseyNumber}'),
                                  ),
                                  title: Text(player.name),
                                  subtitle: player.position != null ? Text(player.position!) : null,
                                  onTap: () {
                                    onSelected(player);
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
}

class _ActionBtn extends StatelessWidget {
  const _ActionBtn(this.label, this.onTap);
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: SizedBox(
        width: double.infinity,
        height: AppTheme.scoreButtonSize,
        child: FilledButton(
          onPressed: () {
            HapticFeedback.mediumImpact();
            onTap();
          },
          child: Text(label),
        ),
      ),
    );
  }
}
