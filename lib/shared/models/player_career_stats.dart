import 'package:freezed_annotation/freezed_annotation.dart';
import 'player.dart';

part 'player_career_stats.freezed.dart';
part 'player_career_stats.g.dart';

/// Aggregated stats and fantasy points for a player.
@freezed
class PlayerCareerStats with _$PlayerCareerStats {
  const PlayerCareerStats._();

  const factory PlayerCareerStats({
    required Player player,
    required String teamName,
    required int matchesPlayed,
    required double fantasyPoints,
    
    // Cricket stats
    @Default(0) int cricketRuns,
    @Default(0) int cricketBallsFaced,
    @Default(0) int cricketFours,
    @Default(0) int cricketSixes,
    @Default(0) int cricketBallsBowled,
    @Default(0) int cricketRunsConceded,
    @Default(0) int cricketWickets,
    @Default(0) int cricketMaidens,

    // Football stats
    @Default(0) int footballGoals,
    @Default(0) int footballYellowCards,
    @Default(0) int footballRedCards,

    // Basketball stats
    @Default(0) int basketballPoints,
    @Default(0) int basketballFouls,
    @Default(0) int basketballTwoPointers,
    @Default(0) int basketballThreePointers,
    @Default(0) int basketballFreeThrows,
  }) = _PlayerCareerStats;

  factory PlayerCareerStats.fromJson(Map<String, dynamic> json) =>
      _$PlayerCareerStatsFromJson(json);

  double get cricketBattingStrikeRate =>
      cricketBallsFaced > 0 ? (cricketRuns / cricketBallsFaced) * 100.0 : 0.0;

  double get cricketBowlingEconomy =>
      cricketBallsBowled > 0 ? (cricketRunsConceded / (cricketBallsBowled / 6.0)) : 0.0;
}
