// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cricket_innings.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Partnership _$PartnershipFromJson(Map<String, dynamic> json) {
  return _Partnership.fromJson(json);
}

/// @nodoc
mixin _$Partnership {
  String get batsman1Id => throw _privateConstructorUsedError;
  String get batsman2Id => throw _privateConstructorUsedError;
  int get runs => throw _privateConstructorUsedError;
  int get balls => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PartnershipCopyWith<Partnership> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PartnershipCopyWith<$Res> {
  factory $PartnershipCopyWith(
          Partnership value, $Res Function(Partnership) then) =
      _$PartnershipCopyWithImpl<$Res, Partnership>;
  @useResult
  $Res call({String batsman1Id, String batsman2Id, int runs, int balls});
}

/// @nodoc
class _$PartnershipCopyWithImpl<$Res, $Val extends Partnership>
    implements $PartnershipCopyWith<$Res> {
  _$PartnershipCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? batsman1Id = null,
    Object? batsman2Id = null,
    Object? runs = null,
    Object? balls = null,
  }) {
    return _then(_value.copyWith(
      batsman1Id: null == batsman1Id
          ? _value.batsman1Id
          : batsman1Id // ignore: cast_nullable_to_non_nullable
              as String,
      batsman2Id: null == batsman2Id
          ? _value.batsman2Id
          : batsman2Id // ignore: cast_nullable_to_non_nullable
              as String,
      runs: null == runs
          ? _value.runs
          : runs // ignore: cast_nullable_to_non_nullable
              as int,
      balls: null == balls
          ? _value.balls
          : balls // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PartnershipImplCopyWith<$Res>
    implements $PartnershipCopyWith<$Res> {
  factory _$$PartnershipImplCopyWith(
          _$PartnershipImpl value, $Res Function(_$PartnershipImpl) then) =
      __$$PartnershipImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String batsman1Id, String batsman2Id, int runs, int balls});
}

/// @nodoc
class __$$PartnershipImplCopyWithImpl<$Res>
    extends _$PartnershipCopyWithImpl<$Res, _$PartnershipImpl>
    implements _$$PartnershipImplCopyWith<$Res> {
  __$$PartnershipImplCopyWithImpl(
      _$PartnershipImpl _value, $Res Function(_$PartnershipImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? batsman1Id = null,
    Object? batsman2Id = null,
    Object? runs = null,
    Object? balls = null,
  }) {
    return _then(_$PartnershipImpl(
      batsman1Id: null == batsman1Id
          ? _value.batsman1Id
          : batsman1Id // ignore: cast_nullable_to_non_nullable
              as String,
      batsman2Id: null == batsman2Id
          ? _value.batsman2Id
          : batsman2Id // ignore: cast_nullable_to_non_nullable
              as String,
      runs: null == runs
          ? _value.runs
          : runs // ignore: cast_nullable_to_non_nullable
              as int,
      balls: null == balls
          ? _value.balls
          : balls // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PartnershipImpl implements _Partnership {
  const _$PartnershipImpl(
      {required this.batsman1Id,
      required this.batsman2Id,
      this.runs = 0,
      this.balls = 0});

  factory _$PartnershipImpl.fromJson(Map<String, dynamic> json) =>
      _$$PartnershipImplFromJson(json);

  @override
  final String batsman1Id;
  @override
  final String batsman2Id;
  @override
  @JsonKey()
  final int runs;
  @override
  @JsonKey()
  final int balls;

  @override
  String toString() {
    return 'Partnership(batsman1Id: $batsman1Id, batsman2Id: $batsman2Id, runs: $runs, balls: $balls)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PartnershipImpl &&
            (identical(other.batsman1Id, batsman1Id) ||
                other.batsman1Id == batsman1Id) &&
            (identical(other.batsman2Id, batsman2Id) ||
                other.batsman2Id == batsman2Id) &&
            (identical(other.runs, runs) || other.runs == runs) &&
            (identical(other.balls, balls) || other.balls == balls));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, batsman1Id, batsman2Id, runs, balls);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PartnershipImplCopyWith<_$PartnershipImpl> get copyWith =>
      __$$PartnershipImplCopyWithImpl<_$PartnershipImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PartnershipImplToJson(
      this,
    );
  }
}

abstract class _Partnership implements Partnership {
  const factory _Partnership(
      {required final String batsman1Id,
      required final String batsman2Id,
      final int runs,
      final int balls}) = _$PartnershipImpl;

  factory _Partnership.fromJson(Map<String, dynamic> json) =
      _$PartnershipImpl.fromJson;

  @override
  String get batsman1Id;
  @override
  String get batsman2Id;
  @override
  int get runs;
  @override
  int get balls;
  @override
  @JsonKey(ignore: true)
  _$$PartnershipImplCopyWith<_$PartnershipImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

FallOfWicket _$FallOfWicketFromJson(Map<String, dynamic> json) {
  return _FallOfWicket.fromJson(json);
}

/// @nodoc
mixin _$FallOfWicket {
  int get wicketNumber => throw _privateConstructorUsedError;
  int get runsAtFall => throw _privateConstructorUsedError;
  String get batsmanId => throw _privateConstructorUsedError;
  double get oversAtFall => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $FallOfWicketCopyWith<FallOfWicket> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FallOfWicketCopyWith<$Res> {
  factory $FallOfWicketCopyWith(
          FallOfWicket value, $Res Function(FallOfWicket) then) =
      _$FallOfWicketCopyWithImpl<$Res, FallOfWicket>;
  @useResult
  $Res call(
      {int wicketNumber, int runsAtFall, String batsmanId, double oversAtFall});
}

/// @nodoc
class _$FallOfWicketCopyWithImpl<$Res, $Val extends FallOfWicket>
    implements $FallOfWicketCopyWith<$Res> {
  _$FallOfWicketCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? wicketNumber = null,
    Object? runsAtFall = null,
    Object? batsmanId = null,
    Object? oversAtFall = null,
  }) {
    return _then(_value.copyWith(
      wicketNumber: null == wicketNumber
          ? _value.wicketNumber
          : wicketNumber // ignore: cast_nullable_to_non_nullable
              as int,
      runsAtFall: null == runsAtFall
          ? _value.runsAtFall
          : runsAtFall // ignore: cast_nullable_to_non_nullable
              as int,
      batsmanId: null == batsmanId
          ? _value.batsmanId
          : batsmanId // ignore: cast_nullable_to_non_nullable
              as String,
      oversAtFall: null == oversAtFall
          ? _value.oversAtFall
          : oversAtFall // ignore: cast_nullable_to_non_nullable
              as double,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$FallOfWicketImplCopyWith<$Res>
    implements $FallOfWicketCopyWith<$Res> {
  factory _$$FallOfWicketImplCopyWith(
          _$FallOfWicketImpl value, $Res Function(_$FallOfWicketImpl) then) =
      __$$FallOfWicketImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int wicketNumber, int runsAtFall, String batsmanId, double oversAtFall});
}

/// @nodoc
class __$$FallOfWicketImplCopyWithImpl<$Res>
    extends _$FallOfWicketCopyWithImpl<$Res, _$FallOfWicketImpl>
    implements _$$FallOfWicketImplCopyWith<$Res> {
  __$$FallOfWicketImplCopyWithImpl(
      _$FallOfWicketImpl _value, $Res Function(_$FallOfWicketImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? wicketNumber = null,
    Object? runsAtFall = null,
    Object? batsmanId = null,
    Object? oversAtFall = null,
  }) {
    return _then(_$FallOfWicketImpl(
      wicketNumber: null == wicketNumber
          ? _value.wicketNumber
          : wicketNumber // ignore: cast_nullable_to_non_nullable
              as int,
      runsAtFall: null == runsAtFall
          ? _value.runsAtFall
          : runsAtFall // ignore: cast_nullable_to_non_nullable
              as int,
      batsmanId: null == batsmanId
          ? _value.batsmanId
          : batsmanId // ignore: cast_nullable_to_non_nullable
              as String,
      oversAtFall: null == oversAtFall
          ? _value.oversAtFall
          : oversAtFall // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$FallOfWicketImpl implements _FallOfWicket {
  const _$FallOfWicketImpl(
      {required this.wicketNumber,
      required this.runsAtFall,
      required this.batsmanId,
      required this.oversAtFall});

  factory _$FallOfWicketImpl.fromJson(Map<String, dynamic> json) =>
      _$$FallOfWicketImplFromJson(json);

  @override
  final int wicketNumber;
  @override
  final int runsAtFall;
  @override
  final String batsmanId;
  @override
  final double oversAtFall;

  @override
  String toString() {
    return 'FallOfWicket(wicketNumber: $wicketNumber, runsAtFall: $runsAtFall, batsmanId: $batsmanId, oversAtFall: $oversAtFall)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FallOfWicketImpl &&
            (identical(other.wicketNumber, wicketNumber) ||
                other.wicketNumber == wicketNumber) &&
            (identical(other.runsAtFall, runsAtFall) ||
                other.runsAtFall == runsAtFall) &&
            (identical(other.batsmanId, batsmanId) ||
                other.batsmanId == batsmanId) &&
            (identical(other.oversAtFall, oversAtFall) ||
                other.oversAtFall == oversAtFall));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, wicketNumber, runsAtFall, batsmanId, oversAtFall);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$FallOfWicketImplCopyWith<_$FallOfWicketImpl> get copyWith =>
      __$$FallOfWicketImplCopyWithImpl<_$FallOfWicketImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$FallOfWicketImplToJson(
      this,
    );
  }
}

abstract class _FallOfWicket implements FallOfWicket {
  const factory _FallOfWicket(
      {required final int wicketNumber,
      required final int runsAtFall,
      required final String batsmanId,
      required final double oversAtFall}) = _$FallOfWicketImpl;

  factory _FallOfWicket.fromJson(Map<String, dynamic> json) =
      _$FallOfWicketImpl.fromJson;

  @override
  int get wicketNumber;
  @override
  int get runsAtFall;
  @override
  String get batsmanId;
  @override
  double get oversAtFall;
  @override
  @JsonKey(ignore: true)
  _$$FallOfWicketImplCopyWith<_$FallOfWicketImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CricketInnings _$CricketInningsFromJson(Map<String, dynamic> json) {
  return _CricketInnings.fromJson(json);
}

/// @nodoc
mixin _$CricketInnings {
  String get id => throw _privateConstructorUsedError;
  String get matchId => throw _privateConstructorUsedError;
  String get battingTeamId => throw _privateConstructorUsedError;
  int get inningsNumber => throw _privateConstructorUsedError;
  int get totalRuns => throw _privateConstructorUsedError;
  int get wickets => throw _privateConstructorUsedError;
  int get overs => throw _privateConstructorUsedError;
  int get balls => throw _privateConstructorUsedError;
  CricketExtras get extras => throw _privateConstructorUsedError;
  List<Partnership> get partnerships => throw _privateConstructorUsedError;
  List<FallOfWicket> get fallOfWickets => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CricketInningsCopyWith<CricketInnings> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CricketInningsCopyWith<$Res> {
  factory $CricketInningsCopyWith(
          CricketInnings value, $Res Function(CricketInnings) then) =
      _$CricketInningsCopyWithImpl<$Res, CricketInnings>;
  @useResult
  $Res call(
      {String id,
      String matchId,
      String battingTeamId,
      int inningsNumber,
      int totalRuns,
      int wickets,
      int overs,
      int balls,
      CricketExtras extras,
      List<Partnership> partnerships,
      List<FallOfWicket> fallOfWickets});

  $CricketExtrasCopyWith<$Res> get extras;
}

/// @nodoc
class _$CricketInningsCopyWithImpl<$Res, $Val extends CricketInnings>
    implements $CricketInningsCopyWith<$Res> {
  _$CricketInningsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? matchId = null,
    Object? battingTeamId = null,
    Object? inningsNumber = null,
    Object? totalRuns = null,
    Object? wickets = null,
    Object? overs = null,
    Object? balls = null,
    Object? extras = null,
    Object? partnerships = null,
    Object? fallOfWickets = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      matchId: null == matchId
          ? _value.matchId
          : matchId // ignore: cast_nullable_to_non_nullable
              as String,
      battingTeamId: null == battingTeamId
          ? _value.battingTeamId
          : battingTeamId // ignore: cast_nullable_to_non_nullable
              as String,
      inningsNumber: null == inningsNumber
          ? _value.inningsNumber
          : inningsNumber // ignore: cast_nullable_to_non_nullable
              as int,
      totalRuns: null == totalRuns
          ? _value.totalRuns
          : totalRuns // ignore: cast_nullable_to_non_nullable
              as int,
      wickets: null == wickets
          ? _value.wickets
          : wickets // ignore: cast_nullable_to_non_nullable
              as int,
      overs: null == overs
          ? _value.overs
          : overs // ignore: cast_nullable_to_non_nullable
              as int,
      balls: null == balls
          ? _value.balls
          : balls // ignore: cast_nullable_to_non_nullable
              as int,
      extras: null == extras
          ? _value.extras
          : extras // ignore: cast_nullable_to_non_nullable
              as CricketExtras,
      partnerships: null == partnerships
          ? _value.partnerships
          : partnerships // ignore: cast_nullable_to_non_nullable
              as List<Partnership>,
      fallOfWickets: null == fallOfWickets
          ? _value.fallOfWickets
          : fallOfWickets // ignore: cast_nullable_to_non_nullable
              as List<FallOfWicket>,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $CricketExtrasCopyWith<$Res> get extras {
    return $CricketExtrasCopyWith<$Res>(_value.extras, (value) {
      return _then(_value.copyWith(extras: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$CricketInningsImplCopyWith<$Res>
    implements $CricketInningsCopyWith<$Res> {
  factory _$$CricketInningsImplCopyWith(_$CricketInningsImpl value,
          $Res Function(_$CricketInningsImpl) then) =
      __$$CricketInningsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String matchId,
      String battingTeamId,
      int inningsNumber,
      int totalRuns,
      int wickets,
      int overs,
      int balls,
      CricketExtras extras,
      List<Partnership> partnerships,
      List<FallOfWicket> fallOfWickets});

  @override
  $CricketExtrasCopyWith<$Res> get extras;
}

/// @nodoc
class __$$CricketInningsImplCopyWithImpl<$Res>
    extends _$CricketInningsCopyWithImpl<$Res, _$CricketInningsImpl>
    implements _$$CricketInningsImplCopyWith<$Res> {
  __$$CricketInningsImplCopyWithImpl(
      _$CricketInningsImpl _value, $Res Function(_$CricketInningsImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? matchId = null,
    Object? battingTeamId = null,
    Object? inningsNumber = null,
    Object? totalRuns = null,
    Object? wickets = null,
    Object? overs = null,
    Object? balls = null,
    Object? extras = null,
    Object? partnerships = null,
    Object? fallOfWickets = null,
  }) {
    return _then(_$CricketInningsImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      matchId: null == matchId
          ? _value.matchId
          : matchId // ignore: cast_nullable_to_non_nullable
              as String,
      battingTeamId: null == battingTeamId
          ? _value.battingTeamId
          : battingTeamId // ignore: cast_nullable_to_non_nullable
              as String,
      inningsNumber: null == inningsNumber
          ? _value.inningsNumber
          : inningsNumber // ignore: cast_nullable_to_non_nullable
              as int,
      totalRuns: null == totalRuns
          ? _value.totalRuns
          : totalRuns // ignore: cast_nullable_to_non_nullable
              as int,
      wickets: null == wickets
          ? _value.wickets
          : wickets // ignore: cast_nullable_to_non_nullable
              as int,
      overs: null == overs
          ? _value.overs
          : overs // ignore: cast_nullable_to_non_nullable
              as int,
      balls: null == balls
          ? _value.balls
          : balls // ignore: cast_nullable_to_non_nullable
              as int,
      extras: null == extras
          ? _value.extras
          : extras // ignore: cast_nullable_to_non_nullable
              as CricketExtras,
      partnerships: null == partnerships
          ? _value._partnerships
          : partnerships // ignore: cast_nullable_to_non_nullable
              as List<Partnership>,
      fallOfWickets: null == fallOfWickets
          ? _value._fallOfWickets
          : fallOfWickets // ignore: cast_nullable_to_non_nullable
              as List<FallOfWicket>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CricketInningsImpl implements _CricketInnings {
  const _$CricketInningsImpl(
      {required this.id,
      required this.matchId,
      required this.battingTeamId,
      required this.inningsNumber,
      this.totalRuns = 0,
      this.wickets = 0,
      this.overs = 0,
      this.balls = 0,
      this.extras = const CricketExtras(),
      final List<Partnership> partnerships = const [],
      final List<FallOfWicket> fallOfWickets = const []})
      : _partnerships = partnerships,
        _fallOfWickets = fallOfWickets;

  factory _$CricketInningsImpl.fromJson(Map<String, dynamic> json) =>
      _$$CricketInningsImplFromJson(json);

  @override
  final String id;
  @override
  final String matchId;
  @override
  final String battingTeamId;
  @override
  final int inningsNumber;
  @override
  @JsonKey()
  final int totalRuns;
  @override
  @JsonKey()
  final int wickets;
  @override
  @JsonKey()
  final int overs;
  @override
  @JsonKey()
  final int balls;
  @override
  @JsonKey()
  final CricketExtras extras;
  final List<Partnership> _partnerships;
  @override
  @JsonKey()
  List<Partnership> get partnerships {
    if (_partnerships is EqualUnmodifiableListView) return _partnerships;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_partnerships);
  }

  final List<FallOfWicket> _fallOfWickets;
  @override
  @JsonKey()
  List<FallOfWicket> get fallOfWickets {
    if (_fallOfWickets is EqualUnmodifiableListView) return _fallOfWickets;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_fallOfWickets);
  }

  @override
  String toString() {
    return 'CricketInnings(id: $id, matchId: $matchId, battingTeamId: $battingTeamId, inningsNumber: $inningsNumber, totalRuns: $totalRuns, wickets: $wickets, overs: $overs, balls: $balls, extras: $extras, partnerships: $partnerships, fallOfWickets: $fallOfWickets)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CricketInningsImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.matchId, matchId) || other.matchId == matchId) &&
            (identical(other.battingTeamId, battingTeamId) ||
                other.battingTeamId == battingTeamId) &&
            (identical(other.inningsNumber, inningsNumber) ||
                other.inningsNumber == inningsNumber) &&
            (identical(other.totalRuns, totalRuns) ||
                other.totalRuns == totalRuns) &&
            (identical(other.wickets, wickets) || other.wickets == wickets) &&
            (identical(other.overs, overs) || other.overs == overs) &&
            (identical(other.balls, balls) || other.balls == balls) &&
            (identical(other.extras, extras) || other.extras == extras) &&
            const DeepCollectionEquality()
                .equals(other._partnerships, _partnerships) &&
            const DeepCollectionEquality()
                .equals(other._fallOfWickets, _fallOfWickets));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      matchId,
      battingTeamId,
      inningsNumber,
      totalRuns,
      wickets,
      overs,
      balls,
      extras,
      const DeepCollectionEquality().hash(_partnerships),
      const DeepCollectionEquality().hash(_fallOfWickets));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CricketInningsImplCopyWith<_$CricketInningsImpl> get copyWith =>
      __$$CricketInningsImplCopyWithImpl<_$CricketInningsImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CricketInningsImplToJson(
      this,
    );
  }
}

abstract class _CricketInnings implements CricketInnings {
  const factory _CricketInnings(
      {required final String id,
      required final String matchId,
      required final String battingTeamId,
      required final int inningsNumber,
      final int totalRuns,
      final int wickets,
      final int overs,
      final int balls,
      final CricketExtras extras,
      final List<Partnership> partnerships,
      final List<FallOfWicket> fallOfWickets}) = _$CricketInningsImpl;

  factory _CricketInnings.fromJson(Map<String, dynamic> json) =
      _$CricketInningsImpl.fromJson;

  @override
  String get id;
  @override
  String get matchId;
  @override
  String get battingTeamId;
  @override
  int get inningsNumber;
  @override
  int get totalRuns;
  @override
  int get wickets;
  @override
  int get overs;
  @override
  int get balls;
  @override
  CricketExtras get extras;
  @override
  List<Partnership> get partnerships;
  @override
  List<FallOfWicket> get fallOfWickets;
  @override
  @JsonKey(ignore: true)
  _$$CricketInningsImplCopyWith<_$CricketInningsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
