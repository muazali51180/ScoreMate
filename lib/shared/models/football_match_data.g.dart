// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'football_match_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$FootballCardImpl _$$FootballCardImplFromJson(Map<String, dynamic> json) =>
    _$FootballCardImpl(
      playerId: json['player_id'] as String,
      type: json['type'] as String,
      minute: (json['minute'] as num).toInt(),
    );

Map<String, dynamic> _$$FootballCardImplToJson(_$FootballCardImpl instance) =>
    <String, dynamic>{
      'player_id': instance.playerId,
      'type': instance.type,
      'minute': instance.minute,
    };

_$FootballSubstitutionImpl _$$FootballSubstitutionImplFromJson(
        Map<String, dynamic> json) =>
    _$FootballSubstitutionImpl(
      playerOutId: json['player_out_id'] as String,
      playerInId: json['player_in_id'] as String,
      minute: (json['minute'] as num).toInt(),
      teamId: json['team_id'] as String,
    );

Map<String, dynamic> _$$FootballSubstitutionImplToJson(
        _$FootballSubstitutionImpl instance) =>
    <String, dynamic>{
      'player_out_id': instance.playerOutId,
      'player_in_id': instance.playerInId,
      'minute': instance.minute,
      'team_id': instance.teamId,
    };

_$FootballMatchDataImpl _$$FootballMatchDataImplFromJson(
        Map<String, dynamic> json) =>
    _$FootballMatchDataImpl(
      matchId: json['match_id'] as String,
      team1Goals: (json['team1_goals'] as num?)?.toInt() ?? 0,
      team2Goals: (json['team2_goals'] as num?)?.toInt() ?? 0,
      team1Cards: (json['team1_cards'] as List<dynamic>?)
              ?.map((e) => FootballCard.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      team2Cards: (json['team2_cards'] as List<dynamic>?)
              ?.map((e) => FootballCard.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      substitutions: (json['substitutions'] as List<dynamic>?)
              ?.map((e) =>
                  FootballSubstitution.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      stoppageTime1: (json['stoppage_time1'] as num?)?.toInt() ?? 0,
      stoppageTime2: (json['stoppage_time2'] as num?)?.toInt() ?? 0,
      currentHalf: (json['current_half'] as num?)?.toInt() ?? 1,
      elapsedSeconds: (json['elapsed_seconds'] as num?)?.toInt() ?? 0,
      isPaused: json['is_paused'] as bool? ?? false,
    );

Map<String, dynamic> _$$FootballMatchDataImplToJson(
        _$FootballMatchDataImpl instance) =>
    <String, dynamic>{
      'match_id': instance.matchId,
      'team1_goals': instance.team1Goals,
      'team2_goals': instance.team2Goals,
      'team1_cards': instance.team1Cards.map((e) => e.toJson()).toList(),
      'team2_cards': instance.team2Cards.map((e) => e.toJson()).toList(),
      'substitutions': instance.substitutions.map((e) => e.toJson()).toList(),
      'stoppage_time1': instance.stoppageTime1,
      'stoppage_time2': instance.stoppageTime2,
      'current_half': instance.currentHalf,
      'elapsed_seconds': instance.elapsedSeconds,
      'is_paused': instance.isPaused,
    };
