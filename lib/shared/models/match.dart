import 'package:freezed_annotation/freezed_annotation.dart';

import 'enums.dart';

part 'match.freezed.dart';
part 'match.g.dart';

/// A scored match record (named GameMatch to avoid dart:core Match conflict).
@freezed
class GameMatch with _$GameMatch {
  const factory GameMatch({
    required String id,
    required SportType sport,
    required MatchFormat format,
    required String team1Id,
    required String team2Id,
    @Default(MatchStatus.setup) MatchStatus status,
    String? winnerId,
    String? tossWinnerId,
    TossDecision? tossDec,
    DateTime? startedAt,
    DateTime? completedAt,
    String? notes,
    int? customOvers,
  }) = _GameMatch;

  factory GameMatch.fromJson(Map<String, dynamic> json) =>
      _$GameMatchFromJson(json);
}
