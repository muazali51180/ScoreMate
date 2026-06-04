// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'match_event.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MatchEventImpl _$$MatchEventImplFromJson(Map<String, dynamic> json) =>
    _$MatchEventImpl(
      id: json['id'] as String,
      matchId: json['match_id'] as String,
      playerId: json['player_id'] as String?,
      teamId: json['team_id'] as String?,
      eventType: $enumDecode(_$MatchEventTypeEnumMap, json['event_type']),
      value: (json['value'] as num?)?.toInt() ?? 0,
      timestamp: DateTime.parse(json['timestamp'] as String),
      isUndone: json['is_undone'] as bool? ?? false,
      metadata: json['metadata'] as String?,
    );

Map<String, dynamic> _$$MatchEventImplToJson(_$MatchEventImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'match_id': instance.matchId,
      'player_id': instance.playerId,
      'team_id': instance.teamId,
      'event_type': _$MatchEventTypeEnumMap[instance.eventType]!,
      'value': instance.value,
      'timestamp': instance.timestamp.toIso8601String(),
      'is_undone': instance.isUndone,
      'metadata': instance.metadata,
    };

const _$MatchEventTypeEnumMap = {
  MatchEventType.run0: 'run0',
  MatchEventType.run1: 'run1',
  MatchEventType.run2: 'run2',
  MatchEventType.run3: 'run3',
  MatchEventType.run4: 'run4',
  MatchEventType.run6: 'run6',
  MatchEventType.wide: 'wide',
  MatchEventType.noBall: 'noBall',
  MatchEventType.bye: 'bye',
  MatchEventType.legBye: 'legBye',
  MatchEventType.wicket: 'wicket',
  MatchEventType.goal: 'goal',
  MatchEventType.yellowCard: 'yellowCard',
  MatchEventType.redCard: 'redCard',
  MatchEventType.twoPointer: 'twoPointer',
  MatchEventType.threePointer: 'threePointer',
  MatchEventType.freeThrow: 'freeThrow',
  MatchEventType.foul: 'foul',
  MatchEventType.substitution: 'substitution',
  MatchEventType.timeout: 'timeout',
  MatchEventType.undo: 'undo',
  MatchEventType.penalty: 'penalty',
};
