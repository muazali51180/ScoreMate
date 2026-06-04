import 'package:freezed_annotation/freezed_annotation.dart';

import 'enums.dart';

part 'match_event.freezed.dart';
part 'match_event.g.dart';

/// Single auditable event in a match (undo trail).
@freezed
class MatchEvent with _$MatchEvent {
  const factory MatchEvent({
    required String id,
    required String matchId,
    String? playerId,
    String? teamId,
    required MatchEventType eventType,
    @Default(0) int value,
    required DateTime timestamp,
    @Default(false) bool isUndone,
    String? metadata,
  }) = _MatchEvent;

  factory MatchEvent.fromJson(Map<String, dynamic> json) =>
      _$MatchEventFromJson(json);
}
