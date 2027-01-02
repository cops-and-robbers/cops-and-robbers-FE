// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'wanted_round_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WantedRoundModel {

/// 이번 게임의 몇 번째 판 (1..[totalRounds]) — 화면에 쓴다
 int get wantedRound;/// 방 전체에서 판마다 1씩 늘어나는 번호 — 판별 채널 주소에 쓴다
 int get roundNumber; int get totalRounds;/// 이번 판 수배범
 WantedRunner get runner;/// 이번 판 시작 시각. 서버는 게임 시작 시각을 따로 주지 않는다
 String get startedAt; int get bounty;/// 지난 판 결과. 알림에만 있다
 WantedPreviousRound? get previousRound;
/// Create a copy of WantedRoundModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WantedRoundModelCopyWith<WantedRoundModel> get copyWith => _$WantedRoundModelCopyWithImpl<WantedRoundModel>(this as WantedRoundModel, _$identity);

  /// Serializes this WantedRoundModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WantedRoundModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WantedRoundModel&&(identical(other.wantedRound, _this.wantedRound) || other.wantedRound == _this.wantedRound)&&(identical(other.roundNumber, _this.roundNumber) || other.roundNumber == _this.roundNumber)&&(identical(other.totalRounds, _this.totalRounds) || other.totalRounds == _this.totalRounds)&&(identical(other.runner, _this.runner) || other.runner == _this.runner)&&(identical(other.startedAt, _this.startedAt) || other.startedAt == _this.startedAt)&&(identical(other.bounty, _this.bounty) || other.bounty == _this.bounty)&&(identical(other.previousRound, _this.previousRound) || other.previousRound == _this.previousRound));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WantedRoundModel;
  return Object.hash(runtimeType,_this.wantedRound,_this.roundNumber,_this.totalRounds,_this.runner,_this.startedAt,_this.bounty,_this.previousRound);
}

@override
String toString() {
  final _this = this as WantedRoundModel;
  return 'WantedRoundModel(wantedRound: ${_this.wantedRound}, roundNumber: ${_this.roundNumber}, totalRounds: ${_this.totalRounds}, runner: ${_this.runner}, startedAt: ${_this.startedAt}, bounty: ${_this.bounty}, previousRound: ${_this.previousRound})';
}


}

/// @nodoc
abstract mixin class $WantedRoundModelCopyWith<$Res>  {
  factory $WantedRoundModelCopyWith(WantedRoundModel value, $Res Function(WantedRoundModel) _then) = _$WantedRoundModelCopyWithImpl;
@useResult
$Res call({
 int wantedRound, int roundNumber, int totalRounds, WantedRunner runner, String startedAt, int bounty, WantedPreviousRound? previousRound
});


$WantedRunnerCopyWith<$Res> get runner;$WantedPreviousRoundCopyWith<$Res>? get previousRound;

}
/// @nodoc
class _$WantedRoundModelCopyWithImpl<$Res>
    implements $WantedRoundModelCopyWith<$Res> {
  _$WantedRoundModelCopyWithImpl(this._self, this._then);

  final WantedRoundModel _self;
  final $Res Function(WantedRoundModel) _then;

/// Create a copy of WantedRoundModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? wantedRound = null,Object? roundNumber = null,Object? totalRounds = null,Object? runner = null,Object? startedAt = null,Object? bounty = null,Object? previousRound = freezed,}) {
  return _then(WantedRoundModel(
wantedRound: null == wantedRound ? _self.wantedRound : wantedRound // ignore: cast_nullable_to_non_nullable
as int,roundNumber: null == roundNumber ? _self.roundNumber : roundNumber // ignore: cast_nullable_to_non_nullable
as int,totalRounds: null == totalRounds ? _self.totalRounds : totalRounds // ignore: cast_nullable_to_non_nullable
as int,runner: null == runner ? _self.runner : runner // ignore: cast_nullable_to_non_nullable
as WantedRunner,startedAt: null == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as String,bounty: null == bounty ? _self.bounty : bounty // ignore: cast_nullable_to_non_nullable
as int,previousRound: freezed == previousRound ? _self.previousRound : previousRound // ignore: cast_nullable_to_non_nullable
as WantedPreviousRound?,
  ));
}
/// Create a copy of WantedRoundModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WantedRunnerCopyWith<$Res> get runner {
  
  return $WantedRunnerCopyWith<$Res>(_self.runner, (value) {
    return _then(_self.copyWith(runner: value));
  });
}/// Create a copy of WantedRoundModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WantedPreviousRoundCopyWith<$Res>? get previousRound {
    if (_self.previousRound == null) {
    return null;
  }

  return $WantedPreviousRoundCopyWith<$Res>(_self.previousRound!, (value) {
    return _then(_self.copyWith(previousRound: value));
  });
}
}


