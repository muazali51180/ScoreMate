import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../shared/models/enums.dart';
import '../providers/match_setup_provider.dart';
import 'widgets/format_selector_widget.dart';
import 'widgets/team_selector_widget.dart';
import 'widgets/toss_animation_widget.dart';

/// Multi-step wizard before a match begins.
class MatchSetupScreen extends ConsumerStatefulWidget {
  const MatchSetupScreen({
    super.key,
    required this.sport,
    this.tournamentId,
    this.fixtureId,
  });

  final SportType sport;
  final String? tournamentId;
  final String? fixtureId;

  @override
  ConsumerState<MatchSetupScreen> createState() => _MatchSetupScreenState();
}

class _MatchSetupScreenState extends ConsumerState<MatchSetupScreen> {
  bool _flipping = false;

  MatchSetupParams get _params => MatchSetupParams(
        sport: widget.sport,
        tournamentId: widget.tournamentId,
        fixtureId: widget.fixtureId,
      );

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(matchSetupProvider(_params));
    final notifier = ref.read(matchSetupProvider(_params).notifier);

    // Listen to state changes to show snackbars for errors
    ref.listen<MatchSetupState>(
      matchSetupProvider(_params),
      (previous, next) {
        if (next.errorMessage != null && next.errorMessage != previous?.errorMessage) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(next.errorMessage!),
              backgroundColor: Theme.of(context).colorScheme.error,
              behavior: SnackBarBehavior.floating,
            ),
          );
        }
      },
    );

    return Scaffold(
      appBar: AppBar(
        title: Text('Setup — ${widget.sport.label}'),
      ),
      body: Column(
        children: [
          _StepIndicator(current: state.step),
          _StepTitle(current: state.step),
          Expanded(child: _buildStep(context, state, notifier)),
          _NavigationBar(state: state, notifier: notifier, params: _params),
        ],
      ),
    );
  }

  Widget _buildStep(
    BuildContext context,
    MatchSetupState state,
    MatchSetupNotifier notifier,
  ) {
    switch (state.step) {
      case MatchSetupStep.teamA:
        return Padding(
          padding: const EdgeInsets.all(16),
          child: TeamSelectorWidget(
            sport: widget.sport,
            selectedTeamId: state.team1Id,
            onTeamSelected: (id) => notifier.setTeamA(id),
          ),
        );
      case MatchSetupStep.teamB:
        return Padding(
          padding: const EdgeInsets.all(16),
          child: TeamSelectorWidget(
            sport: widget.sport,
            selectedTeamId: state.team2Id,
            excludedTeamId: state.team1Id,
            onTeamSelected: (id) => notifier.setTeamB(id),
          ),
        );
      case MatchSetupStep.format:
        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: FormatSelectorWidget(
            sport: widget.sport,
            selected: state.format,
            customOvers: state.customOvers,
            onSelected: (f) => notifier.setFormat(f, customOvers: state.customOvers),
            onCustomOversChanged: (o) {
              if (state.format != null) {
                notifier.setFormat(state.format!, customOvers: o);
              }
            },
          ),
        );
      case MatchSetupStep.toss:
        return _TossStep(
          state: state,
          notifier: notifier,
          flipping: _flipping,
          onFlipStart: () => setState(() => _flipping = true),
          onFlipEnd: () => setState(() => _flipping = false),
        );
      case MatchSetupStep.confirm:
        return _ConfirmStep(state: state);
    }
  }
}

class _StepTitle extends StatelessWidget {
  const _StepTitle({required this.current});
  final MatchSetupStep current;

  @override
  Widget build(BuildContext context) {
    String title = '';
    String subtitle = '';

    switch (current) {
      case MatchSetupStep.teamA:
        title = 'Select Team A';
        subtitle = 'Choose the first team or home team.';
        break;
      case MatchSetupStep.teamB:
        title = 'Select Team B';
        subtitle = 'Choose the opponent.';
        break;
      case MatchSetupStep.format:
        title = 'Match Settings';
        subtitle = 'Configure the rules and format.';
        break;
      case MatchSetupStep.toss:
        title = 'Coin Toss';
        subtitle = 'Who decides first?';
        break;
      case MatchSetupStep.confirm:
        title = 'Confirm Details';
        subtitle = 'Review before starting.';
        break;
    }

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
      child: Column(
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: TextStyle(color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6)),
          ),
        ],
      ),
    );
  }
}

class _StepIndicator extends StatelessWidget {
  const _StepIndicator({required this.current});
  final MatchSetupStep current;

  @override
  Widget build(BuildContext context) {
    final steps = MatchSetupStep.values;
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: List.generate(steps.length, (i) {
          final active = i <= steps.indexOf(current);
          return Expanded(
            child: Container(
              height: 4,
              margin: const EdgeInsets.symmetric(horizontal: 2),
              decoration: BoxDecoration(
                color: active
                    ? Theme.of(context).colorScheme.primary
                    : Theme.of(context).colorScheme.outline.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          );
        }),
      ),
    );
  }
}

class _TossStep extends StatelessWidget {
  const _TossStep({
    required this.state,
    required this.notifier,
    required this.flipping,
    required this.onFlipStart,
    required this.onFlipEnd,
  });

