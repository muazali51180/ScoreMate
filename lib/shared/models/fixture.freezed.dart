// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'fixture.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Fixture _$FixtureFromJson(Map<String, dynamic> json) {
  return _Fixture.fromJson(json);
}

/// @nodoc
mixin _$Fixture {
  String get id => throw _privateConstructorUsedError;
  String get tournamentId => throw _privateConstructorUsedError;
  String get team1Id => throw _privateConstructorUsedError;
  String get team2Id => throw _privateConstructorUsedError;
  String? get matchId => throw _privateConstructorUsedError;
  int get round => throw _privateConstructorUsedError;
  FixtureStatus get status => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $FixtureCopyWith<Fixture> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FixtureCopyWith<$Res> {
  factory $FixtureCopyWith(Fixture value, $Res Function(Fixture) then) =
      _$FixtureCopyWithImpl<$Res, Fixture>;
  @useResult
  $Res call(
      {String id,
      String tournamentId,
      String team1Id,
      String team2Id,
      String? matchId,
      int round,
      FixtureStatus status});
}

/// @nodoc
class _$FixtureCopyWithImpl<$Res, $Val extends Fixture>
    implements $FixtureCopyWith<$Res> {
  _$FixtureCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? tournamentId = null,
    Object? team1Id = null,
    Object? team2Id = null,
    Object? matchId = freezed,
    Object? round = null,
    Object? status = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      tournamentId: null == tournamentId
          ? _value.tournamentId
          : tournamentId // ignore: cast_nullable_to_non_nullable
              as String,
      team1Id: null == team1Id
          ? _value.team1Id
          : team1Id // ignore: cast_nullable_to_non_nullable
              as String,
      team2Id: null == team2Id
          ? _value.team2Id
          : team2Id // ignore: cast_nullable_to_non_nullable
              as String,
      matchId: freezed == matchId
          ? _value.matchId
          : matchId // ignore: cast_nullable_to_non_nullable
              as String?,
      round: null == round
          ? _value.round
          : round // ignore: cast_nullable_to_non_nullable
              as int,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as FixtureStatus,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$FixtureImplCopyWith<$Res> implements $FixtureCopyWith<$Res> {
  factory _$$FixtureImplCopyWith(
          _$FixtureImpl value, $Res Function(_$FixtureImpl) then) =
      __$$FixtureImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String tournamentId,
      String team1Id,
      String team2Id,
      String? matchId,
      int round,
      FixtureStatus status});
}

/// @nodoc
class __$$FixtureImplCopyWithImpl<$Res>
    extends _$FixtureCopyWithImpl<$Res, _$FixtureImpl>
    implements _$$FixtureImplCopyWith<$Res> {
  __$$FixtureImplCopyWithImpl(
      _$FixtureImpl _value, $Res Function(_$FixtureImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? tournamentId = null,
    Object? team1Id = null,
    Object? team2Id = null,
    Object? matchId = freezed,
    Object? round = null,
    Object? status = null,
  }) {
    return _then(_$FixtureImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      tournamentId: null == tournamentId
          ? _value.tournamentId
          : tournamentId // ignore: cast_nullable_to_non_nullable
              as String,
      team1Id: null == team1Id
          ? _value.team1Id
          : team1Id // ignore: cast_nullable_to_non_nullable
              as String,
      team2Id: null == team2Id
          ? _value.team2Id
          : team2Id // ignore: cast_nullable_to_non_nullable
              as String,
      matchId: freezed == matchId
          ? _value.matchId
          : matchId // ignore: cast_nullable_to_non_nullable
              as String?,
      round: null == round
          ? _value.round
          : round // ignore: cast_nullable_to_non_nullable
              as int,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as FixtureStatus,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$FixtureImpl implements _Fixture {
  const _$FixtureImpl(
      {required this.id,
      required this.tournamentId,
      required this.team1Id,
      required this.team2Id,
      this.matchId,
      required this.round,
      this.status = FixtureStatus.scheduled});

  factory _$FixtureImpl.fromJson(Map<String, dynamic> json) =>
      _$$FixtureImplFromJson(json);

  @override
  final String id;
  @override
  final String tournamentId;
  @override
  final String team1Id;
  @override
  final String team2Id;
  @override
  final String? matchId;
  @override
  final int round;
  @override
  @JsonKey()
  final FixtureStatus status;

  @override
  String toString() {
    return 'Fixture(id: $id, tournamentId: $tournamentId, team1Id: $team1Id, team2Id: $team2Id, matchId: $matchId, round: $round, status: $status)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FixtureImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.tournamentId, tournamentId) ||
                other.tournamentId == tournamentId) &&
            (identical(other.team1Id, team1Id) || other.team1Id == team1Id) &&
            (identical(other.team2Id, team2Id) || other.team2Id == team2Id) &&
            (identical(other.matchId, matchId) || other.matchId == matchId) &&
            (identical(other.round, round) || other.round == round) &&
            (identical(other.status, status) || other.status == status));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, id, tournamentId, team1Id, team2Id, matchId, round, status);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$FixtureImplCopyWith<_$FixtureImpl> get copyWith =>
      __$$FixtureImplCopyWithImpl<_$FixtureImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$FixtureImplToJson(
      this,
    );
  }
}

abstract class _Fixture implements Fixture {
  const factory _Fixture(
      {required final String id,
      required final String tournamentId,
      required final String team1Id,
      required final String team2Id,
      final String? matchId,
      required final int round,
      final FixtureStatus status}) = _$FixtureImpl;

  factory _Fixture.fromJson(Map<String, dynamic> json) = _$FixtureImpl.fromJson;

  @override
  String get id;
  @override
  String get tournamentId;
  @override
  String get team1Id;
  @override
  String get team2Id;
  @override
  String? get matchId;
  @override
  int get round;
  @override
  FixtureStatus get status;
  @override
  @JsonKey(ignore: true)
  _$$FixtureImplCopyWith<_$FixtureImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
