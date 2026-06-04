// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cricket_extras.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CricketExtrasImpl _$$CricketExtrasImplFromJson(Map<String, dynamic> json) =>
    _$CricketExtrasImpl(
      wides: (json['wides'] as num?)?.toInt() ?? 0,
      noBalls: (json['no_balls'] as num?)?.toInt() ?? 0,
      byes: (json['byes'] as num?)?.toInt() ?? 0,
      legByes: (json['leg_byes'] as num?)?.toInt() ?? 0,
      penalties: (json['penalties'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$$CricketExtrasImplToJson(_$CricketExtrasImpl instance) =>
    <String, dynamic>{
      'wides': instance.wides,
      'no_balls': instance.noBalls,
      'byes': instance.byes,
      'leg_byes': instance.legByes,
      'penalties': instance.penalties,
    };