  final MatchSetupState state;
  final MatchSetupNotifier notifier;
  final bool flipping;
  final VoidCallback onFlipStart;
  final VoidCallback onFlipEnd;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          const SizedBox(height: 24),
          Center(
            child: TossAnimationWidget(
              isFlipping: flipping,
              resultHeads: state.coinResultHeads,
              onFlipComplete: onFlipEnd,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              FilledButton(
                onPressed: () => notifier.setCoinCall(true),
                style: FilledButton.styleFrom(
                  backgroundColor: state.coinCallHeads == true 
                      ? Theme.of(context).colorScheme.primary
                      : Theme.of(context).colorScheme.surfaceContainerHighest,
                  foregroundColor: state.coinCallHeads == true 
                      ? Theme.of(context).colorScheme.onPrimary
                      : Theme.of(context).colorScheme.onSurface,
                ),
                child: const Text('Heads'),
              ),
              const SizedBox(width: 12),
              FilledButton(
                onPressed: () => notifier.setCoinCall(false),
                style: FilledButton.styleFrom(
                  backgroundColor: state.coinCallHeads == false 
                      ? Theme.of(context).colorScheme.primary
                      : Theme.of(context).colorScheme.surfaceContainerHighest,
                  foregroundColor: state.coinCallHeads == false 
                      ? Theme.of(context).colorScheme.onPrimary
                      : Theme.of(context).colorScheme.onSurface,
                ),
                child: const Text('Tails'),
              ),
            ],
          ),
          const SizedBox(height: 12),
          FilledButton(
            onPressed: state.coinCallHeads == null
                ? null
                : () {
                    onFlipStart();
                    notifier.flipCoin();
                    if (state.sport == SportType.basketball) {
                      notifier.applyBasketballPossession();
                    }
                  },
            child: const Text('Flip Coin'),
          ),
          if (state.tossWinnerId != null) ...[
            const SizedBox(height: 24),
            Text('Toss won! Choose:', style: Theme.of(context).textTheme.titleMedium),
            if (state.sport == SportType.cricket) ...[
              ListTile(
                title: const Text('Bat'),
                onTap: () => notifier.setTossDecision(TossDecision.bat),
                trailing: state.tossDecision == TossDecision.bat
                    ? Icon(Icons.check, color: Theme.of(context).colorScheme.primary)
                    : null,
              ),
              ListTile(
                title: const Text('Bowl'),
                onTap: () => notifier.setTossDecision(TossDecision.bowl),
                trailing: state.tossDecision == TossDecision.bowl
                    ? Icon(Icons.check, color: Theme.of(context).colorScheme.primary)
                    : null,
              ),
            ] else if (state.sport == SportType.football) ...[
              ListTile(
                title: const Text('Kick Off'),
                onTap: () => notifier.setTossDecision(TossDecision.kickOff),
                trailing: state.tossDecision == TossDecision.kickOff
                    ? Icon(Icons.check, color: Theme.of(context).colorScheme.primary)
                    : null,
              ),
              ListTile(
                title: const Text('Defend'),
                onTap: () => notifier.setTossDecision(TossDecision.defend),
                trailing: state.tossDecision == TossDecision.defend
                    ? Icon(Icons.check, color: Theme.of(context).colorScheme.primary)
                    : null,
              ),
            ] else
              const Text('Basketball: winner gets first possession'),
          ],
        ],
      ),
    );
  }
}

class _ConfirmStep extends StatelessWidget {
  const _ConfirmStep({required this.state});
  final MatchSetupState state;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _ConfirmRow('Sport', state.sport.label),
              const Divider(),
              _ConfirmRow('Format', state.format?.label ?? "—"),
              const Divider(),
              _ConfirmRow('Team A', state.team1Id ?? "—"),
              const Divider(),
              _ConfirmRow('Team B', state.team2Id ?? "—"),
              const Divider(),
              _ConfirmRow('Toss Winner', state.tossWinnerId == state.team1Id ? 'Team A' : (state.tossWinnerId == state.team2Id ? 'Team B' : '—')),
              const Divider(),
              _ConfirmRow('Decision', state.tossDecision?.name.toUpperCase() ?? "—"),
            ],
          ),
        ),
      ),
    );
  }
}

class _ConfirmRow extends StatelessWidget {
  const _ConfirmRow(this.label, this.value);
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
          Text(value),
        ],
      ),
    );
  }
}

class _NavigationBar extends ConsumerWidget {
  const _NavigationBar({
    required this.state,
    required this.notifier,
    required this.params,
  });

  final MatchSetupState state;
  final MatchSetupNotifier notifier;
  final MatchSetupParams params;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isLast = state.step == MatchSetupStep.confirm;
    final isFirst = state.step == MatchSetupStep.teamA;

    return Padding(
      padding: const EdgeInsets.all(24),
      child: Row(
        children: [
          if (!isFirst)
            OutlinedButton(
              onPressed: notifier.previousStep,
              child: const Text('Back'),
            ),
          const Spacer(),
          FilledButton(
            onPressed: state.isSubmitting
                ? null
                : () async {
                    if (isLast) {
                      final id = await notifier.startMatch();
                      if (id != null && context.mounted) {
                        context.go('/match/live?matchId=$id');
                      }
                    } else {
                      notifier.nextStep();
                    }
                  },
            child: state.isSubmitting
                ? const SizedBox(
                    width: 24,
                    height: 24,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Text(isLast ? 'Start Match' : 'Next'),
          ),
        ],
      ),
    );
  }
}
