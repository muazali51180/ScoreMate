import 'package:freezed_annotation/freezed_annotation.dart';

import 'enums.dart';

part 'team.freezed.dart';
part 'team.g.dart';

/// A team that can participate in matches and tournaments.
@freezed
class Team with _$Team {
  const factory Team({
    required String id,
    required String name,
    required String colorHex,
    required SportType sport,
    required DateTime createdAt,
  }) = _Team;

  factory Team.fromJson(Map<String, dynamic> json) => _$TeamFromJson(json);
}
