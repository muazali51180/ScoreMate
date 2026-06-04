// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'enums.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class SportTypeAdapter extends TypeAdapter<SportType> {
  @override
  final int typeId = 0;

  @override
  SportType read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return SportType.cricket;
      case 1:
        return SportType.football;
      case 2:
        return SportType.basketball;
      default:
        return SportType.cricket;
    }
  }

  @override
  void write(BinaryWriter writer, SportType obj) {
    switch (obj) {
      case SportType.cricket:
        writer.writeByte(0);
        break;
      case SportType.football:
        writer.writeByte(1);
        break;
      case SportType.basketball:
        writer.writeByte(2);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SportTypeAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class MatchFormatAdapter extends TypeAdapter<MatchFormat> {
  @override
  final int typeId = 1;

  @override
  MatchFormat read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return MatchFormat.t20;
      case 1:
        return MatchFormat.odi;
      case 2:
        return MatchFormat.test;
      case 3:
        return MatchFormat.custom;
      case 4:
        return MatchFormat.fiveASide;
      case 5:
        return MatchFormat.sevenASide;
      case 6:
        return MatchFormat.elevenASide;
      case 7:
        return MatchFormat.nba;
      case 8:
        return MatchFormat.fiba;
      case 9:
        return MatchFormat.customBasketball;
      default:
        return MatchFormat.t20;
    }
  }

  @override
  void write(BinaryWriter writer, MatchFormat obj) {
    switch (obj) {
      case MatchFormat.t20:
        writer.writeByte(0);
        break;
      case MatchFormat.odi:
        writer.writeByte(1);
        break;
      case MatchFormat.test:
        writer.writeByte(2);
        break;
      case MatchFormat.custom:
        writer.writeByte(3);
        break;
      case MatchFormat.fiveASide:
        writer.writeByte(4);
        break;
      case MatchFormat.sevenASide:
        writer.writeByte(5);
        break;
      case MatchFormat.elevenASide:
        writer.writeByte(6);
        break;
      case MatchFormat.nba:
        writer.writeByte(7);
        break;
      case MatchFormat.fiba:
        writer.writeByte(8);
        break;
      case MatchFormat.customBasketball:
        writer.writeByte(9);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MatchFormatAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class MatchStatusAdapter extends TypeAdapter<MatchStatus> {
  @override
  final int typeId = 2;

  @override
  MatchStatus read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return MatchStatus.setup;
      case 1:
        return MatchStatus.toss;
      case 2:
        return MatchStatus.live;
      case 3:
        return MatchStatus.halftime;
      case 4:
        return MatchStatus.paused;
      case 5:
        return MatchStatus.completed;
      case 6:
        return MatchStatus.abandoned;
      default:
        return MatchStatus.setup;
    }
  }

  @override
  void write(BinaryWriter writer, MatchStatus obj) {
    switch (obj) {
      case MatchStatus.setup:
        writer.writeByte(0);
        break;
      case MatchStatus.toss:
        writer.writeByte(1);
        break;
      case MatchStatus.live:
        writer.writeByte(2);
        break;
      case MatchStatus.halftime:
        writer.writeByte(3);
        break;
      case MatchStatus.paused:
        writer.writeByte(4);
        break;
      case MatchStatus.completed:
        writer.writeByte(5);
        break;
      case MatchStatus.abandoned:
        writer.writeByte(6);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MatchStatusAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class TossDecisionAdapter extends TypeAdapter<TossDecision> {
  @override
  final int typeId = 3;

  @override
  TossDecision read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return TossDecision.bat;
      case 1:
        return TossDecision.bowl;
      case 2:
        return TossDecision.kickOff;
      case 3:
        return TossDecision.defend;
      default:
        return TossDecision.bat;
    }
  }

  @override
  void write(BinaryWriter writer, TossDecision obj) {
    switch (obj) {
      case TossDecision.bat:
        writer.writeByte(0);
        break;
      case TossDecision.bowl:
        writer.writeByte(1);
        break;
      case TossDecision.kickOff:
        writer.writeByte(2);
        break;
      case TossDecision.defend:
        writer.writeByte(3);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TossDecisionAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class MatchEventTypeAdapter extends TypeAdapter<MatchEventType> {
  @override
  final int typeId = 4;

  @override
  MatchEventType read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return MatchEventType.run0;
      case 1:
        return MatchEventType.run1;
      case 2:
        return MatchEventType.run2;
      case 3:
        return MatchEventType.run3;
      case 4:
        return MatchEventType.run4;
      case 5:
        return MatchEventType.run6;
      case 6:
        return MatchEventType.wide;
      case 7:
        return MatchEventType.noBall;
      case 8:
        return MatchEventType.bye;
      case 9:
        return MatchEventType.legBye;
      case 10:
        return MatchEventType.wicket;
      case 11:
        return MatchEventType.goal;
      case 12:
        return MatchEventType.yellowCard;
      case 13:
        return MatchEventType.redCard;
      case 14:
        return MatchEventType.twoPointer;
      case 15:
        return MatchEventType.threePointer;
      case 16:
        return MatchEventType.freeThrow;
      case 17:
        return MatchEventType.foul;
      case 18:
        return MatchEventType.substitution;
      case 19:
        return MatchEventType.timeout;
      case 20:
        return MatchEventType.undo;
      case 21:
        return MatchEventType.penalty;
      default:
        return MatchEventType.run0;
    }
  }

  @override
  void write(BinaryWriter writer, MatchEventType obj) {
    switch (obj) {
      case MatchEventType.run0:
        writer.writeByte(0);
        break;
      case MatchEventType.run1:
        writer.writeByte(1);
        break;
      case MatchEventType.run2:
        writer.writeByte(2);
        break;
      case MatchEventType.run3:
        writer.writeByte(3);
        break;
      case MatchEventType.run4:
        writer.writeByte(4);
        break;
      case MatchEventType.run6:
        writer.writeByte(5);
        break;
      case MatchEventType.wide:
        writer.writeByte(6);
        break;
      case MatchEventType.noBall:
        writer.writeByte(7);
        break;
      case MatchEventType.bye:
        writer.writeByte(8);
        break;
      case MatchEventType.legBye:
        writer.writeByte(9);
        break;
      case MatchEventType.wicket:
        writer.writeByte(10);
        break;
      case MatchEventType.goal:
        writer.writeByte(11);
        break;
      case MatchEventType.yellowCard:
        writer.writeByte(12);
        break;
      case MatchEventType.redCard:
        writer.writeByte(13);
        break;
      case MatchEventType.twoPointer:
        writer.writeByte(14);
        break;
      case MatchEventType.threePointer:
        writer.writeByte(15);
        break;
      case MatchEventType.freeThrow:
        writer.writeByte(16);
        break;
      case MatchEventType.foul:
        writer.writeByte(17);
        break;
      case MatchEventType.substitution:
        writer.writeByte(18);
        break;
      case MatchEventType.timeout:
        writer.writeByte(19);
        break;
      case MatchEventType.undo:
        writer.writeByte(20);
        break;
      case MatchEventType.penalty:
        writer.writeByte(21);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MatchEventTypeAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class TournamentFormatAdapter extends TypeAdapter<TournamentFormat> {
  @override
  final int typeId = 5;

  @override
  TournamentFormat read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return TournamentFormat.league;
      case 1:
        return TournamentFormat.knockout;
      case 2:
        return TournamentFormat.leagueAndKnockout;
      default:
        return TournamentFormat.league;
    }
  }

  @override
  void write(BinaryWriter writer, TournamentFormat obj) {
    switch (obj) {
      case TournamentFormat.league:
        writer.writeByte(0);
        break;
      case TournamentFormat.knockout:
        writer.writeByte(1);
        break;
      case TournamentFormat.leagueAndKnockout:
        writer.writeByte(2);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TournamentFormatAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class FixtureStatusAdapter extends TypeAdapter<FixtureStatus> {
  @override
  final int typeId = 6;

  @override
  FixtureStatus read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return FixtureStatus.scheduled;
      case 1:
        return FixtureStatus.live;
      case 2:
        return FixtureStatus.completed;
      default:
        return FixtureStatus.scheduled;
    }
  }

  @override
  void write(BinaryWriter writer, FixtureStatus obj) {
    switch (obj) {
      case FixtureStatus.scheduled:
        writer.writeByte(0);
        break;
      case FixtureStatus.live:
        writer.writeByte(1);
        break;
      case FixtureStatus.completed:
        writer.writeByte(2);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is FixtureStatusAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class TournamentStatusAdapter extends TypeAdapter<TournamentStatus> {
  @override
  final int typeId = 7;

  @override
  TournamentStatus read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return TournamentStatus.active;
      case 1:
        return TournamentStatus.completed;
      case 2:
        return TournamentStatus.cancelled;
      default:
        return TournamentStatus.active;
    }
  }

  @override
  void write(BinaryWriter writer, TournamentStatus obj) {
    switch (obj) {
      case TournamentStatus.active:
        writer.writeByte(0);
        break;
      case TournamentStatus.completed:
        writer.writeByte(1);
        break;
      case TournamentStatus.cancelled:
        writer.writeByte(2);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TournamentStatusAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
