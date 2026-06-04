// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'basketball_match_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$QuarterScoreImpl _$$QuarterScoreImplFromJson(Map<String, dynamic> json) =>
    _$QuarterScoreImpl(
      quarter: (json['quarter'] as num).toInt(),
      team1Points: (json['team1_points'] as num?)?.toInt() ?? 0,
      team2Points: (json['team2_points'] as num?)?.toInt() ?? 0,
      completed: json['completed'] as bool? ?? false,
    );

Map<String, dynamic> _$$QuarterScoreImplToJson(_$QuarterScoreImpl instance) =>
    <String, dynamic>{
      'quarter': instance.quarter,
      'team1_points': instance.team1Points,
      'team2_points': instance.team2Points,
      'completed': instance.completed,
    };

_$BasketballMatchDataImpl _$$BasketballMatchDataImplFromJson(
        Map<String, dynamic> json) =>
    _$BasketballMatchDataImpl(
      matchId: json['match_id'] as String,
      quarters: (json['quarters'] as List<dynamic>?)
              ?.map((e) => QuarterScore.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      team1Fouls: (json['team1_fouls'] as num?)?.toInt() ?? 0,
      team2Fouls: (json['team2_fouls'] as num?)?.toInt() ?? 0,
      team1Timeouts: (json['team1_timeouts'] as num?)?.toInt() ?? 3,
      team2Timeouts: (json['team2_timeouts'] as num?)?.toInt() ?? 3,
      currentQuarter: (json['current_quarter'] as num?)?.toInt() ?? 1,
      quarterElapsedSeconds:
          (json['quarter_elapsed_seconds'] as num?)?.toInt() ?? 0,
      isPaused: json['is_paused'] as bool? ?? false,
      team1Total: (json['team1_total'] as num?)?.toInt() ?? 0,
      team2Total: (json['team2_total'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$$BasketballMatchDataImplToJson(
        _$BasketballMatchDataImpl instance) =>
    <String, dynamic>{
      'match_id': instance.matchId,
      'quarters': instance.quarters.map((e) => e.toJson()).toList(),
      'team1_fouls': instance.team1Fouls,
      'team2_fouls': instance.team2Fouls,
      'team1_timeouts': instance.team1Timeouts,
      'team2_timeouts': instance.team2Timeouts,
      'current_quarter': instance.currentQuarter,
      'quarter_elapsed_seconds': instance.quarterElapsedSeconds,
      'is_paused': instance.isPaused,
      'team1_total': instance.team1Total,
      'team2_total': instance.team2Total,
    };
