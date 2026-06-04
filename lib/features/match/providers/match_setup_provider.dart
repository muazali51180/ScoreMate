import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import 'package:scoremate/features/match/data/match_repository.dart';
import 'package:scoremate/shared/models/enums.dart';
import 'package:scoremate/shared/models/match.dart';

/// Steps in the pre-match setup wizard.
enum MatchSetupStep {
  teamA,
  teamB,
  format,
  toss,
  confirm,
}

/// Immutable state for the multi-step match setup flow.
class MatchSetupState {
  const MatchSetupState({
    required this.sport,
    this.step = MatchSetupStep.teamA,
    this.format,
    this.customOvers,
    this.team1Id,
    this.team2Id,
    this.tossWinnerId,
    this.tossDecision,
    this.coinCallHeads,
    this.coinResultHeads,
    this.tournamentId,
    this.fixtureId,
    this.notes,
    this.isSubmitting = false,
    this.errorMessage,
  });

  final SportType sport;
  final MatchSetupStep step;
  final MatchFormat? format;
  final int? customOvers;
  final String? team1Id;
  final String? team2Id;
  final String? tossWinnerId;
  final TossDecision? tossDecision;
  final bool? coinCallHeads;
  final bool? coinResultHeads;
  final String? tournamentId;
  final String? fixtureId;
  final String? notes;
  final bool isSubmitting;
  final String? errorMessage;

  bool get canGoNext {
    switch (step) {
      case MatchSetupStep.teamA:
        return team1Id != null;
      case MatchSetupStep.teamB:
        return team2Id != null && team1Id != team2Id;
      case MatchSetupStep.format:
        return format != null &&
            (format != MatchFormat.custom || (customOvers ?? 0) > 0);
      case MatchSetupStep.toss:
        return tossWinnerId != null && tossDecision != null;
      case MatchSetupStep.confirm:
        return true;
    }
  }

  MatchSetupState copyWith({
    MatchSetupStep? step,
    MatchFormat? format,
    int? customOvers,
    String? team1Id,
    String? team2Id,
    String? tossWinnerId,
    TossDecision? tossDecision,
    bool? coinCallHeads,
    bool? coinResultHeads,
    String? tournamentId,
    String? fixtureId,
    String? notes,
    bool? isSubmitting,
    String? errorMessage,
    bool clearError = false,
  }) {
    return MatchSetupState(
      sport: sport,
      step: step ?? this.step,
      format: format ?? this.format,
      customOvers: customOvers ?? this.customOvers,
      team1Id: team1Id ?? this.team1Id,
      team2Id: team2Id ?? this.team2Id,
      tossWinnerId: tossWinnerId ?? this.tossWinnerId,
      tossDecision: tossDecision ?? this.tossDecision,
      coinCallHeads: coinCallHeads ?? this.coinCallHeads,
      coinResultHeads: coinResultHeads ?? this.coinResultHeads,
      tournamentId: tournamentId ?? this.tournamentId,
      fixtureId: fixtureId ?? this.fixtureId,
      notes: notes ?? this.notes,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }
}

/// Controls the match setup wizard and persists the final match.
class MatchSetupNotifier extends StateNotifier<MatchSetupState> {
  MatchSetupNotifier(this._ref, SportType sport, {String? tournamentId, String? fixtureId})
      : super(MatchSetupState(
          sport: sport,
          tournamentId: tournamentId,
          fixtureId: fixtureId,
        ));

  final Ref _ref;
  static const _uuid = Uuid();

  void setTeamA(String teamId) {
    state = state.copyWith(team1Id: teamId, clearError: true);
    if (state.team2Id == teamId) {
      state = state.copyWith(team2Id: null); // Prevent duplicate team selection
    }
  }

  void setTeamB(String teamId) {
    state = state.copyWith(team2Id: teamId, clearError: true);
    if (state.team1Id == teamId) {
      state = state.copyWith(team1Id: null); // Prevent duplicate team selection
    }
  }

  void setFormat(MatchFormat format, {int? customOvers}) {
    state = state.copyWith(
      format: format,
      customOvers: customOvers,
      clearError: true,
    );
  }

  void setCoinCall(bool heads) {
    state = state.copyWith(coinCallHeads: heads, clearError: true);
  }

  /// Flips the coin and records whether heads won.
  void flipCoin() {
    final heads = DateTime.now().millisecond.isEven;
    state = state.copyWith(coinResultHeads: heads, clearError: true);
    final callerWon = state.coinCallHeads == heads;
    if (callerWon && state.team1Id != null) {
      state = state.copyWith(tossWinnerId: state.team1Id);
    } else if (!callerWon && state.team2Id != null) {
      state = state.copyWith(tossWinnerId: state.team2Id);
    }
  }

  void setTossDecision(TossDecision decision) {
    state = state.copyWith(tossDecision: decision, clearError: true);
  }

