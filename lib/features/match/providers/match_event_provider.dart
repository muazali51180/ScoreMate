import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import 'package:scoremate/features/match/data/match_repository.dart';
import 'package:scoremate/shared/models/enums.dart';
import 'package:scoremate/shared/models/match_event.dart';

/// Event log state for a single match.
class MatchEventsState {
  const MatchEventsState({
    this.events = const [],
    this.isLoading = false,
    this.errorMessage,
  });

  final List<MatchEvent> events;
  final bool isLoading;
  final String? errorMessage;

  List<MatchEvent> get activeEvents =>
      events.where((e) => !e.isUndone).toList();

  MatchEvent? get lastActiveEvent {
    for (var i = events.length - 1; i >= 0; i--) {
      if (!events[i].isUndone) return events[i];
    }
    return null;
  }

  MatchEventsState copyWith({
    List<MatchEvent>? events,
    bool? isLoading,
    String? errorMessage,
    bool clearError = false,
  }) {
    return MatchEventsState(
      events: events ?? this.events,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }
}

/// Manages match event logging and undo for a single match.
class MatchEventNotifier extends StateNotifier<MatchEventsState> {
  MatchEventNotifier(this._ref, this._matchId) : super(const MatchEventsState()) {
    _load();
  }

  final Ref _ref;
  final String _matchId;
  static const _uuid = Uuid();

  MatchRepository get _repo => _ref.read(matchRepositoryProvider);

  Future<void> _load() async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final events = await _repo.getEvents(_matchId);
      state = MatchEventsState(events: events);
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: 'Failed to load events: $e',
      );
    }
  }

  /// Reloads events from the database.
  Future<void> refresh() => _load();

  /// Appends a new event to the audit trail.
  Future<MatchEvent?> logEvent({
    required MatchEventType eventType,
    int value = 0,
    String? playerId,
    String? teamId,
    String? metadata,
  }) async {
    final event = MatchEvent(
      id: _uuid.v4(),
      matchId: _matchId,
      playerId: playerId,
      teamId: teamId,
      eventType: eventType,
      value: value,
      timestamp: DateTime.now(),
      metadata: metadata,
    );
    try {
      await _repo.logEvent(event);
      state = state.copyWith(
        events: [...state.events, event],
        clearError: true,
      );
      return event;
    } catch (e) {
      state = state.copyWith(errorMessage: 'Failed to log event: $e');
      return null;
    }
  }

  /// Marks the most recent active event as undone.
  Future<MatchEvent?> undoLast() async {
    final last = await _repo.getLastActiveEvent(_matchId);
    if (last == null) {
      state = state.copyWith(errorMessage: 'Nothing to undo.');
      return null;
    }
    try {
      await _repo.markEventUndone(last.id);
      await _repo.logEvent(
        MatchEvent(
          id: _uuid.v4(),
          matchId: _matchId,
          eventType: MatchEventType.undo,
          value: 0,
          timestamp: DateTime.now(),
          metadata: last.id,
        ),
      );
      final updated = state.events
          .map(
            (e) => e.id == last.id ? e.copyWith(isUndone: true) : e,
          )
          .toList();
      state = state.copyWith(events: updated, clearError: true);
      return last;
    } catch (e) {
      state = state.copyWith(errorMessage: 'Undo failed: $e');
      return null;
    }
  }
}

/// Event log + undo provider keyed by match id.
final matchEventsProvider = StateNotifierProvider.autoDispose
    .family<MatchEventNotifier, MatchEventsState, String>(
  (ref, matchId) => MatchEventNotifier(ref, matchId),
);