/// Adds pattern-matching-related methods to [WantedRoundModel].
extension WantedRoundModelPatterns on WantedRoundModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WantedRoundModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WantedRoundModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WantedRoundModel value)  $default,){
final _that = this;
switch (_that) {
case _WantedRoundModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WantedRoundModel value)?  $default,){
final _that = this;
switch (_that) {
case _WantedRoundModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int wantedRound,  int roundNumber,  int totalRounds,  WantedRunner runner,  String startedAt,  int bounty,  WantedPreviousRound? previousRound)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WantedRoundModel() when $default != null:
return $default(_that.wantedRound,_that.roundNumber,_that.totalRounds,_that.runner,_that.startedAt,_that.bounty,_that.previousRound);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int wantedRound,  int roundNumber,  int totalRounds,  WantedRunner runner,  String startedAt,  int bounty,  WantedPreviousRound? previousRound)  $default,) {final _that = this;
switch (_that) {
case _WantedRoundModel():
return $default(_that.wantedRound,_that.roundNumber,_that.totalRounds,_that.runner,_that.startedAt,_that.bounty,_that.previousRound);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int wantedRound,  int roundNumber,  int totalRounds,  WantedRunner runner,  String startedAt,  int bounty,  WantedPreviousRound? previousRound)?  $default,) {final _that = this;
switch (_that) {
case _WantedRoundModel() when $default != null:
return $default(_that.wantedRound,_that.roundNumber,_that.totalRounds,_that.runner,_that.startedAt,_that.bounty,_that.previousRound);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WantedRoundModel extends WantedRoundModel {
  const _WantedRoundModel({required this.wantedRound, required this.roundNumber, required this.totalRounds, required this.runner, required this.startedAt, this.bounty = 0, this.previousRound}): super._();
  factory _WantedRoundModel.fromJson(Map<String, dynamic> json) => _$WantedRoundModelFromJson(json);

/// 이번 게임의 몇 번째 판 (1..[totalRounds]) — 화면에 쓴다
@override final  int wantedRound;
/// 방 전체에서 판마다 1씩 늘어나는 번호 — 판별 채널 주소에 쓴다
@override final  int roundNumber;
@override final  int totalRounds;
/// 이번 판 수배범
@override final  WantedRunner runner;
/// 이번 판 시작 시각. 서버는 게임 시작 시각을 따로 주지 않는다
@override final  String startedAt;
@override@JsonKey() final  int bounty;
/// 지난 판 결과. 알림에만 있다
@override final  WantedPreviousRound? previousRound;

/// Create a copy of WantedRoundModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WantedRoundModelCopyWith<_WantedRoundModel> get copyWith => __$WantedRoundModelCopyWithImpl<_WantedRoundModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WantedRoundModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WantedRoundModel&&(identical(other.wantedRound, wantedRound) || other.wantedRound == wantedRound)&&(identical(other.roundNumber, roundNumber) || other.roundNumber == roundNumber)&&(identical(other.totalRounds, totalRounds) || other.totalRounds == totalRounds)&&(identical(other.runner, runner) || other.runner == runner)&&(identical(other.startedAt, startedAt) || other.startedAt == startedAt)&&(identical(other.bounty, bounty) || other.bounty == bounty)&&(identical(other.previousRound, previousRound) || other.previousRound == previousRound));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,wantedRound,roundNumber,totalRounds,runner,startedAt,bounty,previousRound);
}

@override
String toString() {
    return 'WantedRoundModel(wantedRound: $wantedRound, roundNumber: $roundNumber, totalRounds: $totalRounds, runner: $runner, startedAt: $startedAt, bounty: $bounty, previousRound: $previousRound)';
}


}

/// @nodoc
abstract mixin class _$WantedRoundModelCopyWith<$Res> implements $WantedRoundModelCopyWith<$Res> {
  factory _$WantedRoundModelCopyWith(_WantedRoundModel value, $Res Function(_WantedRoundModel) _then) = __$WantedRoundModelCopyWithImpl;
@override @useResult
$Res call({
 int wantedRound, int roundNumber, int totalRounds, WantedRunner runner, String startedAt, int bounty, WantedPreviousRound? previousRound
});


@override $WantedRunnerCopyWith<$Res> get runner;@override $WantedPreviousRoundCopyWith<$Res>? get previousRound;

}
/// @nodoc
class __$WantedRoundModelCopyWithImpl<$Res>
    implements _$WantedRoundModelCopyWith<$Res> {
  __$WantedRoundModelCopyWithImpl(this._self, this._then);

  final _WantedRoundModel _self;
  final $Res Function(_WantedRoundModel) _then;

/// Create a copy of WantedRoundModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? wantedRound = null,Object? roundNumber = null,Object? totalRounds = null,Object? runner = null,Object? startedAt = null,Object? bounty = null,Object? previousRound = freezed,}) {
  return _then(_WantedRoundModel(
wantedRound: null == wantedRound ? _self.wantedRound : wantedRound // ignore: cast_nullable_to_non_nullable
as int,roundNumber: null == roundNumber ? _self.roundNumber : roundNumber // ignore: cast_nullable_to_non_nullable
as int,totalRounds: null == totalRounds ? _self.totalRounds : totalRounds // ignore: cast_nullable_to_non_nullable
as int,runner: null == runner ? _self.runner : runner // ignore: cast_nullable_to_non_nullable
as WantedRunner,startedAt: null == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as String,bounty: null == bounty ? _self.bounty : bounty // ignore: cast_nullable_to_non_nullable
as int,previousRound: freezed == previousRound ? _self.previousRound : previousRound // ignore: cast_nullable_to_non_nullable
as WantedPreviousRound?,
  ));
}

/// Create a copy of WantedRoundModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WantedRunnerCopyWith<$Res> get runner {
  
  return $WantedRunnerCopyWith<$Res>(_self.runner, (value) {
    return _then(_self.copyWith(runner: value));
  });
}/// Create a copy of WantedRoundModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WantedPreviousRoundCopyWith<$Res>? get previousRound {
    if (_self.previousRound == null) {
    return null;
  }

  return $WantedPreviousRoundCopyWith<$Res>(_self.previousRound!, (value) {
    return _then(_self.copyWith(previousRound: value));
  });
}
}


