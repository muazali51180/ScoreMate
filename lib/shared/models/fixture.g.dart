// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fixture.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$FixtureImpl _$$FixtureImplFromJson(Map<String, dynamic> json) =>
    _$FixtureImpl(
      id: json['id'] as String,
      tournamentId: json['tournament_id'] as String,
      team1Id: json['team1_id'] as String,
      team2Id: json['team2_id'] as String,
      matchId: json['match_id'] as String?,
      round: (json['round'] as num).toInt(),
      status: $enumDecodeNullable(_$FixtureStatusEnumMap, json['status']) ??
          FixtureStatus.scheduled,
    );

Map<String, dynamic> _$$FixtureImplToJson(_$FixtureImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'tournament_id': instance.tournamentId,
      'team1_id': instance.team1Id,
      'team2_id': instance.team2Id,
      'match_id': instance.matchId,
      'round': instance.round,
      'status': _$FixtureStatusEnumMap[instance.status]!,
    };

const _$FixtureStatusEnumMap = {
  FixtureStatus.scheduled: 'scheduled',
  FixtureStatus.live: 'live',
  FixtureStatus.completed: 'completed',
};