  /// For basketball, auto-assign first possession to toss winner.
  void applyBasketballPossession() {
    if (state.sport != SportType.basketball) return;
    if (state.tossWinnerId == null) return;
    state = state.copyWith(
      tossDecision: TossDecision.kickOff,
      clearError: true,
    );
  }

  void setNotes(String? notes) {
    state = state.copyWith(notes: notes, clearError: true);
  }

  void goToStep(MatchSetupStep step) {
    state = state.copyWith(step: step, clearError: true);
  }

  String? getValidationError() {
    switch (state.step) {
      case MatchSetupStep.teamA:
        if (state.team1Id == null) return 'Please select Team A.';
        return null;
      case MatchSetupStep.teamB:
        if (state.team2Id == null) return 'Please select Team B.';
        if (state.team1Id == state.team2Id) return 'Team A and Team B cannot be the same.';
        return null;
      case MatchSetupStep.format:
        if (state.format == null) return 'Please select a match format.';
        if (state.format == MatchFormat.custom && (state.customOvers ?? 0) <= 0) {
          return 'Please specify valid custom overs.';
        }
        return null;
      case MatchSetupStep.toss:
        if (state.tossWinnerId == null || state.tossDecision == null) {
          return 'Please complete the toss.';
        }
        return null;
      case MatchSetupStep.confirm:
        return null;
    }
  }

  bool nextStep() {
    final error = getValidationError();
    if (error != null) {
      state = state.copyWith(errorMessage: error);
      return false;
    }
    
    final steps = MatchSetupStep.values;
    final index = steps.indexOf(state.step);
    if (index >= steps.length - 1) return false;
    state = state.copyWith(step: steps[index + 1], clearError: true);
    return true;
  }

  bool previousStep() {
    final steps = MatchSetupStep.values;
    final index = steps.indexOf(state.step);
    if (index <= 0) return false;
    state = state.copyWith(step: steps[index - 1], clearError: true);
    return true;
  }

  /// Creates the match in SQLite and returns its id.
  Future<String?> startMatch() async {
    final error = getValidationError();
    if (error != null) {
      state = state.copyWith(errorMessage: error);
      return null;
    }

    state = state.copyWith(isSubmitting: true, clearError: true);
    try {
      final repo = _ref.read(matchRepositoryProvider);
      final match = GameMatch(
        id: _uuid.v4(),
        sport: state.sport,
        format: state.format!,
        team1Id: state.team1Id!,
        team2Id: state.team2Id!,
        status: state.sport == SportType.cricket
            ? MatchStatus.toss
            : MatchStatus.live,
        tossWinnerId: state.tossWinnerId,
        tossDec: state.tossDecision,
        startedAt: DateTime.now(),
        notes: state.notes,
        customOvers: state.customOvers,
      );
      await repo.create(match);
      state = state.copyWith(isSubmitting: false);
      return match.id;
    } catch (e) {
      state = state.copyWith(
        isSubmitting: false,
        errorMessage: 'Failed to start match: $e',
      );
      return null;
    }
  }
}

/// Family provider keyed by sport for the setup wizard.
final matchSetupProvider = StateNotifierProvider.autoDispose
    .family<MatchSetupNotifier, MatchSetupState, MatchSetupParams>(
  (ref, params) => MatchSetupNotifier(
    ref,
    params.sport,
    tournamentId: params.tournamentId,
    fixtureId: params.fixtureId,
  ),
);

/// Parameters for [matchSetupProvider].
class MatchSetupParams {
  const MatchSetupParams({
    required this.sport,
    this.tournamentId,
    this.fixtureId,
  });

  final SportType sport;
  final String? tournamentId;
  final String? fixtureId;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MatchSetupParams &&
          sport == other.sport &&
          tournamentId == other.tournamentId &&
          fixtureId == other.fixtureId;

  @override
  int get hashCode => Object.hash(sport, tournamentId, fixtureId);
}

/// Default overs for cricket formats.
int oversForCricketFormat(MatchFormat format, int? customOvers) {
  switch (format) {
    case MatchFormat.t20:
      return 20;
    case MatchFormat.odi:
      return 50;
    case MatchFormat.test:
      return 90;
    case MatchFormat.custom:
      return customOvers ?? 20;
    default:
      return customOvers ?? 20;
  }
}

/// Half duration in seconds for football formats.
int footballHalfDurationSeconds(MatchFormat format) {
  switch (format) {
    case MatchFormat.fiveASide:
      return 15 * 60;
    case MatchFormat.sevenASide:
      return 20 * 60;
    case MatchFormat.elevenASide:
      return 45 * 60;
    default:
      return 45 * 60;
  }
}

/// Quarter duration in seconds for basketball formats.
int basketballQuarterDurationSeconds(MatchFormat format) {
  switch (format) {
    case MatchFormat.nba:
      return 12 * 60;
    case MatchFormat.fiba:
      return 10 * 60;
    case MatchFormat.customBasketball:
      return 10 * 60;
    default:
      return 12 * 60;
  }
}
