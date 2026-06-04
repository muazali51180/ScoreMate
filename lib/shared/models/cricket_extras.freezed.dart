// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cricket_extras.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CricketExtras _$CricketExtrasFromJson(Map<String, dynamic> json) {
  return _CricketExtras.fromJson(json);
}

/// @nodoc
mixin _$CricketExtras {
  int get wides => throw _privateConstructorUsedError;
  int get noBalls => throw _privateConstructorUsedError;
  int get byes => throw _privateConstructorUsedError;
  int get legByes => throw _privateConstructorUsedError;
  int get penalties => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CricketExtrasCopyWith<CricketExtras> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CricketExtrasCopyWith<$Res> {
  factory $CricketExtrasCopyWith(
          CricketExtras value, $Res Function(CricketExtras) then) =
      _$CricketExtrasCopyWithImpl<$Res, CricketExtras>;
  @useResult
  $Res call({int wides, int noBalls, int byes, int legByes, int penalties});
}

/// @nodoc
class _$CricketExtrasCopyWithImpl<$Res, $Val extends CricketExtras>
    implements $CricketExtrasCopyWith<$Res> {
  _$CricketExtrasCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? wides = null,
    Object? noBalls = null,
    Object? byes = null,
    Object? legByes = null,
    Object? penalties = null,
  }) {
    return _then(_value.copyWith(
      wides: null == wides
          ? _value.wides
          : wides // ignore: cast_nullable_to_non_nullable
              as int,
      noBalls: null == noBalls
          ? _value.noBalls
          : noBalls // ignore: cast_nullable_to_non_nullable
              as int,
      byes: null == byes
          ? _value.byes
          : byes // ignore: cast_nullable_to_non_nullable
              as int,
      legByes: null == legByes
          ? _value.legByes
          : legByes // ignore: cast_nullable_to_non_nullable
              as int,
      penalties: null == penalties
          ? _value.penalties
          : penalties // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CricketExtrasImplCopyWith<$Res>
    implements $CricketExtrasCopyWith<$Res> {
  factory _$$CricketExtrasImplCopyWith(
          _$CricketExtrasImpl value, $Res Function(_$CricketExtrasImpl) then) =
      __$$CricketExtrasImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int wides, int noBalls, int byes, int legByes, int penalties});
}

/// @nodoc
class __$$CricketExtrasImplCopyWithImpl<$Res>
    extends _$CricketExtrasCopyWithImpl<$Res, _$CricketExtrasImpl>
    implements _$$CricketExtrasImplCopyWith<$Res> {
  __$$CricketExtrasImplCopyWithImpl(
      _$CricketExtrasImpl _value, $Res Function(_$CricketExtrasImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? wides = null,
    Object? noBalls = null,
    Object? byes = null,
    Object? legByes = null,
    Object? penalties = null,
  }) {
    return _then(_$CricketExtrasImpl(
      wides: null == wides
          ? _value.wides
          : wides // ignore: cast_nullable_to_non_nullable
              as int,
      noBalls: null == noBalls
          ? _value.noBalls
          : noBalls // ignore: cast_nullable_to_non_nullable
              as int,
      byes: null == byes
          ? _value.byes
          : byes // ignore: cast_nullable_to_non_nullable
              as int,
      legByes: null == legByes
          ? _value.legByes
          : legByes // ignore: cast_nullable_to_non_nullable
              as int,
      penalties: null == penalties
          ? _value.penalties
          : penalties // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CricketExtrasImpl implements _CricketExtras {
  const _$CricketExtrasImpl(
      {this.wides = 0,
      this.noBalls = 0,
      this.byes = 0,
      this.legByes = 0,
      this.penalties = 0});

  factory _$CricketExtrasImpl.fromJson(Map<String, dynamic> json) =>
      _$$CricketExtrasImplFromJson(json);

  @override
  @JsonKey()
  final int wides;
  @override
  @JsonKey()
  final int noBalls;
  @override
  @JsonKey()
  final int byes;
  @override
  @JsonKey()
  final int legByes;
  @override
  @JsonKey()
  final int penalties;

  @override
  String toString() {
    return 'CricketExtras(wides: $wides, noBalls: $noBalls, byes: $byes, legByes: $legByes, penalties: $penalties)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CricketExtrasImpl &&
            (identical(other.wides, wides) || other.wides == wides) &&
            (identical(other.noBalls, noBalls) || other.noBalls == noBalls) &&
            (identical(other.byes, byes) || other.byes == byes) &&
            (identical(other.legByes, legByes) || other.legByes == legByes) &&
            (identical(other.penalties, penalties) ||
                other.penalties == penalties));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, wides, noBalls, byes, legByes, penalties);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CricketExtrasImplCopyWith<_$CricketExtrasImpl> get copyWith =>
      __$$CricketExtrasImplCopyWithImpl<_$CricketExtrasImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CricketExtrasImplToJson(
      this,
    );
  }
}

abstract class _CricketExtras implements CricketExtras {
  const factory _CricketExtras(
      {final int wides,
      final int noBalls,
      final int byes,
      final int legByes,
      final int penalties}) = _$CricketExtrasImpl;

  factory _CricketExtras.fromJson(Map<String, dynamic> json) =
      _$CricketExtrasImpl.fromJson;

  @override
  int get wides;
  @override
  int get noBalls;
  @override
  int get byes;
  @override
  int get legByes;
  @override
  int get penalties;
  @override
  @JsonKey(ignore: true)
  _$$CricketExtrasImplCopyWith<_$CricketExtrasImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
