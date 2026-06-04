import 'package:hive_flutter/hive_flutter.dart';

part 'enums.g.dart';

/// Supported sports in Phase 1.
@HiveType(typeId: 0)
enum SportType {
  @HiveField(0)
  cricket,
  @HiveField(1)
  football,
  @HiveField(2)
  basketball,
}

/// Match format variants across sports.
@HiveType(typeId: 1)
enum MatchFormat {
  @HiveField(0)
  t20,
  @HiveField(1)
  odi,
  @HiveField(2)
  test,
  @HiveField(3)
  custom,
  @HiveField(4)
  fiveASide,
  @HiveField(5)
  sevenASide,
  @HiveField(6)
  elevenASide,
  @HiveField(7)
  nba,
  @HiveField(8)
  fiba,
  @HiveField(9)
  customBasketball,
}

/// Lifecycle status of a match.
@HiveType(typeId: 2)
enum MatchStatus {
  @HiveField(0)
  setup,
  @HiveField(1)
  toss,
  @HiveField(2)
  live,
  @HiveField(3)
  halftime,
  @HiveField(4)
  paused,
  @HiveField(5)
  completed,
  @HiveField(6)
  abandoned,
}

/// Toss / kick-off decision.
@HiveType(typeId: 3)
enum TossDecision {
  @HiveField(0)
  bat,
  @HiveField(1)
  bowl,
  @HiveField(2)
  kickOff,
  @HiveField(3)
  defend,
}

/// Types of events logged during a match.
@HiveType(typeId: 4)
enum MatchEventType {
  @HiveField(0)
  run0,
  @HiveField(1)
  run1,
  @HiveField(2)
  run2,
  @HiveField(3)
  run3,
  @HiveField(4)
  run4,
  @HiveField(5)
  run6,
  @HiveField(6)
  wide,
  @HiveField(7)
  noBall,
  @HiveField(8)
  bye,
  @HiveField(9)
  legBye,
  @HiveField(10)
  wicket,
  @HiveField(11)
  goal,
  @HiveField(12)
  yellowCard,
  @HiveField(13)
  redCard,
  @HiveField(14)
  twoPointer,
  @HiveField(15)
  threePointer,
  @HiveField(16)
  freeThrow,
  @HiveField(17)
  foul,
  @HiveField(18)
  substitution,
  @HiveField(19)
  timeout,
  @HiveField(20)
  undo,
  @HiveField(21)
  penalty,
}

/// Tournament competition format.
@HiveType(typeId: 5)
enum TournamentFormat {
  @HiveField(0)
  league,
  @HiveField(1)
  knockout,
  @HiveField(2)
  leagueAndKnockout,
}

/// Fixture scheduling status.
@HiveType(typeId: 6)
enum FixtureStatus {
  @HiveField(0)
  scheduled,
  @HiveField(1)
  live,
  @HiveField(2)
  completed,
}

/// Tournament lifecycle status.
@HiveType(typeId: 7)
enum TournamentStatus {
  @HiveField(0)
  active,
  @HiveField(1)
  completed,
  @HiveField(2)
  cancelled,
}

extension SportTypeX on SportType {
  String get label {
    switch (this) {
      case SportType.cricket:
        return 'Cricket';
      case SportType.football:
        return 'Football';
      case SportType.basketball:
        return 'Basketball';
    }
  }
}

extension MatchFormatX on MatchFormat {
  String get label {
    switch (this) {
      case MatchFormat.t20:
        return 'T20 (20 overs)';
      case MatchFormat.odi:
        return 'ODI (50 overs)';
      case MatchFormat.test:
        return 'Test';
      case MatchFormat.custom:
        return 'Custom';
      case MatchFormat.fiveASide:
        return '5-a-side';
      case MatchFormat.sevenASide:
        return '7-a-side';
      case MatchFormat.elevenASide:
        return '11-a-side';
      case MatchFormat.nba:
        return 'NBA';
      case MatchFormat.fiba:
        return 'FIBA';
      case MatchFormat.customBasketball:
        return 'Custom';
    }
  }
}
