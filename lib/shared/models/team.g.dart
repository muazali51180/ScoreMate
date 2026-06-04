// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'team.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TeamImpl _$$TeamImplFromJson(Map<String, dynamic> json) => _$TeamImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      colorHex: json['color_hex'] as String,
      sport: $enumDecode(_$SportTypeEnumMap, json['sport']),
      createdAt: DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$$TeamImplToJson(_$TeamImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'color_hex': instance.colorHex,
      'sport': _$SportTypeEnumMap[instance.sport]!,
      'created_at': instance.createdAt.toIso8601String(),
    };

const _$SportTypeEnumMap = {
  SportType.cricket: 'cricket',
  SportType.football: 'football',
  SportType.basketball: 'basketball',
};
