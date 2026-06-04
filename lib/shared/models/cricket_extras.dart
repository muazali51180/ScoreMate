import 'package:freezed_annotation/freezed_annotation.dart';

part 'cricket_extras.freezed.dart';
part 'cricket_extras.g.dart';

/// Extra runs breakdown for a cricket innings.
@freezed
class CricketExtras with _$CricketExtras {
  const factory CricketExtras({
    @Default(0) int wides,
    @Default(0) int noBalls,
    @Default(0) int byes,
    @Default(0) int legByes,
    @Default(0) int penalties,
  }) = _CricketExtras;

  factory CricketExtras.fromJson(Map<String, dynamic> json) =>
      _$CricketExtrasFromJson(json);
}
