import 'package:freezed_annotation/freezed_annotation.dart';

import 'enums.dart';

part 'tournament.freezed.dart';
part 'tournament.g.dart';

/// Offline tournament container.
@freezed
class Tournament with _$Tournament {
  const factory Tournament({
    required String id,
    required String name,
    required SportType sport,
    required TournamentFormat format,
    @Default(TournamentStatus.active) TournamentStatus status,
    @Default([]) List<String> teams,
    required DateTime createdAt,
    @Default(2) int pointsPerWin,
    @Default(1) int pointsPerDraw,
    @Default(0) int pointsPerLoss,
  }) = _Tournament;

  factory Tournament.fromJson(Map<String, dynamic> json) =>
      _$TournamentFromJson(json);
}
