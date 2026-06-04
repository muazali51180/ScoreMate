// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'match.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GameMatchImpl _$$GameMatchImplFromJson(Map<String, dynamic> json) =>
    _$GameMatchImpl(
      id: json['id'] as String,
      sport: $enumDecode(_$SportTypeEnumMap, json['sport']),
      format: $enumDecode(_$MatchFormatEnumMap, json['format']),
      team1Id: json['team1_id'] as String,
      team2Id: json['team2_id'] as String,
      status: $enumDecodeNullable(_$MatchStatusEnumMap, json['status']) ??
          MatchStatus.setup,
      winnerId: json['winner_id'] as String?,
      tossWinnerId: json['toss_winner_id'] as String?,
      tossDec: $enumDecodeNullable(_$TossDecisionEnumMap, json['toss_dec']),
      startedAt: json['started_at'] == null
          ? null
          : DateTime.parse(json['started_at'] as String),
      completedAt: json['completed_at'] == null
          ? null
          : DateTime.parse(json['completed_at'] as String),
      notes: json['notes'] as String?,
      customOvers: (json['custom_overs'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$GameMatchImplToJson(_$GameMatchImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'sport': _$SportTypeEnumMap[instance.sport]!,
      'format': _$MatchFormatEnumMap[instance.format]!,
      'team1_id': instance.team1Id,
      'team2_id': instance.team2Id,
      'status': _$MatchStatusEnumMap[instance.status]!,
      'winner_id': instance.winnerId,
      'toss_winner_id': instance.tossWinnerId,
      'toss_dec': _$TossDecisionEnumMap[instance.tossDec],
      'started_at': instance.startedAt?.toIso8601String(),
      'completed_at': instance.completedAt?.toIso8601String(),
      'notes': instance.notes,
      'custom_overs': instance.customOvers,
    };

const _$SportTypeEnumMap = {
  SportType.cricket: 'cricket',
  SportType.football: 'football',
  SportType.basketball: 'basketball',
};

const _$MatchFormatEnumMap = {
  MatchFormat.t20: 't20',
  MatchFormat.odi: 'odi',
  MatchFormat.test: 'test',
  MatchFormat.custom: 'custom',
  MatchFormat.fiveASide: 'fiveASide',
  MatchFormat.sevenASide: 'sevenASide',
  MatchFormat.elevenASide: 'elevenASide',
  MatchFormat.nba: 'nba',
  MatchFormat.fiba: 'fiba',
  MatchFormat.customBasketball: 'customBasketball',
};

const _$MatchStatusEnumMap = {
  MatchStatus.setup: 'setup',
  MatchStatus.toss: 'toss',
  MatchStatus.live: 'live',
  MatchStatus.halftime: 'halftime',
  MatchStatus.paused: 'paused',
  MatchStatus.completed: 'completed',
  MatchStatus.abandoned: 'abandoned',
};

const _$TossDecisionEnumMap = {
  TossDecision.bat: 'bat',
  TossDecision.bowl: 'bowl',
  TossDecision.kickOff: 'kickOff',
  TossDecision.defend: 'defend',
};
