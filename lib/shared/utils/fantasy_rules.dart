import '../models/player_career_stats.dart';

/// Calculation rules and points mappings for the fantasy scoring system.
class FantasyRules {
  // Cricket points rules
  static const double cricketRunVal = 1.0;
  static const double cricketFourBonusVal = 1.0;
  static const double cricketSixBonusVal = 2.0;
  static const double cricketWicketVal = 25.0;
  static const double cricketMaidenVal = 8.0;
  static const double cricketDuckPenalty = -10.0;
  static const double cricket30Bonus = 4.0;
  static const double cricket50Bonus = 8.0;
  static const double cricket100Bonus = 16.0;
  static const double cricket3WicketBonus = 4.0;
  static const double cricket5WicketBonus = 8.0;

  // Football points rules
  static const double footballGoalVal = 50.0;
  static const double footballYellowCardPenalty = -10.0;
  static const double footballRedCardPenalty = -20.0;

  // Basketball points rules
  static const double basketballPointVal = 1.0;
  static const double basketball3pBonusVal = 1.0;
  static const double basketballFoulPenalty = -3.0;
  static const double basketball20Bonus = 10.0;
  static const double basketball30Bonus = 20.0;

  /// Calculates Cricket fantasy points.
  static double calculateCricketPoints({
    required int runs,
    required int fours,
    required int sixes,
    required int wickets,
    required int maidens,
    required int ballsFaced,
    required bool isDismissed,
  }) {
    double total = 0.0;
    
    // Batting runs & boundary bonuses
    total += runs * cricketRunVal;
    total += fours * cricketFourBonusVal;
    total += sixes * cricketSixBonusVal;

    // Batting milestones
    if (runs >= 100) {
      total += cricket100Bonus;
    } else if (runs >= 50) {
      total += cricket50Bonus;
    } else if (runs >= 30) {
      total += cricket30Bonus;
    }

    // Duck penalty
    if (isDismissed && runs == 0 && ballsFaced > 0) {
      total += cricketDuckPenalty;
    }

    // Bowling wickets & maiden overs
    total += wickets * cricketWicketVal;
    total += maidens * cricketMaidenVal;

    // Bowling milestones
    if (wickets >= 5) {
      total += cricket5WicketBonus;
    } else if (wickets >= 3) {
      total += cricket3WicketBonus;
    }

    return total;
  }

  /// Calculates Football fantasy points.
  static double calculateFootballPoints({
    required int goals,
    required int yellowCards,
    required int redCards,
  }) {
    double total = 0.0;
    total += goals * footballGoalVal;
    total += yellowCards * footballYellowCardPenalty;
    total += redCards * footballRedCardPenalty;
    return total;
  }

  /// Calculates Basketball fantasy points.
  static double calculateBasketballPoints({
    required int points,
    required int threePointersMade,
    required int fouls,
  }) {
    double total = 0.0;
    total += points * basketballPointVal;
    total += threePointersMade * basketball3pBonusVal;
    total += fouls * basketballFoulPenalty;

    // High scoring milestones
    if (points >= 30) {
      total += basketball30Bonus;
    } else if (points >= 20) {
      total += basketball20Bonus;
    }

    return total;
  }
}
