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
import '../providers/basketball_score_provider.dart';
import '../providers/quarter_timer_provider.dart';
import '../../../players/presentation/widgets/add_player_bottom_sheet.dart';
import '../../../players/providers/player_provider.dart';
import '../../../players/providers/teams_map_provider.dart';

/// Private future provider to fetch match by ID.
final _matchFutureProvider = FutureProvider.family<GameMatch?, String>((ref, id) {
  return ref.watch(matchRepositoryProvider).getById(id);
});

/// Live basketball scoring screen.
class BasketballScoreScreen extends ConsumerStatefulWidget {
  const BasketballScoreScreen({super.key, required this.matchId});

  final String matchId;

  @override
  ConsumerState<BasketballScoreScreen> createState() =>
      _BasketballScoreScreenState();
}

class _BasketballScoreScreenState extends ConsumerState<BasketballScoreScreen> {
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
    final timerParams =
        QuarterTimerParams(matchId: widget.matchId, format: _format!);
    final dataAsync = ref.watch(basketballScoreProvider(widget.matchId));
    final timer = ref.watch(quarterTimerProvider(timerParams));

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
          'Q${timer.currentQuarter}  ⏱ ${Formatters.formatDuration(timer.remainingSeconds)}',
          style: const TextStyle(fontSize: 16),
        ),
        actions: [
          IconButton(icon: const Icon(Icons.lock_outline), onPressed: () {}),
        ],
      ),
      body: dataAsync.when(
        data: (data) => Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _ScoreCol('Team A', data.team1Total),
                  const Text('—',
                      style: TextStyle(color: AppColors.white, fontSize: 24)),
                  _ScoreCol('Team B', data.team2Total),
                ],
              ),
            ),
            Text(
              'Fouls: ${data.team1Fouls} | Timeouts: ${data.team1Timeouts} left',
              style: const TextStyle(
                  color: AppColors.textSecondaryDark, fontSize: 14),
            ),
            Expanded(
              child: Row(
                children: [
                  Expanded(
                    child: _TeamPanel(
                      matchId: widget.matchId,
                      isTeam1: true,
                    ),
                  ),
                  Expanded(
                    child: _TeamPanel(
                      matchId: widget.matchId,
                      isTeam1: false,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('$e')),
      ),
    );
  }
}

class _ScoreCol extends StatelessWidget {
  const _ScoreCol(this.label, this.points);
  final String label;
  final int points;

  @override
  Widget build(BuildContext context) {
    final ext = Theme.of(context).extension<ScoreDisplayThemeExtension>();
    return Column(
      children: [
        Text(label,
            style: const TextStyle(
                color: AppColors.textSecondaryDark, fontSize: 14)),
        Text(
          '[$points]',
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

class _TeamPanel extends ConsumerWidget {
  const _TeamPanel({required this.matchId, required this.isTeam1});
  final String matchId;
  final bool isTeam1;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notifier = ref.read(basketballScoreProvider(matchId).notifier);
    final sound = ref.read(soundServiceProvider);

    final matchFuture = ref.watch(_matchFutureProvider(matchId));
    final match = matchFuture.valueOrNull;
    if (match == null) return const SizedBox.shrink();

    final teamId = isTeam1 ? match.team1Id : match.team2Id;

    return Padding(
      padding: const EdgeInsets.all(8),
      child: Column(
        children: [
          _Btn('+1 FT', () {
            _selectPlayer(
              context: context,
              ref: ref,
              teamId: teamId,
              title: '+1 Free Throw by',
              onSelected: (player) async {
                HapticFeedback.mediumImpact();
                await sound.playScore();
                await notifier.addScore(
                  isTeam1: isTeam1,
                  type: MatchEventType.freeThrow,
                  points: 1,
                  playerId: player.id,
                );
              },
            );
          }),
          _Btn('+2', () {
            _selectPlayer(
              context: context,
              ref: ref,
              teamId: teamId,
              title: '+2 Points by',
              onSelected: (player) async {
                HapticFeedback.mediumImpact();
                await sound.playScore();
                await notifier.addScore(
                  isTeam1: isTeam1,
                  type: MatchEventType.twoPointer,
                  points: 2,
                  playerId: player.id,
                );
              },
            );
          }),
          _Btn('+3', () {
            _selectPlayer(
              context: context,
              ref: ref,
              teamId: teamId,
              title: '+3 Points by',
              onSelected: (player) async {
                HapticFeedback.mediumImpact();
                await sound.playThreePointer();
                await notifier.addScore(
                  isTeam1: isTeam1,
                  type: MatchEventType.threePointer,
                  points: 3,
                  playerId: player.id,
                );
              },
            );
          }),
          _Btn('Foul', () {
            _selectPlayer(
              context: context,
              ref: ref,
              teamId: teamId,
              title: 'Foul by',
              onSelected: (player) {
                HapticFeedback.mediumImpact();
                sound.playFoul();
                notifier.addFoul(isTeam1: isTeam1, playerId: player.id);
              },
            );
          }),
          _Btn('TO', () => notifier.useTimeout(isTeam1: isTeam1)),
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

class _Btn extends StatelessWidget {
  const _Btn(this.label, this.onTap);
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: SizedBox(
        width: double.infinity,
        height: AppTheme.scoreButtonSize,
        child: FilledButton(onPressed: onTap, child: Text(label)),
      ),
    );
  }
}
