import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:scoremate/features/match/basketball/providers/basketball_score_provider.dart';
import 'package:scoremate/features/match/providers/match_setup_provider.dart';
import 'package:scoremate/shared/models/enums.dart';

/// Quarter countdown / elapsed clock state.
class QuarterTimerState {
  const QuarterTimerState({
    required this.elapsedSeconds,
    required this.quarterDurationSeconds,
    required this.currentQuarter,
    required this.isRunning,
    this.countDown = true,
  });

  final int elapsedSeconds;
  final int quarterDurationSeconds;
  final int currentQuarter;
  final bool isRunning;
  final bool countDown;

  int get remainingSeconds =>
      (quarterDurationSeconds - elapsedSeconds).clamp(0, quarterDurationSeconds);

  int get displaySeconds => countDown ? remainingSeconds : elapsedSeconds;

  bool get isQuarterEnded => elapsedSeconds >= quarterDurationSeconds;

  String get formattedTime {
    final m = (displaySeconds ~/ 60).toString().padLeft(2, '0');
    final s = (displaySeconds % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  QuarterTimerState copyWith({
    int? elapsedSeconds,
    int? quarterDurationSeconds,
    int? currentQuarter,
    bool? isRunning,
    bool? countDown,
  }) {
    return QuarterTimerState(
      elapsedSeconds: elapsedSeconds ?? this.elapsedSeconds,
      quarterDurationSeconds:
          quarterDurationSeconds ?? this.quarterDurationSeconds,
      currentQuarter: currentQuarter ?? this.currentQuarter,
      isRunning: isRunning ?? this.isRunning,
      countDown: countDown ?? this.countDown,
    );
  }
}

/// Params for [quarterTimerProvider].
class QuarterTimerParams {
  const QuarterTimerParams({
    required this.matchId,
    required this.format,
  });

  final String matchId;
  final MatchFormat format;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is QuarterTimerParams &&
          matchId == other.matchId &&
          format == other.format;

  @override
  int get hashCode => Object.hash(matchId, format);
}

/// Ticker-based per-quarter timer for basketball.
class QuarterTimerNotifier extends StateNotifier<QuarterTimerState> {
  QuarterTimerNotifier(this._ref, this._params)
      : super(
          QuarterTimerState(
            elapsedSeconds: 0,
            quarterDurationSeconds:
                basketballQuarterDurationSeconds(_params.format),
            currentQuarter: 1,
            isRunning: false,
          ),
        ) {
    _restoreFromDb();
  }

  final Ref _ref;
  final QuarterTimerParams _params;
  Ticker? _ticker;
  Duration _tickOrigin = Duration.zero;

  Future<void> _restoreFromDb() async {
    final data =
        await _ref.read(basketballScoreProvider(_params.matchId).future);
    state = state.copyWith(
      elapsedSeconds: data.quarterElapsedSeconds,
      currentQuarter: data.currentQuarter,
      isRunning: !data.isPaused,
    );
    if (state.isRunning) _startTicker();
  }

  void _startTicker() {
    _ticker?.dispose();
    _tickOrigin = Duration(seconds: state.elapsedSeconds);
    _ticker = Ticker(_onTick)..start();
  }

  void _onTick(Duration elapsed) {
    if (!state.isRunning) return;
    final totalSeconds = (_tickOrigin + elapsed).inSeconds;
    if (totalSeconds == state.elapsedSeconds) return;
    state = state.copyWith(elapsedSeconds: totalSeconds);
    _ref
        .read(basketballScoreProvider(_params.matchId).notifier)
        .syncQuarterElapsed(totalSeconds);

    if (state.isQuarterEnded) {
      pause();
      _ref
          .read(basketballScoreProvider(_params.matchId).notifier)
          .setPaused(true);
    }
  }

  void start() {
    if (state.isRunning) return;
    state = state.copyWith(isRunning: true);
    _startTicker();
    _ref
        .read(basketballScoreProvider(_params.matchId).notifier)
        .setPaused(false);
  }

  void pause() {
    _ticker?.stop();
    state = state.copyWith(isRunning: false);
    _ref
        .read(basketballScoreProvider(_params.matchId).notifier)
        .setPaused(true);
  }

  void resume() => start();

  Future<void> advanceQuarter() async {
    _ticker?.dispose();
    await _ref
        .read(basketballScoreProvider(_params.matchId).notifier)
        .startNextQuarter();
    final data =
        await _ref.read(basketballScoreProvider(_params.matchId).future);
    state = QuarterTimerState(
      elapsedSeconds: 0,
      quarterDurationSeconds: state.quarterDurationSeconds,
      currentQuarter: data.currentQuarter,
      isRunning: false,
      countDown: state.countDown,
    );
  }

  @override
  void dispose() {
    _ticker?.dispose();
    super.dispose();
  }
}

/// Basketball quarter timer keyed by match id and format.
final quarterTimerProvider = StateNotifierProvider.autoDispose
    .family<QuarterTimerNotifier, QuarterTimerState, QuarterTimerParams>(
  (ref, params) {
    final notifier = QuarterTimerNotifier(ref, params);
    ref.onDispose(notifier.dispose);
    return notifier;
  },
);
