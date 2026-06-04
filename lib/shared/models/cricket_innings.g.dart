// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cricket_innings.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PartnershipImpl _$$PartnershipImplFromJson(Map<String, dynamic> json) =>
    _$PartnershipImpl(
      batsman1Id: json['batsman1_id'] as String,
      batsman2Id: json['batsman2_id'] as String,
      runs: (json['runs'] as num?)?.toInt() ?? 0,
      balls: (json['balls'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$$PartnershipImplToJson(_$PartnershipImpl instance) =>
    <String, dynamic>{
      'batsman1_id': instance.batsman1Id,
      'batsman2_id': instance.batsman2Id,
      'runs': instance.runs,
      'balls': instance.balls,
    };

_$FallOfWicketImpl _$$FallOfWicketImplFromJson(Map<String, dynamic> json) =>
    _$FallOfWicketImpl(
      wicketNumber: (json['wicket_number'] as num).toInt(),
      runsAtFall: (json['runs_at_fall'] as num).toInt(),
      batsmanId: json['batsman_id'] as String,
      oversAtFall: (json['overs_at_fall'] as num).toDouble(),
    );

Map<String, dynamic> _$$FallOfWicketImplToJson(_$FallOfWicketImpl instance) =>
    <String, dynamic>{
      'wicket_number': instance.wicketNumber,
      'runs_at_fall': instance.runsAtFall,
      'batsman_id': instance.batsmanId,
      'overs_at_fall': instance.oversAtFall,
    };

_$CricketInningsImpl _$$CricketInningsImplFromJson(Map<String, dynamic> json) =>
    _$CricketInningsImpl(
      id: json['id'] as String,
      matchId: json['match_id'] as String,
      battingTeamId: json['batting_team_id'] as String,
      inningsNumber: (json['innings_number'] as num).toInt(),
      totalRuns: (json['total_runs'] as num?)?.toInt() ?? 0,
      wickets: (json['wickets'] as num?)?.toInt() ?? 0,
      overs: (json['overs'] as num?)?.toInt() ?? 0,
      balls: (json['balls'] as num?)?.toInt() ?? 0,
      extras: json['extras'] == null
          ? const CricketExtras()
          : CricketExtras.fromJson(json['extras'] as Map<String, dynamic>),
      partnerships: (json['partnerships'] as List<dynamic>?)
              ?.map((e) => Partnership.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      fallOfWickets: (json['fall_of_wickets'] as List<dynamic>?)
              ?.map((e) => FallOfWicket.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$CricketInningsImplToJson(
        _$CricketInningsImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'match_id': instance.matchId,
      'batting_team_id': instance.battingTeamId,
      'innings_number': instance.inningsNumber,
      'total_runs': instance.totalRuns,
      'wickets': instance.wickets,
      'overs': instance.overs,
      'balls': instance.balls,
      'extras': instance.extras.toJson(),
      'partnerships': instance.partnerships.map((e) => e.toJson()).toList(),
      'fall_of_wickets': instance.fallOfWickets.map((e) => e.toJson()).toList(),
    };
