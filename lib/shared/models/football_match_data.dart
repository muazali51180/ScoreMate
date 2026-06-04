import 'package:freezed_annotation/freezed_annotation.dart';

part 'football_match_data.freezed.dart';
part 'football_match_data.g.dart';

/// Card event for football.
@freezed
class FootballCard with _$FootballCard {
  const factory FootballCard({
    required String playerId,
    required String type,
    required int minute,
  }) = _FootballCard;

  factory FootballCard.fromJson(Map<String, dynamic> json) =>
      _$FootballCardFromJson(json);
}

/// Substitution record.
@freezed
class FootballSubstitution with _$FootballSubstitution {
  const factory FootballSubstitution({
    required String playerOutId,
    required String playerInId,
    required int minute,
    required String teamId,
  }) = _FootballSubstitution;

  factory FootballSubstitution.fromJson(Map<String, dynamic> json) =>
      _$FootballSubstitutionFromJson(json);
}

/// Football-specific match state.
@freezed
class FootballMatchData with _$FootballMatchData {
  const factory FootballMatchData({
    required String matchId,
    @Default(0) int team1Goals,
    @Default(0) int team2Goals,
    @Default([]) List<FootballCard> team1Cards,
    @Default([]) List<FootballCard> team2Cards,
    @Default([]) List<FootballSubstitution> substitutions,
    @Default(0) int stoppageTime1,
    @Default(0) int stoppageTime2,
    @Default(1) int currentHalf,
    @Default(0) int elapsedSeconds,
    @Default(false) bool isPaused,
  }) = _FootballMatchData;

  factory FootballMatchData.fromJson(Map<String, dynamic> json) =>
      _$FootballMatchDataFromJson(json);
}
