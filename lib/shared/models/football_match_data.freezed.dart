// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'football_match_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

FootballCard _$FootballCardFromJson(Map<String, dynamic> json) {
  return _FootballCard.fromJson(json);
}

/// @nodoc
mixin _$FootballCard {
  String get playerId => throw _privateConstructorUsedError;
  String get type => throw _privateConstructorUsedError;
  int get minute => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $FootballCardCopyWith<FootballCard> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FootballCardCopyWith<$Res> {
  factory $FootballCardCopyWith(
          FootballCard value, $Res Function(FootballCard) then) =
      _$FootballCardCopyWithImpl<$Res, FootballCard>;
  @useResult
  $Res call({String playerId, String type, int minute});
}

/// @nodoc
class _$FootballCardCopyWithImpl<$Res, $Val extends FootballCard>
    implements $FootballCardCopyWith<$Res> {
  _$FootballCardCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? playerId = null,
    Object? type = null,
    Object? minute = null,
  }) {
    return _then(_value.copyWith(
      playerId: null == playerId
          ? _value.playerId
          : playerId // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      minute: null == minute
          ? _value.minute
          : minute // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$FootballCardImplCopyWith<$Res>
    implements $FootballCardCopyWith<$Res> {
  factory _$$FootballCardImplCopyWith(
          _$FootballCardImpl value, $Res Function(_$FootballCardImpl) then) =
      __$$FootballCardImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String playerId, String type, int minute});
}

/// @nodoc
class __$$FootballCardImplCopyWithImpl<$Res>
    extends _$FootballCardCopyWithImpl<$Res, _$FootballCardImpl>
    implements _$$FootballCardImplCopyWith<$Res> {
  __$$FootballCardImplCopyWithImpl(
      _$FootballCardImpl _value, $Res Function(_$FootballCardImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? playerId = null,
    Object? type = null,
    Object? minute = null,
  }) {
    return _then(_$FootballCardImpl(
      playerId: null == playerId
          ? _value.playerId
          : playerId // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      minute: null == minute
          ? _value.minute
          : minute // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$FootballCardImpl implements _FootballCard {
  const _$FootballCardImpl(
      {required this.playerId, required this.type, required this.minute});

  factory _$FootballCardImpl.fromJson(Map<String, dynamic> json) =>
      _$$FootballCardImplFromJson(json);

  @override
  final String playerId;
  @override
  final String type;
  @override
  final int minute;

  @override
  String toString() {
    return 'FootballCard(playerId: $playerId, type: $type, minute: $minute)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FootballCardImpl &&
            (identical(other.playerId, playerId) ||
                other.playerId == playerId) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.minute, minute) || other.minute == minute));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, playerId, type, minute);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$FootballCardImplCopyWith<_$FootballCardImpl> get copyWith =>
      __$$FootballCardImplCopyWithImpl<_$FootballCardImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$FootballCardImplToJson(
      this,
    );
  }
}

abstract class _FootballCard implements FootballCard {
  const factory _FootballCard(
      {required final String playerId,
      required final String type,
      required final int minute}) = _$FootballCardImpl;

  factory _FootballCard.fromJson(Map<String, dynamic> json) =
      _$FootballCardImpl.fromJson;

