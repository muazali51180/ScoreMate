// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'basketball_match_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

QuarterScore _$QuarterScoreFromJson(Map<String, dynamic> json) {
  return _QuarterScore.fromJson(json);
}

/// @nodoc
mixin _$QuarterScore {
  int get quarter => throw _privateConstructorUsedError;
  int get team1Points => throw _privateConstructorUsedError;
  int get team2Points => throw _privateConstructorUsedError;
  bool get completed => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $QuarterScoreCopyWith<QuarterScore> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $QuarterScoreCopyWith<$Res> {
  factory $QuarterScoreCopyWith(
          QuarterScore value, $Res Function(QuarterScore) then) =
      _$QuarterScoreCopyWithImpl<$Res, QuarterScore>;
  @useResult
  $Res call({int quarter, int team1Points, int team2Points, bool completed});
}

/// @nodoc
class _$QuarterScoreCopyWithImpl<$Res, $Val extends QuarterScore>
    implements $QuarterScoreCopyWith<$Res> {
  _$QuarterScoreCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? quarter = null,
    Object? team1Points = null,
    Object? team2Points = null,
    Object? completed = null,
  }) {
    return _then(_value.copyWith(
      quarter: null == quarter
          ? _value.quarter
          : quarter // ignore: cast_nullable_to_non_nullable
              as int,
      team1Points: null == team1Points
          ? _value.team1Points
          : team1Points // ignore: cast_nullable_to_non_nullable
              as int,
      team2Points: null == team2Points
          ? _value.team2Points
          : team2Points // ignore: cast_nullable_to_non_nullable
              as int,
      completed: null == completed
          ? _value.completed
          : completed // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$QuarterScoreImplCopyWith<$Res>
    implements $QuarterScoreCopyWith<$Res> {
  factory _$$QuarterScoreImplCopyWith(
          _$QuarterScoreImpl value, $Res Function(_$QuarterScoreImpl) then) =
      __$$QuarterScoreImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int quarter, int team1Points, int team2Points, bool completed});
}

/// @nodoc
class __$$QuarterScoreImplCopyWithImpl<$Res>
    extends _$QuarterScoreCopyWithImpl<$Res, _$QuarterScoreImpl>
    implements _$$QuarterScoreImplCopyWith<$Res> {
  __$$QuarterScoreImplCopyWithImpl(
      _$QuarterScoreImpl _value, $Res Function(_$QuarterScoreImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? quarter = null,
    Object? team1Points = null,
    Object? team2Points = null,
    Object? completed = null,
  }) {
    return _then(_$QuarterScoreImpl(
      quarter: null == quarter
          ? _value.quarter
          : quarter // ignore: cast_nullable_to_non_nullable
              as int,
      team1Points: null == team1Points
          ? _value.team1Points
          : team1Points // ignore: cast_nullable_to_non_nullable
              as int,
      team2Points: null == team2Points
          ? _value.team2Points
          : team2Points // ignore: cast_nullable_to_non_nullable
              as int,
      completed: null == completed
          ? _value.completed
          : completed // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$QuarterScoreImpl implements _QuarterScore {
  const _$QuarterScoreImpl(
      {required this.quarter,
      this.team1Points = 0,
      this.team2Points = 0,
      this.completed = false});

  factory _$QuarterScoreImpl.fromJson(Map<String, dynamic> json) =>
      _$$QuarterScoreImplFromJson(json);

  @override
  final int quarter;
  @override
  @JsonKey()
  final int team1Points;
  @override
  @JsonKey()
  final int team2Points;
  @override
  @JsonKey()
  final bool completed;

  @override
  String toString() {
    return 'QuarterScore(quarter: $quarter, team1Points: $team1Points, team2Points: $team2Points, completed: $completed)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$QuarterScoreImpl &&
            (identical(other.quarter, quarter) || other.quarter == quarter) &&
            (identical(other.team1Points, team1Points) ||
                other.team1Points == team1Points) &&
            (identical(other.team2Points, team2Points) ||
                other.team2Points == team2Points) &&
            (identical(other.completed, completed) ||
                other.completed == completed));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, quarter, team1Points, team2Points, completed);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$QuarterScoreImplCopyWith<_$QuarterScoreImpl> get copyWith =>
      __$$QuarterScoreImplCopyWithImpl<_$QuarterScoreImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$QuarterScoreImplToJson(
      this,
    );
  }
}

abstract class _QuarterScore implements QuarterScore {
  const factory _QuarterScore(
      {required final int quarter,
      final int team1Points,
      final int team2Points,
      final bool completed}) = _$QuarterScoreImpl;

  factory _QuarterScore.fromJson(Map<String, dynamic> json) =
      _$QuarterScoreImpl.fromJson;

  @override
  int get quarter;
  @override
  int get team1Points;
  @override
  int get team2Points;
  @override
  bool get completed;
  @override
  @JsonKey(ignore: true)
  _$$QuarterScoreImplCopyWith<_$QuarterScoreImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

BasketballMatchData _$BasketballMatchDataFromJson(Map<String, dynamic> json) {
  return _BasketballMatchData.fromJson(json);
}

/// @nodoc
mixin _$BasketballMatchData {
  String get matchId => throw _privateConstructorUsedError;
  List<QuarterScore> get quarters => throw _privateConstructorUsedError;
  int get team1Fouls => throw _privateConstructorUsedError;
  int get team2Fouls => throw _privateConstructorUsedError;
  int get team1Timeouts => throw _privateConstructorUsedError;
  int get team2Timeouts => throw _privateConstructorUsedError;
  int get currentQuarter => throw _privateConstructorUsedError;
  int get quarterElapsedSeconds => throw _privateConstructorUsedError;
  bool get isPaused => throw _privateConstructorUsedError;
  int get team1Total => throw _privateConstructorUsedError;
  int get team2Total => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $BasketballMatchDataCopyWith<BasketballMatchData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BasketballMatchDataCopyWith<$Res> {
  factory $BasketballMatchDataCopyWith(
          BasketballMatchData value, $Res Function(BasketballMatchData) then) =
      _$BasketballMatchDataCopyWithImpl<$Res, BasketballMatchData>;
  @useResult
  $Res call(
      {String matchId,
      List<QuarterScore> quarters,
      int team1Fouls,
      int team2Fouls,
      int team1Timeouts,
      int team2Timeouts,
      int currentQuarter,
      int quarterElapsedSeconds,
      bool isPaused,
      int team1Total,
      int team2Total});
}

/// @nodoc
class _$BasketballMatchDataCopyWithImpl<$Res, $Val extends BasketballMatchData>
    implements $BasketballMatchDataCopyWith<$Res> {
  _$BasketballMatchDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? matchId = null,
    Object? quarters = null,
    Object? team1Fouls = null,
    Object? team2Fouls = null,
    Object? team1Timeouts = null,
    Object? team2Timeouts = null,
    Object? currentQuarter = null,
    Object? quarterElapsedSeconds = null,
    Object? isPaused = null,
    Object? team1Total = null,
    Object? team2Total = null,
  }) {
    return _then(_value.copyWith(
      matchId: null == matchId
          ? _value.matchId
          : matchId // ignore: cast_nullable_to_non_nullable
              as String,
      quarters: null == quarters
          ? _value.quarters
          : quarters // ignore: cast_nullable_to_non_nullable
              as List<QuarterScore>,
      team1Fouls: null == team1Fouls
          ? _value.team1Fouls
          : team1Fouls // ignore: cast_nullable_to_non_nullable
              as int,
      team2Fouls: null == team2Fouls
          ? _value.team2Fouls
          : team2Fouls // ignore: cast_nullable_to_non_nullable
              as int,
      team1Timeouts: null == team1Timeouts
          ? _value.team1Timeouts
          : team1Timeouts // ignore: cast_nullable_to_non_nullable
              as int,
      team2Timeouts: null == team2Timeouts
          ? _value.team2Timeouts
          : team2Timeouts // ignore: cast_nullable_to_non_nullable
              as int,
      currentQuarter: null == currentQuarter
          ? _value.currentQuarter
          : currentQuarter // ignore: cast_nullable_to_non_nullable
              as int,
      quarterElapsedSeconds: null == quarterElapsedSeconds
          ? _value.quarterElapsedSeconds
          : quarterElapsedSeconds // ignore: cast_nullable_to_non_nullable
              as int,
      isPaused: null == isPaused
          ? _value.isPaused
          : isPaused // ignore: cast_nullable_to_non_nullable
              as bool,
      team1Total: null == team1Total
          ? _value.team1Total
          : team1Total // ignore: cast_nullable_to_non_nullable
              as int,
      team2Total: null == team2Total
          ? _value.team2Total
          : team2Total // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$BasketballMatchDataImplCopyWith<$Res>
    implements $BasketballMatchDataCopyWith<$Res> {
  factory _$$BasketballMatchDataImplCopyWith(_$BasketballMatchDataImpl value,
          $Res Function(_$BasketballMatchDataImpl) then) =
      __$$BasketballMatchDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String matchId,
      List<QuarterScore> quarters,
      int team1Fouls,
      int team2Fouls,
      int team1Timeouts,
      int team2Timeouts,
      int currentQuarter,
      int quarterElapsedSeconds,
      bool isPaused,
      int team1Total,
      int team2Total});
}

/// @nodoc
class __$$BasketballMatchDataImplCopyWithImpl<$Res>
    extends _$BasketballMatchDataCopyWithImpl<$Res, _$BasketballMatchDataImpl>
    implements _$$BasketballMatchDataImplCopyWith<$Res> {
  __$$BasketballMatchDataImplCopyWithImpl(_$BasketballMatchDataImpl _value,
      $Res Function(_$BasketballMatchDataImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? matchId = null,
    Object? quarters = null,
    Object? team1Fouls = null,
    Object? team2Fouls = null,
    Object? team1Timeouts = null,
    Object? team2Timeouts = null,
    Object? currentQuarter = null,
    Object? quarterElapsedSeconds = null,
    Object? isPaused = null,
    Object? team1Total = null,
    Object? team2Total = null,
  }) {
    return _then(_$BasketballMatchDataImpl(
      matchId: null == matchId
          ? _value.matchId
          : matchId // ignore: cast_nullable_to_non_nullable
              as String,
      quarters: null == quarters
          ? _value._quarters
          : quarters // ignore: cast_nullable_to_non_nullable
              as List<QuarterScore>,
      team1Fouls: null == team1Fouls
          ? _value.team1Fouls
          : team1Fouls // ignore: cast_nullable_to_non_nullable
              as int,
      team2Fouls: null == team2Fouls
          ? _value.team2Fouls
          : team2Fouls // ignore: cast_nullable_to_non_nullable
              as int,
      team1Timeouts: null == team1Timeouts
          ? _value.team1Timeouts
          : team1Timeouts // ignore: cast_nullable_to_non_nullable
              as int,
      team2Timeouts: null == team2Timeouts
          ? _value.team2Timeouts
          : team2Timeouts // ignore: cast_nullable_to_non_nullable
              as int,
      currentQuarter: null == currentQuarter
          ? _value.currentQuarter
          : currentQuarter // ignore: cast_nullable_to_non_nullable
              as int,
      quarterElapsedSeconds: null == quarterElapsedSeconds
          ? _value.quarterElapsedSeconds
          : quarterElapsedSeconds // ignore: cast_nullable_to_non_nullable
              as int,
      isPaused: null == isPaused
          ? _value.isPaused
          : isPaused // ignore: cast_nullable_to_non_nullable
              as bool,
      team1Total: null == team1Total
          ? _value.team1Total
          : team1Total // ignore: cast_nullable_to_non_nullable
              as int,
      team2Total: null == team2Total
          ? _value.team2Total
          : team2Total // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$BasketballMatchDataImpl implements _BasketballMatchData {
  const _$BasketballMatchDataImpl(
      {required this.matchId,
      final List<QuarterScore> quarters = const [],
      this.team1Fouls = 0,
      this.team2Fouls = 0,
      this.team1Timeouts = 3,
      this.team2Timeouts = 3,
      this.currentQuarter = 1,
      this.quarterElapsedSeconds = 0,
      this.isPaused = false,
      this.team1Total = 0,
      this.team2Total = 0})
      : _quarters = quarters;

  factory _$BasketballMatchDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$BasketballMatchDataImplFromJson(json);

  @override
  final String matchId;
  final List<QuarterScore> _quarters;
  @override
  @JsonKey()
  List<QuarterScore> get quarters {
    if (_quarters is EqualUnmodifiableListView) return _quarters;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_quarters);
  }

  @override
  @JsonKey()
  final int team1Fouls;
  @override
  @JsonKey()
  final int team2Fouls;
  @override
  @JsonKey()
  final int team1Timeouts;
  @override
  @JsonKey()
  final int team2Timeouts;
  @override
  @JsonKey()
  final int currentQuarter;
  @override
  @JsonKey()
  final int quarterElapsedSeconds;
  @override
  @JsonKey()
  final bool isPaused;
  @override
  @JsonKey()
  final int team1Total;
  @override
  @JsonKey()
  final int team2Total;

  @override
  String toString() {
    return 'BasketballMatchData(matchId: $matchId, quarters: $quarters, team1Fouls: $team1Fouls, team2Fouls: $team2Fouls, team1Timeouts: $team1Timeouts, team2Timeouts: $team2Timeouts, currentQuarter: $currentQuarter, quarterElapsedSeconds: $quarterElapsedSeconds, isPaused: $isPaused, team1Total: $team1Total, team2Total: $team2Total)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BasketballMatchDataImpl &&
            (identical(other.matchId, matchId) || other.matchId == matchId) &&
            const DeepCollectionEquality().equals(other._quarters, _quarters) &&
            (identical(other.team1Fouls, team1Fouls) ||
                other.team1Fouls == team1Fouls) &&
            (identical(other.team2Fouls, team2Fouls) ||
                other.team2Fouls == team2Fouls) &&
            (identical(other.team1Timeouts, team1Timeouts) ||
                other.team1Timeouts == team1Timeouts) &&
            (identical(other.team2Timeouts, team2Timeouts) ||
                other.team2Timeouts == team2Timeouts) &&
            (identical(other.currentQuarter, currentQuarter) ||
                other.currentQuarter == currentQuarter) &&
            (identical(other.quarterElapsedSeconds, quarterElapsedSeconds) ||
                other.quarterElapsedSeconds == quarterElapsedSeconds) &&
            (identical(other.isPaused, isPaused) ||
                other.isPaused == isPaused) &&
            (identical(other.team1Total, team1Total) ||
                other.team1Total == team1Total) &&
            (identical(other.team2Total, team2Total) ||
                other.team2Total == team2Total));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      matchId,
      const DeepCollectionEquality().hash(_quarters),
      team1Fouls,
      team2Fouls,
      team1Timeouts,
      team2Timeouts,
      currentQuarter,
      quarterElapsedSeconds,
      isPaused,
      team1Total,
      team2Total);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$BasketballMatchDataImplCopyWith<_$BasketballMatchDataImpl> get copyWith =>
      __$$BasketballMatchDataImplCopyWithImpl<_$BasketballMatchDataImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$BasketballMatchDataImplToJson(
      this,
    );
  }
}

abstract class _BasketballMatchData implements BasketballMatchData {
  const factory _BasketballMatchData(
      {required final String matchId,
      final List<QuarterScore> quarters,
      final int team1Fouls,
      final int team2Fouls,
      final int team1Timeouts,
      final int team2Timeouts,
      final int currentQuarter,
      final int quarterElapsedSeconds,
      final bool isPaused,
      final int team1Total,
      final int team2Total}) = _$BasketballMatchDataImpl;

  factory _BasketballMatchData.fromJson(Map<String, dynamic> json) =
      _$BasketballMatchDataImpl.fromJson;

  @override
  String get matchId;
  @override
  List<QuarterScore> get quarters;
  @override
  int get team1Fouls;
  @override
  int get team2Fouls;
  @override
  int get team1Timeouts;
  @override
  int get team2Timeouts;
  @override
  int get currentQuarter;
  @override
  int get quarterElapsedSeconds;
  @override
  bool get isPaused;
  @override
  int get team1Total;
  @override
  int get team2Total;
  @override
  @JsonKey(ignore: true)
  _$$BasketballMatchDataImplCopyWith<_$BasketballMatchDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
