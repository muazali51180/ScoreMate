import 'package:freezed_annotation/freezed_annotation.dart';

import 'cricket_extras.dart';

part 'cricket_innings.freezed.dart';
part 'cricket_innings.g.dart';

/// Partnership summary for cricket innings.
@freezed
class Partnership with _$Partnership {
  const factory Partnership({
    required String batsman1Id,
    required String batsman2Id,
    @Default(0) int runs,
    @Default(0) int balls,
  }) = _Partnership;

  factory Partnership.fromJson(Map<String, dynamic> json) =>
      _$PartnershipFromJson(json);
}

/// Fall of wicket entry.
@freezed
class FallOfWicket with _$FallOfWicket {
  const factory FallOfWicket({
    required int wicketNumber,
    required int runsAtFall,
    required String batsmanId,
    required double oversAtFall,
  }) = _FallOfWicket;

  factory FallOfWicket.fromJson(Map<String, dynamic> json) =>
      _$FallOfWicketFromJson(json);
}

/// Cricket innings state for a match.
@freezed
class CricketInnings with _$CricketInnings {
  const factory CricketInnings({
    required String id,
    required String matchId,
    required String battingTeamId,
    required int inningsNumber,
    @Default(0) int totalRuns,
    @Default(0) int wickets,
    @Default(0) int overs,
    @Default(0) int balls,
    @Default(CricketExtras()) CricketExtras extras,
    @Default([]) List<Partnership> partnerships,
    @Default([]) List<FallOfWicket> fallOfWickets,
  }) = _CricketInnings;

  factory CricketInnings.fromJson(Map<String, dynamic> json) =>
      _$CricketInningsFromJson(json);
}
