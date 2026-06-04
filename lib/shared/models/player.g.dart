// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'player.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PlayerImpl _$$PlayerImplFromJson(Map<String, dynamic> json) => _$PlayerImpl(
      id: json['id'] as String,
      teamId: json['team_id'] as String,
      name: json['name'] as String,
      jerseyNumber: (json['jersey_number'] as num).toInt(),
      position: json['position'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$$PlayerImplToJson(_$PlayerImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'team_id': instance.teamId,
      'name': instance.name,
      'jersey_number': instance.jerseyNumber,
      'position': instance.position,
      'created_at': instance.createdAt.toIso8601String(),
    };
