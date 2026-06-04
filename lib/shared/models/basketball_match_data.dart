import 'package:freezed_annotation/freezed_annotation.dart';

part 'basketball_match_data.freezed.dart';
part 'basketball_match_data.g.dart';

/// Per-quarter score snapshot.
@freezed
class QuarterScore with _$QuarterScore {
  const factory QuarterScore({
    required int quarter,
    @Default(0) int team1Points,
    @Default(0) int team2Points,
    @Default(false) bool completed,
  }) = _QuarterScore;

  factory QuarterScore.fromJson(Map<String, dynamic> json) =>
      _$QuarterScoreFromJson(json);
}

/// Basketball-specific match state.
@freezed
class BasketballMatchData with _$BasketballMatchData {
  const factory BasketballMatchData({
    required String matchId,
    @Default([]) List<QuarterScore> quarters,
    @Default(0) int team1Fouls,
    @Default(0) int team2Fouls,
    @Default(3) int team1Timeouts,
    @Default(3) int team2Timeouts,
    @Default(1) int currentQuarter,
    @Default(0) int quarterElapsedSeconds,
    @Default(false) bool isPaused,
    @Default(0) int team1Total,
    @Default(0) int team2Total,
  }) = _BasketballMatchData;

  factory BasketballMatchData.fromJson(Map<String, dynamic> json) =>
      _$BasketballMatchDataFromJson(json);
}
