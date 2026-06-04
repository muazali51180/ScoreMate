// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'tournament.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Tournament _$TournamentFromJson(Map<String, dynamic> json) {
  return _Tournament.fromJson(json);
}

/// @nodoc
mixin _$Tournament {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  SportType get sport => throw _privateConstructorUsedError;
  TournamentFormat get format => throw _privateConstructorUsedError;
  TournamentStatus get status => throw _privateConstructorUsedError;
  List<String> get teams => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  int get pointsPerWin => throw _privateConstructorUsedError;
  int get pointsPerDraw => throw _privateConstructorUsedError;
  int get pointsPerLoss => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $TournamentCopyWith<Tournament> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TournamentCopyWith<$Res> {
  factory $TournamentCopyWith(
          Tournament value, $Res Function(Tournament) then) =
      _$TournamentCopyWithImpl<$Res, Tournament>;
  @useResult
  $Res call(
      {String id,
      String name,
      SportType sport,
      TournamentFormat format,
      TournamentStatus status,
      List<String> teams,
      DateTime createdAt,
      int pointsPerWin,
      int pointsPerDraw,
      int pointsPerLoss});
}

/// @nodoc
class _$TournamentCopyWithImpl<$Res, $Val extends Tournament>
    implements $TournamentCopyWith<$Res> {
  _$TournamentCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? sport = null,
    Object? format = null,
    Object? status = null,
    Object? teams = null,
    Object? createdAt = null,
    Object? pointsPerWin = null,
    Object? pointsPerDraw = null,
    Object? pointsPerLoss = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      sport: null == sport
          ? _value.sport
          : sport // ignore: cast_nullable_to_non_nullable
              as SportType,
      format: null == format
          ? _value.format
          : format // ignore: cast_nullable_to_non_nullable
              as TournamentFormat,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as TournamentStatus,
      teams: null == teams
          ? _value.teams
          : teams // ignore: cast_nullable_to_non_nullable
              as List<String>,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      pointsPerWin: null == pointsPerWin
          ? _value.pointsPerWin
          : pointsPerWin // ignore: cast_nullable_to_non_nullable
              as int,
      pointsPerDraw: null == pointsPerDraw
          ? _value.pointsPerDraw
          : pointsPerDraw // ignore: cast_nullable_to_non_nullable
              as int,
      pointsPerLoss: null == pointsPerLoss
          ? _value.pointsPerLoss
          : pointsPerLoss // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TournamentImplCopyWith<$Res>
    implements $TournamentCopyWith<$Res> {
  factory _$$TournamentImplCopyWith(
          _$TournamentImpl value, $Res Function(_$TournamentImpl) then) =
      __$$TournamentImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String name,
      SportType sport,
      TournamentFormat format,
      TournamentStatus status,
      List<String> teams,
      DateTime createdAt,
      int pointsPerWin,
      int pointsPerDraw,
      int pointsPerLoss});
}

/// @nodoc
class __$$TournamentImplCopyWithImpl<$Res>
    extends _$TournamentCopyWithImpl<$Res, _$TournamentImpl>
    implements _$$TournamentImplCopyWith<$Res> {
  __$$TournamentImplCopyWithImpl(
      _$TournamentImpl _value, $Res Function(_$TournamentImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? sport = null,
    Object? format = null,
    Object? status = null,
    Object? teams = null,
    Object? createdAt = null,
    Object? pointsPerWin = null,
    Object? pointsPerDraw = null,
    Object? pointsPerLoss = null,
  }) {
    return _then(_$TournamentImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      sport: null == sport
          ? _value.sport
          : sport // ignore: cast_nullable_to_non_nullable
              as SportType,
      format: null == format
          ? _value.format
          : format // ignore: cast_nullable_to_non_nullable
              as TournamentFormat,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as TournamentStatus,
      teams: null == teams
          ? _value._teams
          : teams // ignore: cast_nullable_to_non_nullable
              as List<String>,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      pointsPerWin: null == pointsPerWin
          ? _value.pointsPerWin
          : pointsPerWin // ignore: cast_nullable_to_non_nullable
              as int,
      pointsPerDraw: null == pointsPerDraw
          ? _value.pointsPerDraw
          : pointsPerDraw // ignore: cast_nullable_to_non_nullable
              as int,
      pointsPerLoss: null == pointsPerLoss
          ? _value.pointsPerLoss
          : pointsPerLoss // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TournamentImpl implements _Tournament {
  const _$TournamentImpl(
      {required this.id,
      required this.name,
      required this.sport,
      required this.format,
      this.status = TournamentStatus.active,
      final List<String> teams = const [],
      required this.createdAt,
      this.pointsPerWin = 2,
      this.pointsPerDraw = 1,
      this.pointsPerLoss = 0})
      : _teams = teams;

  factory _$TournamentImpl.fromJson(Map<String, dynamic> json) =>
      _$$TournamentImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final SportType sport;
  @override
  final TournamentFormat format;
  @override
  @JsonKey()
  final TournamentStatus status;
  final List<String> _teams;
  @override
  @JsonKey()
  List<String> get teams {
    if (_teams is EqualUnmodifiableListView) return _teams;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_teams);
  }

  @override
  final DateTime createdAt;
  @override
  @JsonKey()
  final int pointsPerWin;
  @override
  @JsonKey()
  final int pointsPerDraw;
  @override
  @JsonKey()
  final int pointsPerLoss;

  @override
  String toString() {
    return 'Tournament(id: $id, name: $name, sport: $sport, format: $format, status: $status, teams: $teams, createdAt: $createdAt, pointsPerWin: $pointsPerWin, pointsPerDraw: $pointsPerDraw, pointsPerLoss: $pointsPerLoss)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TournamentImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.sport, sport) || other.sport == sport) &&
            (identical(other.format, format) || other.format == format) &&
            (identical(other.status, status) || other.status == status) &&
            const DeepCollectionEquality().equals(other._teams, _teams) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.pointsPerWin, pointsPerWin) ||
                other.pointsPerWin == pointsPerWin) &&
            (identical(other.pointsPerDraw, pointsPerDraw) ||
                other.pointsPerDraw == pointsPerDraw) &&
            (identical(other.pointsPerLoss, pointsPerLoss) ||
                other.pointsPerLoss == pointsPerLoss));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      name,
      sport,
      format,
      status,
      const DeepCollectionEquality().hash(_teams),
      createdAt,
      pointsPerWin,
      pointsPerDraw,
      pointsPerLoss);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$TournamentImplCopyWith<_$TournamentImpl> get copyWith =>
      __$$TournamentImplCopyWithImpl<_$TournamentImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TournamentImplToJson(
      this,
    );
  }
}

abstract class _Tournament implements Tournament {
  const factory _Tournament(
      {required final String id,
      required final String name,
      required final SportType sport,
      required final TournamentFormat format,
      final TournamentStatus status,
      final List<String> teams,
      required final DateTime createdAt,
      final int pointsPerWin,
      final int pointsPerDraw,
      final int pointsPerLoss}) = _$TournamentImpl;

  factory _Tournament.fromJson(Map<String, dynamic> json) =
      _$TournamentImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  SportType get sport;
  @override
  TournamentFormat get format;
  @override
  TournamentStatus get status;
  @override
  List<String> get teams;
  @override
  DateTime get createdAt;
  @override
  int get pointsPerWin;
  @override
  int get pointsPerDraw;
  @override
  int get pointsPerLoss;
  @override
  @JsonKey(ignore: true)
  _$$TournamentImplCopyWith<_$TournamentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