/// @nodoc
mixin _$WantedRunner {

 int get participantId; String get nickname;
/// Create a copy of WantedRunner
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WantedRunnerCopyWith<WantedRunner> get copyWith => _$WantedRunnerCopyWithImpl<WantedRunner>(this as WantedRunner, _$identity);

  /// Serializes this WantedRunner to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WantedRunner;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WantedRunner&&(identical(other.participantId, _this.participantId) || other.participantId == _this.participantId)&&(identical(other.nickname, _this.nickname) || other.nickname == _this.nickname));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WantedRunner;
  return Object.hash(runtimeType,_this.participantId,_this.nickname);
}

@override
String toString() {
  final _this = this as WantedRunner;
  return 'WantedRunner(participantId: ${_this.participantId}, nickname: ${_this.nickname})';
}


}

/// @nodoc
abstract mixin class $WantedRunnerCopyWith<$Res>  {
  factory $WantedRunnerCopyWith(WantedRunner value, $Res Function(WantedRunner) _then) = _$WantedRunnerCopyWithImpl;
@useResult
$Res call({
 int participantId, String nickname
});




}
/// @nodoc
class _$WantedRunnerCopyWithImpl<$Res>
    implements $WantedRunnerCopyWith<$Res> {
  _$WantedRunnerCopyWithImpl(this._self, this._then);

  final WantedRunner _self;
  final $Res Function(WantedRunner) _then;

/// Create a copy of WantedRunner
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? participantId = null,Object? nickname = null,}) {
  return _then(WantedRunner(
participantId: null == participantId ? _self.participantId : participantId // ignore: cast_nullable_to_non_nullable
as int,nickname: null == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [WantedRunner].
extension WantedRunnerPatterns on WantedRunner {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WantedRunner value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WantedRunner() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WantedRunner value)  $default,){
final _that = this;
switch (_that) {
case _WantedRunner():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WantedRunner value)?  $default,){
final _that = this;
switch (_that) {
case _WantedRunner() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int participantId,  String nickname)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WantedRunner() when $default != null:
return $default(_that.participantId,_that.nickname);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int participantId,  String nickname)  $default,) {final _that = this;
switch (_that) {
case _WantedRunner():
return $default(_that.participantId,_that.nickname);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int participantId,  String nickname)?  $default,) {final _that = this;
switch (_that) {
case _WantedRunner() when $default != null:
return $default(_that.participantId,_that.nickname);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WantedRunner implements WantedRunner {
  const _WantedRunner({required this.participantId, this.nickname = ''});
  factory _WantedRunner.fromJson(Map<String, dynamic> json) => _$WantedRunnerFromJson(json);

@override final  int participantId;
@override@JsonKey() final  String nickname;

/// Create a copy of WantedRunner
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WantedRunnerCopyWith<_WantedRunner> get copyWith => __$WantedRunnerCopyWithImpl<_WantedRunner>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WantedRunnerToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WantedRunner&&(identical(other.participantId, participantId) || other.participantId == participantId)&&(identical(other.nickname, nickname) || other.nickname == nickname));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,participantId,nickname);
}

@override
String toString() {
    return 'WantedRunner(participantId: $participantId, nickname: $nickname)';
}


}

