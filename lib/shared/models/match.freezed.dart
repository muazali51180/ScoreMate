// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'match.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

GameMatch _$GameMatchFromJson(Map<String, dynamic> json) {
  return _GameMatch.fromJson(json);
}

/// @nodoc
mixin _$GameMatch {
  String get id => throw _privateConstructorUsedError;
  SportType get sport => throw _privateConstructorUsedError;
  MatchFormat get format => throw _privateConstructorUsedError;
  String get team1Id => throw _privateConstructorUsedError;
  String get team2Id => throw _privateConstructorUsedError;
  MatchStatus get status => throw _privateConstructorUsedError;
  String? get winnerId => throw _privateConstructorUsedError;
  String? get tossWinnerId => throw _privateConstructorUsedError;
  TossDecision? get tossDec => throw _privateConstructorUsedError;
  DateTime? get startedAt => throw _privateConstructorUsedError;
  DateTime? get completedAt => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;
  int? get customOvers => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $GameMatchCopyWith<GameMatch> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GameMatchCopyWith<$Res> {
  factory $GameMatchCopyWith(GameMatch value, $Res Function(GameMatch) then) =
      _$GameMatchCopyWithImpl<$Res, GameMatch>;
  @useResult
  $Res call(
      {String id,
      SportType sport,
      MatchFormat format,
      String team1Id,
      String team2Id,
      MatchStatus status,
      String? winnerId,
      String? tossWinnerId,
      TossDecision? tossDec,
      DateTime? startedAt,
      DateTime? completedAt,
      String? notes,
      int? customOvers});
}

/// @nodoc
class _$GameMatchCopyWithImpl<$Res, $Val extends GameMatch>
    implements $GameMatchCopyWith<$Res> {
  _$GameMatchCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? sport = null,
    Object? format = null,
    Object? team1Id = null,
    Object? team2Id = null,
    Object? status = null,
    Object? winnerId = freezed,
    Object? tossWinnerId = freezed,
    Object? tossDec = freezed,
    Object? startedAt = freezed,
    Object? completedAt = freezed,
    Object? notes = freezed,
    Object? customOvers = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      sport: null == sport
          ? _value.sport
          : sport // ignore: cast_nullable_to_non_nullable
              as SportType,
      format: null == format
          ? _value.format
          : format // ignore: cast_nullable_to_non_nullable
              as MatchFormat,
      team1Id: null == team1Id
          ? _value.team1Id
          : team1Id // ignore: cast_nullable_to_non_nullable
              as String,
      team2Id: null == team2Id
          ? _value.team2Id
          : team2Id // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as MatchStatus,
      winnerId: freezed == winnerId
          ? _value.winnerId
          : winnerId // ignore: cast_nullable_to_non_nullable
              as String?,
      tossWinnerId: freezed == tossWinnerId
          ? _value.tossWinnerId
          : tossWinnerId // ignore: cast_nullable_to_non_nullable
              as String?,
      tossDec: freezed == tossDec
          ? _value.tossDec
          : tossDec // ignore: cast_nullable_to_non_nullable
              as TossDecision?,
      startedAt: freezed == startedAt
          ? _value.startedAt
          : startedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      completedAt: freezed == completedAt
          ? _value.completedAt
          : completedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      customOvers: freezed == customOvers
          ? _value.customOvers
          : customOvers // ignore: cast_nullable_to_non_nullable
              as int?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$GameMatchImplCopyWith<$Res>
    implements $GameMatchCopyWith<$Res> {
  factory _$$GameMatchImplCopyWith(
          _$GameMatchImpl value, $Res Function(_$GameMatchImpl) then) =
      __$$GameMatchImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      SportType sport,
      MatchFormat format,
      String team1Id,
      String team2Id,
      MatchStatus status,
      String? winnerId,
      String? tossWinnerId,
      TossDecision? tossDec,
      DateTime? startedAt,
      DateTime? completedAt,
      String? notes,
      int? customOvers});
}

