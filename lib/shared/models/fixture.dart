import 'package:freezed_annotation/freezed_annotation.dart';

import 'enums.dart';

part 'fixture.freezed.dart';
part 'fixture.g.dart';

/// Scheduled fixture within a tournament.
@freezed
class Fixture with _$Fixture {
  const factory Fixture({
    required String id,
    required String tournamentId,
    required String team1Id,
    required String team2Id,
    String? matchId,
    required int round,
    @Default(FixtureStatus.scheduled) FixtureStatus status,
  }) = _Fixture;

  factory Fixture.fromJson(Map<String, dynamic> json) =>
      _$FixtureFromJson(json);
}
