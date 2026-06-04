// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tournament.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TournamentImpl _$$TournamentImplFromJson(Map<String, dynamic> json) =>
    _$TournamentImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      sport: $enumDecode(_$SportTypeEnumMap, json['sport']),
      format: $enumDecode(_$TournamentFormatEnumMap, json['format']),
      status: $enumDecodeNullable(_$TournamentStatusEnumMap, json['status']) ??
          TournamentStatus.active,
      teams:
          (json['teams'] as List<dynamic>?)?.map((e) => e as String).toList() ??
              const [],
      createdAt: DateTime.parse(json['created_at'] as String),
      pointsPerWin: (json['points_per_win'] as num?)?.toInt() ?? 2,
      pointsPerDraw: (json['points_per_draw'] as num?)?.toInt() ?? 1,
      pointsPerLoss: (json['points_per_loss'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$$TournamentImplToJson(_$TournamentImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'sport': _$SportTypeEnumMap[instance.sport]!,
      'format': _$TournamentFormatEnumMap[instance.format]!,
      'status': _$TournamentStatusEnumMap[instance.status]!,
      'teams': instance.teams,
      'created_at': instance.createdAt.toIso8601String(),
      'points_per_win': instance.pointsPerWin,
      'points_per_draw': instance.pointsPerDraw,
      'points_per_loss': instance.pointsPerLoss,
    };

const _$SportTypeEnumMap = {
  SportType.cricket: 'cricket',
  SportType.football: 'football',
  SportType.basketball: 'basketball',
};

const _$TournamentFormatEnumMap = {
  TournamentFormat.league: 'league',
  TournamentFormat.knockout: 'knockout',
  TournamentFormat.leagueAndKnockout: 'leagueAndKnockout',
};

const _$TournamentStatusEnumMap = {
  TournamentStatus.active: 'active',
  TournamentStatus.completed: 'completed',
  TournamentStatus.cancelled: 'cancelled',
};