/// @nodoc
class __$$GameMatchImplCopyWithImpl<$Res>
    extends _$GameMatchCopyWithImpl<$Res, _$GameMatchImpl>
    implements _$$GameMatchImplCopyWith<$Res> {
  __$$GameMatchImplCopyWithImpl(
      _$GameMatchImpl _value, $Res Function(_$GameMatchImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? sport = null,
    Object? format = null,
    Object? team1Id = null,
    Object? team2Id = null,
    Object? status = null,
    Object? winnerId = freezed,
    Object? tossWinnerId = freezed,
    Object? tossDec = freezed,
    Object? startedAt = freezed,
    Object? completedAt = freezed,
    Object? notes = freezed,
    Object? customOvers = freezed,
  }) {
    return _then(_$GameMatchImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      sport: null == sport
          ? _value.sport
          : sport // ignore: cast_nullable_to_non_nullable
              as SportType,
      format: null == format
          ? _value.format
          : format // ignore: cast_nullable_to_non_nullable
              as MatchFormat,
      team1Id: null == team1Id
          ? _value.team1Id
          : team1Id // ignore: cast_nullable_to_non_nullable
              as String,
      team2Id: null == team2Id
          ? _value.team2Id
          : team2Id // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as MatchStatus,
      winnerId: freezed == winnerId
          ? _value.winnerId
          : winnerId // ignore: cast_nullable_to_non_nullable
              as String?,
      tossWinnerId: freezed == tossWinnerId
          ? _value.tossWinnerId
          : tossWinnerId // ignore: cast_nullable_to_non_nullable
              as String?,
      tossDec: freezed == tossDec
          ? _value.tossDec
          : tossDec // ignore: cast_nullable_to_non_nullable
              as TossDecision?,
      startedAt: freezed == startedAt
          ? _value.startedAt
          : startedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      completedAt: freezed == completedAt
          ? _value.completedAt
          : completedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      customOvers: freezed == customOvers
          ? _value.customOvers
          : customOvers // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$GameMatchImpl implements _GameMatch {
  const _$GameMatchImpl(
      {required this.id,
      required this.sport,
      required this.format,
      required this.team1Id,
      required this.team2Id,
      this.status = MatchStatus.setup,
      this.winnerId,
      this.tossWinnerId,
      this.tossDec,
      this.startedAt,
      this.completedAt,
      this.notes,
      this.customOvers});

  factory _$GameMatchImpl.fromJson(Map<String, dynamic> json) =>
      _$$GameMatchImplFromJson(json);

  @override
  final String id;
  @override
  final SportType sport;
  @override
  final MatchFormat format;
  @override
  final String team1Id;
  @override
  final String team2Id;
  @override
  @JsonKey()
  final MatchStatus status;
  @override
  final String? winnerId;
  @override
  final String? tossWinnerId;
  @override
  final TossDecision? tossDec;
  @override
  final DateTime? startedAt;
  @override
  final DateTime? completedAt;
  @override
  final String? notes;
  @override
  final int? customOvers;

  @override
  String toString() {
    return 'GameMatch(id: $id, sport: $sport, format: $format, team1Id: $team1Id, team2Id: $team2Id, status: $status, winnerId: $winnerId, tossWinnerId: $tossWinnerId, tossDec: $tossDec, startedAt: $startedAt, completedAt: $completedAt, notes: $notes, customOvers: $customOvers)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GameMatchImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.sport, sport) || other.sport == sport) &&
            (identical(other.format, format) || other.format == format) &&
            (identical(other.team1Id, team1Id) || other.team1Id == team1Id) &&
            (identical(other.team2Id, team2Id) || other.team2Id == team2Id) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.winnerId, winnerId) ||
                other.winnerId == winnerId) &&
            (identical(other.tossWinnerId, tossWinnerId) ||
                other.tossWinnerId == tossWinnerId) &&
            (identical(other.tossDec, tossDec) || other.tossDec == tossDec) &&
            (identical(other.startedAt, startedAt) ||
                other.startedAt == startedAt) &&
            (identical(other.completedAt, completedAt) ||
                other.completedAt == completedAt) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.customOvers, customOvers) ||
                other.customOvers == customOvers));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      sport,
      format,
      team1Id,
      team2Id,
      status,
      winnerId,
      tossWinnerId,
      tossDec,
      startedAt,
      completedAt,
      notes,
      customOvers);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$GameMatchImplCopyWith<_$GameMatchImpl> get copyWith =>
      __$$GameMatchImplCopyWithImpl<_$GameMatchImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GameMatchImplToJson(
      this,
    );
  }
}

abstract class _GameMatch implements GameMatch {
  const factory _GameMatch(
      {required final String id,
      required final SportType sport,
      required final MatchFormat format,
      required final String team1Id,
      required final String team2Id,
      final MatchStatus status,
      final String? winnerId,
      final String? tossWinnerId,
      final TossDecision? tossDec,
      final DateTime? startedAt,
      final DateTime? completedAt,
      final String? notes,
      final int? customOvers}) = _$GameMatchImpl;

  factory _GameMatch.fromJson(Map<String, dynamic> json) =
      _$GameMatchImpl.fromJson;

  @override
  String get id;
  @override
  SportType get sport;
  @override
  MatchFormat get format;
  @override
  String get team1Id;
  @override
  String get team2Id;
  @override
  MatchStatus get status;
  @override
  String? get winnerId;
  @override
  String? get tossWinnerId;
  @override
  TossDecision? get tossDec;
  @override
  DateTime? get startedAt;
  @override
  DateTime? get completedAt;
  @override
  String? get notes;
  @override
  int? get customOvers;
  @override
  @JsonKey(ignore: true)
  _$$GameMatchImplCopyWith<_$GameMatchImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
