import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:scoremate/features/match/football/providers/football_score_provider.dart';
import 'package:scoremate/features/match/providers/match_setup_provider.dart';
import 'package:scoremate/shared/models/enums.dart';

/// Football match clock state.
class MatchTimerState {
  const MatchTimerState({
    required this.elapsedSeconds,
    required this.isRunning,
    required this.currentHalf,
    required this.halfDurationSeconds,
    this.stoppageAddedSeconds = 0,
  });

  final int elapsedSeconds;
  final bool isRunning;
  final int currentHalf;
  final int halfDurationSeconds;
  final int stoppageAddedSeconds;

  int get displaySeconds => elapsedSeconds;

  String get formattedTime {
    final m = (displaySeconds ~/ 60).toString().padLeft(2, '0');
    final s = (displaySeconds % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  bool get isHalftimeReached =>
      currentHalf == 1 && elapsedSeconds >= halfDurationSeconds;

  MatchTimerState copyWith({
    int? elapsedSeconds,
    bool? isRunning,
    int? currentHalf,
    int? halfDurationSeconds,
    int? stoppageAddedSeconds,
  }) {
    return MatchTimerState(
      elapsedSeconds: elapsedSeconds ?? this.elapsedSeconds,
      isRunning: isRunning ?? this.isRunning,
      currentHalf: currentHalf ?? this.currentHalf,
      halfDurationSeconds: halfDurationSeconds ?? this.halfDurationSeconds,
      stoppageAddedSeconds:
          stoppageAddedSeconds ?? this.stoppageAddedSeconds,
    );
  }
}

/// Params for [matchTimerProvider].
class MatchTimerParams {
  const MatchTimerParams({
    required this.matchId,
    required this.format,
  });

  final String matchId;
  final MatchFormat format;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MatchTimerParams &&
          matchId == other.matchId &&
          format == other.format;

  @override
  int get hashCode => Object.hash(matchId, format);
}

/// Ticker-driven match timer that syncs elapsed time to football score data.
class MatchTimerNotifier extends StateNotifier<MatchTimerState> {
  MatchTimerNotifier(this._ref, this._params)
      : super(
          MatchTimerState(
            elapsedSeconds: 0,
            isRunning: false,
            currentHalf: 1,
            halfDurationSeconds: footballHalfDurationSeconds(_params.format),
          ),
        ) {
    _restoreFromDb();
  }

  final Ref _ref;
  final MatchTimerParams _params;
  Ticker? _ticker;
  Duration _tickOrigin = Duration.zero;

  Future<void> _restoreFromDb() async {
    final data =
        await _ref.read(footballScoreProvider(_params.matchId).future);
    state = state.copyWith(
      elapsedSeconds: data.elapsedSeconds,
      currentHalf: data.currentHalf,
      isRunning: !data.isPaused && data.elapsedSeconds > 0,
    );
    if (state.isRunning) {
      _startTicker();
    }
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
        .read(footballScoreProvider(_params.matchId).notifier)
        .syncElapsedSeconds(totalSeconds);

    if (state.isHalftimeReached) {
      pause();
      _ref
          .read(footballScoreProvider(_params.matchId).notifier)
          .setPaused(true);
    }
  }

  void start() {
    if (state.isRunning) return;
    state = state.copyWith(isRunning: true);
    _startTicker();
    _ref.read(footballScoreProvider(_params.matchId).notifier).setPaused(false);
  }

  void pause() {
    _ticker?.stop();
    state = state.copyWith(isRunning: false);
    _ref.read(footballScoreProvider(_params.matchId).notifier).setPaused(true);
  }

  void resume() => start();

  void addStoppageMinutes(int minutes) {
    final seconds = minutes * 60;
    state = state.copyWith(
      stoppageAddedSeconds: state.stoppageAddedSeconds + seconds,
      elapsedSeconds: state.elapsedSeconds,
    );
    _ref.read(footballScoreProvider(_params.matchId).notifier).addStoppageTime(
          state.currentHalf,
          minutes,
        );
  }

  void startSecondHalf() {
    _ticker?.dispose();
    state = MatchTimerState(
      elapsedSeconds: state.halfDurationSeconds,
      isRunning: false,
      currentHalf: 2,
      halfDurationSeconds: state.halfDurationSeconds,
    );
    _ref.read(footballScoreProvider(_params.matchId).notifier).setHalf(2);
  }

  @override
  void dispose() {
    _ticker?.dispose();
    super.dispose();
  }
}

/// Football match timer keyed by match id and format.
final matchTimerProvider = StateNotifierProvider.autoDispose
    .family<MatchTimerNotifier, MatchTimerState, MatchTimerParams>(
  (ref, params) {
    final notifier = MatchTimerNotifier(ref, params);
    ref.onDispose(notifier.dispose);
    return notifier;
  },
);