  @override
  String get playerId;
  @override
  String get type;
  @override
  int get minute;
  @override
  @JsonKey(ignore: true)
  _$$FootballCardImplCopyWith<_$FootballCardImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

FootballSubstitution _$FootballSubstitutionFromJson(Map<String, dynamic> json) {
  return _FootballSubstitution.fromJson(json);
}

/// @nodoc
mixin _$FootballSubstitution {
  String get playerOutId => throw _privateConstructorUsedError;
  String get playerInId => throw _privateConstructorUsedError;
  int get minute => throw _privateConstructorUsedError;
  String get teamId => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $FootballSubstitutionCopyWith<FootballSubstitution> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FootballSubstitutionCopyWith<$Res> {
  factory $FootballSubstitutionCopyWith(FootballSubstitution value,
          $Res Function(FootballSubstitution) then) =
      _$FootballSubstitutionCopyWithImpl<$Res, FootballSubstitution>;
  @useResult
  $Res call({String playerOutId, String playerInId, int minute, String teamId});
}

/// @nodoc
class _$FootballSubstitutionCopyWithImpl<$Res,
        $Val extends FootballSubstitution>
    implements $FootballSubstitutionCopyWith<$Res> {
  _$FootballSubstitutionCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? playerOutId = null,
    Object? playerInId = null,
    Object? minute = null,
    Object? teamId = null,
  }) {
    return _then(_value.copyWith(
      playerOutId: null == playerOutId
          ? _value.playerOutId
          : playerOutId // ignore: cast_nullable_to_non_nullable
              as String,
      playerInId: null == playerInId
          ? _value.playerInId
          : playerInId // ignore: cast_nullable_to_non_nullable
              as String,
      minute: null == minute
          ? _value.minute
          : minute // ignore: cast_nullable_to_non_nullable
              as int,
      teamId: null == teamId
          ? _value.teamId
          : teamId // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$FootballSubstitutionImplCopyWith<$Res>
    implements $FootballSubstitutionCopyWith<$Res> {
  factory _$$FootballSubstitutionImplCopyWith(_$FootballSubstitutionImpl value,
          $Res Function(_$FootballSubstitutionImpl) then) =
      __$$FootballSubstitutionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String playerOutId, String playerInId, int minute, String teamId});
}

/// @nodoc
class __$$FootballSubstitutionImplCopyWithImpl<$Res>
    extends _$FootballSubstitutionCopyWithImpl<$Res, _$FootballSubstitutionImpl>
    implements _$$FootballSubstitutionImplCopyWith<$Res> {
  __$$FootballSubstitutionImplCopyWithImpl(_$FootballSubstitutionImpl _value,
      $Res Function(_$FootballSubstitutionImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? playerOutId = null,
    Object? playerInId = null,
    Object? minute = null,
    Object? teamId = null,
  }) {
    return _then(_$FootballSubstitutionImpl(
      playerOutId: null == playerOutId
          ? _value.playerOutId
          : playerOutId // ignore: cast_nullable_to_non_nullable
              as String,
      playerInId: null == playerInId
          ? _value.playerInId
          : playerInId // ignore: cast_nullable_to_non_nullable
              as String,
      minute: null == minute
          ? _value.minute
          : minute // ignore: cast_nullable_to_non_nullable
              as int,
      teamId: null == teamId
          ? _value.teamId
          : teamId // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$FootballSubstitutionImpl implements _FootballSubstitution {
  const _$FootballSubstitutionImpl(
      {required this.playerOutId,
      required this.playerInId,
      required this.minute,
      required this.teamId});

  factory _$FootballSubstitutionImpl.fromJson(Map<String, dynamic> json) =>
      _$$FootballSubstitutionImplFromJson(json);

  @override
  final String playerOutId;
  @override
  final String playerInId;
  @override
  final int minute;
  @override
  final String teamId;

  @override
  String toString() {
    return 'FootballSubstitution(playerOutId: $playerOutId, playerInId: $playerInId, minute: $minute, teamId: $teamId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FootballSubstitutionImpl &&
            (identical(other.playerOutId, playerOutId) ||
                other.playerOutId == playerOutId) &&
            (identical(other.playerInId, playerInId) ||
                other.playerInId == playerInId) &&
            (identical(other.minute, minute) || other.minute == minute) &&
            (identical(other.teamId, teamId) || other.teamId == teamId));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, playerOutId, playerInId, minute, teamId);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$FootballSubstitutionImplCopyWith<_$FootballSubstitutionImpl>
      get copyWith =>
          __$$FootballSubstitutionImplCopyWithImpl<_$FootballSubstitutionImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$FootballSubstitutionImplToJson(
      this,
    );
  }
}

abstract class _FootballSubstitution implements FootballSubstitution {
  const factory _FootballSubstitution(
      {required final String playerOutId,
      required final String playerInId,
      required final int minute,
      required final String teamId}) = _$FootballSubstitutionImpl;

  factory _FootballSubstitution.fromJson(Map<String, dynamic> json) =
      _$FootballSubstitutionImpl.fromJson;

  @override
  String get playerOutId;
  @override
  String get playerInId;
  @override
  int get minute;
  @override
  String get teamId;
  @override
  @JsonKey(ignore: true)
  _$$FootballSubstitutionImplCopyWith<_$FootballSubstitutionImpl>
      get copyWith => throw _privateConstructorUsedError;
}

FootballMatchData _$FootballMatchDataFromJson(Map<String, dynamic> json) {
  return _FootballMatchData.fromJson(json);
}

/// @nodoc
mixin _$FootballMatchData {
  String get matchId => throw _privateConstructorUsedError;
  int get team1Goals => throw _privateConstructorUsedError;
  int get team2Goals => throw _privateConstructorUsedError;
  List<FootballCard> get team1Cards => throw _privateConstructorUsedError;
  List<FootballCard> get team2Cards => throw _privateConstructorUsedError;
  List<FootballSubstitution> get substitutions =>
      throw _privateConstructorUsedError;
  int get stoppageTime1 => throw _privateConstructorUsedError;
  int get stoppageTime2 => throw _privateConstructorUsedError;
  int get currentHalf => throw _privateConstructorUsedError;
  int get elapsedSeconds => throw _privateConstructorUsedError;
  bool get isPaused => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $FootballMatchDataCopyWith<FootballMatchData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FootballMatchDataCopyWith<$Res> {
  factory $FootballMatchDataCopyWith(
          FootballMatchData value, $Res Function(FootballMatchData) then) =
      _$FootballMatchDataCopyWithImpl<$Res, FootballMatchData>;
  @useResult
  $Res call(
      {String matchId,
      int team1Goals,
      int team2Goals,
      List<FootballCard> team1Cards,
      List<FootballCard> team2Cards,
      List<FootballSubstitution> substitutions,
      int stoppageTime1,
      int stoppageTime2,
      int currentHalf,
      int elapsedSeconds,
      bool isPaused});
}

/// @nodoc
class _$FootballMatchDataCopyWithImpl<$Res, $Val extends FootballMatchData>
    implements $FootballMatchDataCopyWith<$Res> {
  _$FootballMatchDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? matchId = null,
    Object? team1Goals = null,
    Object? team2Goals = null,
    Object? team1Cards = null,
    Object? team2Cards = null,
    Object? substitutions = null,
    Object? stoppageTime1 = null,
    Object? stoppageTime2 = null,
    Object? currentHalf = null,
    Object? elapsedSeconds = null,
    Object? isPaused = null,
  }) {
    return _then(_value.copyWith(
      matchId: null == matchId
          ? _value.matchId
          : matchId // ignore: cast_nullable_to_non_nullable
              as String,
      team1Goals: null == team1Goals
          ? _value.team1Goals
          : team1Goals // ignore: cast_nullable_to_non_nullable
              as int,
      team2Goals: null == team2Goals
          ? _value.team2Goals
          : team2Goals // ignore: cast_nullable_to_non_nullable
              as int,
      team1Cards: null == team1Cards
          ? _value.team1Cards
          : team1Cards // ignore: cast_nullable_to_non_nullable
              as List<FootballCard>,
      team2Cards: null == team2Cards
          ? _value.team2Cards
          : team2Cards // ignore: cast_nullable_to_non_nullable
              as List<FootballCard>,
      substitutions: null == substitutions
          ? _value.substitutions
          : substitutions // ignore: cast_nullable_to_non_nullable
              as List<FootballSubstitution>,
      stoppageTime1: null == stoppageTime1
          ? _value.stoppageTime1
          : stoppageTime1 // ignore: cast_nullable_to_non_nullable
              as int,
      stoppageTime2: null == stoppageTime2
          ? _value.stoppageTime2
          : stoppageTime2 // ignore: cast_nullable_to_non_nullable
              as int,
      currentHalf: null == currentHalf
          ? _value.currentHalf
          : currentHalf // ignore: cast_nullable_to_non_nullable
              as int,
      elapsedSeconds: null == elapsedSeconds
          ? _value.elapsedSeconds
          : elapsedSeconds // ignore: cast_nullable_to_non_nullable
              as int,
      isPaused: null == isPaused
          ? _value.isPaused
          : isPaused // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$FootballMatchDataImplCopyWith<$Res>
    implements $FootballMatchDataCopyWith<$Res> {
  factory _$$FootballMatchDataImplCopyWith(_$FootballMatchDataImpl value,
          $Res Function(_$FootballMatchDataImpl) then) =
      __$$FootballMatchDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String matchId,
      int team1Goals,
      int team2Goals,
      List<FootballCard> team1Cards,
      List<FootballCard> team2Cards,
      List<FootballSubstitution> substitutions,
      int stoppageTime1,
      int stoppageTime2,
      int currentHalf,
      int elapsedSeconds,
      bool isPaused});
}

/// @nodoc
class __$$FootballMatchDataImplCopyWithImpl<$Res>
    extends _$FootballMatchDataCopyWithImpl<$Res, _$FootballMatchDataImpl>
    implements _$$FootballMatchDataImplCopyWith<$Res> {
  __$$FootballMatchDataImplCopyWithImpl(_$FootballMatchDataImpl _value,
      $Res Function(_$FootballMatchDataImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? matchId = null,
    Object? team1Goals = null,
    Object? team2Goals = null,
    Object? team1Cards = null,
    Object? team2Cards = null,
    Object? substitutions = null,
    Object? stoppageTime1 = null,
    Object? stoppageTime2 = null,
    Object? currentHalf = null,
    Object? elapsedSeconds = null,
    Object? isPaused = null,
  }) {
    return _then(_$FootballMatchDataImpl(
      matchId: null == matchId
          ? _value.matchId
          : matchId // ignore: cast_nullable_to_non_nullable
              as String,
      team1Goals: null == team1Goals
          ? _value.team1Goals
          : team1Goals // ignore: cast_nullable_to_non_nullable
              as int,
      team2Goals: null == team2Goals
          ? _value.team2Goals
          : team2Goals // ignore: cast_nullable_to_non_nullable
              as int,
      team1Cards: null == team1Cards
          ? _value._team1Cards
          : team1Cards // ignore: cast_nullable_to_non_nullable
              as List<FootballCard>,
      team2Cards: null == team2Cards
          ? _value._team2Cards
          : team2Cards // ignore: cast_nullable_to_non_nullable
              as List<FootballCard>,
      substitutions: null == substitutions
          ? _value._substitutions
          : substitutions // ignore: cast_nullable_to_non_nullable
              as List<FootballSubstitution>,
      stoppageTime1: null == stoppageTime1
          ? _value.stoppageTime1
          : stoppageTime1 // ignore: cast_nullable_to_non_nullable
              as int,
      stoppageTime2: null == stoppageTime2
          ? _value.stoppageTime2
          : stoppageTime2 // ignore: cast_nullable_to_non_nullable
              as int,
      currentHalf: null == currentHalf
          ? _value.currentHalf
          : currentHalf // ignore: cast_nullable_to_non_nullable
              as int,
      elapsedSeconds: null == elapsedSeconds
          ? _value.elapsedSeconds
          : elapsedSeconds // ignore: cast_nullable_to_non_nullable
              as int,
      isPaused: null == isPaused
          ? _value.isPaused
          : isPaused // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$FootballMatchDataImpl implements _FootballMatchData {
  const _$FootballMatchDataImpl(
      {required this.matchId,
      this.team1Goals = 0,
      this.team2Goals = 0,
      final List<FootballCard> team1Cards = const [],
      final List<FootballCard> team2Cards = const [],
      final List<FootballSubstitution> substitutions = const [],
      this.stoppageTime1 = 0,
      this.stoppageTime2 = 0,
      this.currentHalf = 1,
      this.elapsedSeconds = 0,
      this.isPaused = false})
      : _team1Cards = team1Cards,
        _team2Cards = team2Cards,
        _substitutions = substitutions;

  factory _$FootballMatchDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$FootballMatchDataImplFromJson(json);

  @override
  final String matchId;
  @override
  @JsonKey()
  final int team1Goals;
  @override
  @JsonKey()
  final int team2Goals;
  final List<FootballCard> _team1Cards;
  @override
  @JsonKey()
  List<FootballCard> get team1Cards {
    if (_team1Cards is EqualUnmodifiableListView) return _team1Cards;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_team1Cards);
  }

  final List<FootballCard> _team2Cards;
  @override
  @JsonKey()
  List<FootballCard> get team2Cards {
    if (_team2Cards is EqualUnmodifiableListView) return _team2Cards;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_team2Cards);
  }

  final List<FootballSubstitution> _substitutions;
  @override
  @JsonKey()
  List<FootballSubstitution> get substitutions {
    if (_substitutions is EqualUnmodifiableListView) return _substitutions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_substitutions);
  }

  @override
  @JsonKey()
  final int stoppageTime1;
  @override
  @JsonKey()
  final int stoppageTime2;
  @override
  @JsonKey()
  final int currentHalf;
  @override
  @JsonKey()
  final int elapsedSeconds;
  @override
  @JsonKey()
  final bool isPaused;

  @override
  String toString() {
    return 'FootballMatchData(matchId: $matchId, team1Goals: $team1Goals, team2Goals: $team2Goals, team1Cards: $team1Cards, team2Cards: $team2Cards, substitutions: $substitutions, stoppageTime1: $stoppageTime1, stoppageTime2: $stoppageTime2, currentHalf: $currentHalf, elapsedSeconds: $elapsedSeconds, isPaused: $isPaused)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FootballMatchDataImpl &&
            (identical(other.matchId, matchId) || other.matchId == matchId) &&
            (identical(other.team1Goals, team1Goals) ||
                other.team1Goals == team1Goals) &&
            (identical(other.team2Goals, team2Goals) ||
                other.team2Goals == team2Goals) &&
            const DeepCollectionEquality()
                .equals(other._team1Cards, _team1Cards) &&
            const DeepCollectionEquality()
                .equals(other._team2Cards, _team2Cards) &&
            const DeepCollectionEquality()
                .equals(other._substitutions, _substitutions) &&
            (identical(other.stoppageTime1, stoppageTime1) ||
                other.stoppageTime1 == stoppageTime1) &&
            (identical(other.stoppageTime2, stoppageTime2) ||
                other.stoppageTime2 == stoppageTime2) &&
            (identical(other.currentHalf, currentHalf) ||
                other.currentHalf == currentHalf) &&
            (identical(other.elapsedSeconds, elapsedSeconds) ||
                other.elapsedSeconds == elapsedSeconds) &&
            (identical(other.isPaused, isPaused) ||
                other.isPaused == isPaused));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      matchId,
      team1Goals,
      team2Goals,
      const DeepCollectionEquality().hash(_team1Cards),
      const DeepCollectionEquality().hash(_team2Cards),
      const DeepCollectionEquality().hash(_substitutions),
      stoppageTime1,
      stoppageTime2,
      currentHalf,
      elapsedSeconds,
      isPaused);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$FootballMatchDataImplCopyWith<_$FootballMatchDataImpl> get copyWith =>
      __$$FootballMatchDataImplCopyWithImpl<_$FootballMatchDataImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$FootballMatchDataImplToJson(
      this,
    );
  }
}

abstract class _FootballMatchData implements FootballMatchData {
  const factory _FootballMatchData(
      {required final String matchId,
      final int team1Goals,
      final int team2Goals,
      final List<FootballCard> team1Cards,
      final List<FootballCard> team2Cards,
      final List<FootballSubstitution> substitutions,
      final int stoppageTime1,
      final int stoppageTime2,
      final int currentHalf,
      final int elapsedSeconds,
      final bool isPaused}) = _$FootballMatchDataImpl;

  factory _FootballMatchData.fromJson(Map<String, dynamic> json) =
      _$FootballMatchDataImpl.fromJson;

  @override
  String get matchId;
  @override
  int get team1Goals;
  @override
  int get team2Goals;
  @override
  List<FootballCard> get team1Cards;
  @override
  List<FootballCard> get team2Cards;
  @override
  List<FootballSubstitution> get substitutions;
  @override
  int get stoppageTime1;
  @override
  int get stoppageTime2;
  @override
  int get currentHalf;
  @override
  int get elapsedSeconds;
  @override
  bool get isPaused;
  @override
  @JsonKey(ignore: true)
  _$$FootballMatchDataImplCopyWith<_$FootballMatchDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