/// @nodoc
abstract mixin class _$WantedRunnerCopyWith<$Res> implements $WantedRunnerCopyWith<$Res> {
  factory _$WantedRunnerCopyWith(_WantedRunner value, $Res Function(_WantedRunner) _then) = __$WantedRunnerCopyWithImpl;
@override @useResult
$Res call({
 int participantId, String nickname
});




}
/// @nodoc
class __$WantedRunnerCopyWithImpl<$Res>
    implements _$WantedRunnerCopyWith<$Res> {
  __$WantedRunnerCopyWithImpl(this._self, this._then);

  final _WantedRunner _self;
  final $Res Function(_WantedRunner) _then;

/// Create a copy of WantedRunner
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? participantId = null,Object? nickname = null,}) {
  return _then(_WantedRunner(
participantId: null == participantId ? _self.participantId : participantId // ignore: cast_nullable_to_non_nullable
as int,nickname: null == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$WantedPreviousRound {

/// 현상금을 가져간 사람. 이월이면 null
 int? get winnerParticipantId;/// CAUGHT / ESCAPED / RUNNER_LEFT / OUT_OF_ZONE / DISCONNECTED
 String get reason;
/// Create a copy of WantedPreviousRound
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WantedPreviousRoundCopyWith<WantedPreviousRound> get copyWith => _$WantedPreviousRoundCopyWithImpl<WantedPreviousRound>(this as WantedPreviousRound, _$identity);

  /// Serializes this WantedPreviousRound to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WantedPreviousRound;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WantedPreviousRound&&(identical(other.winnerParticipantId, _this.winnerParticipantId) || other.winnerParticipantId == _this.winnerParticipantId)&&(identical(other.reason, _this.reason) || other.reason == _this.reason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WantedPreviousRound;
  return Object.hash(runtimeType,_this.winnerParticipantId,_this.reason);
}

@override
String toString() {
  final _this = this as WantedPreviousRound;
  return 'WantedPreviousRound(winnerParticipantId: ${_this.winnerParticipantId}, reason: ${_this.reason})';
}


}

/// @nodoc
abstract mixin class $WantedPreviousRoundCopyWith<$Res>  {
  factory $WantedPreviousRoundCopyWith(WantedPreviousRound value, $Res Function(WantedPreviousRound) _then) = _$WantedPreviousRoundCopyWithImpl;
@useResult
$Res call({
 int? winnerParticipantId, String reason
});




}
/// @nodoc
class _$WantedPreviousRoundCopyWithImpl<$Res>
    implements $WantedPreviousRoundCopyWith<$Res> {
  _$WantedPreviousRoundCopyWithImpl(this._self, this._then);

  final WantedPreviousRound _self;
  final $Res Function(WantedPreviousRound) _then;

/// Create a copy of WantedPreviousRound
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? winnerParticipantId = freezed,Object? reason = null,}) {
  return _then(WantedPreviousRound(
winnerParticipantId: freezed == winnerParticipantId ? _self.winnerParticipantId : winnerParticipantId // ignore: cast_nullable_to_non_nullable
as int?,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [WantedPreviousRound].
extension WantedPreviousRoundPatterns on WantedPreviousRound {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WantedPreviousRound value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WantedPreviousRound() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WantedPreviousRound value)  $default,){
final _that = this;
switch (_that) {
case _WantedPreviousRound():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WantedPreviousRound value)?  $default,){
final _that = this;
switch (_that) {
case _WantedPreviousRound() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? winnerParticipantId,  String reason)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WantedPreviousRound() when $default != null:
return $default(_that.winnerParticipantId,_that.reason);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? winnerParticipantId,  String reason)  $default,) {final _that = this;
switch (_that) {
case _WantedPreviousRound():
return $default(_that.winnerParticipantId,_that.reason);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? winnerParticipantId,  String reason)?  $default,) {final _that = this;
switch (_that) {
case _WantedPreviousRound() when $default != null:
return $default(_that.winnerParticipantId,_that.reason);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WantedPreviousRound implements WantedPreviousRound {
  const _WantedPreviousRound({this.winnerParticipantId, this.reason = ''});
  factory _WantedPreviousRound.fromJson(Map<String, dynamic> json) => _$WantedPreviousRoundFromJson(json);

/// 현상금을 가져간 사람. 이월이면 null
@override final  int? winnerParticipantId;
/// CAUGHT / ESCAPED / RUNNER_LEFT / OUT_OF_ZONE / DISCONNECTED
@override@JsonKey() final  String reason;

/// Create a copy of WantedPreviousRound
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WantedPreviousRoundCopyWith<_WantedPreviousRound> get copyWith => __$WantedPreviousRoundCopyWithImpl<_WantedPreviousRound>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WantedPreviousRoundToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WantedPreviousRound&&(identical(other.winnerParticipantId, winnerParticipantId) || other.winnerParticipantId == winnerParticipantId)&&(identical(other.reason, reason) || other.reason == reason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,winnerParticipantId,reason);
}

@override
String toString() {
    return 'WantedPreviousRound(winnerParticipantId: $winnerParticipantId, reason: $reason)';
}


}

/// @nodoc
abstract mixin class _$WantedPreviousRoundCopyWith<$Res> implements $WantedPreviousRoundCopyWith<$Res> {
  factory _$WantedPreviousRoundCopyWith(_WantedPreviousRound value, $Res Function(_WantedPreviousRound) _then) = __$WantedPreviousRoundCopyWithImpl;
@override @useResult
$Res call({
 int? winnerParticipantId, String reason
});




}
/// @nodoc
class __$WantedPreviousRoundCopyWithImpl<$Res>
    implements _$WantedPreviousRoundCopyWith<$Res> {
  __$WantedPreviousRoundCopyWithImpl(this._self, this._then);

  final _WantedPreviousRound _self;
  final $Res Function(_WantedPreviousRound) _then;

/// Create a copy of WantedPreviousRound
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? winnerParticipantId = freezed,Object? reason = null,}) {
  return _then(_WantedPreviousRound(
winnerParticipantId: freezed == winnerParticipantId ? _self.winnerParticipantId : winnerParticipantId // ignore: cast_nullable_to_non_nullable
as int?,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
