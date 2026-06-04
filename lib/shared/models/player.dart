import 'package:freezed_annotation/freezed_annotation.dart';

part 'player.freezed.dart';
part 'player.g.dart';

/// A player belonging to a team.
@freezed
class Player with _$Player {
  const factory Player({
    required String id,
    required String teamId,
    required String name,
    required int jerseyNumber,
    String? position,
    required DateTime createdAt,
  }) = _Player;

  factory Player.fromJson(Map<String, dynamic> json) => _$PlayerFromJson(json);
}
