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

 int get roundNumber; int get totalRounds;/// 이번 판의 수배범. 나머지는 모두 보안관이다
 int get wantedParticipantId;/// 이번 판 시작 시각 (ISO-8601)
 String get startedAt;/// 게임 전체(1판) 시작 시각
 String? get gameStartedAt; int get bounty;/// 지난 판 결과. 첫 판과 상태 조회에는 없다
 WantedPreviousRound? get previous;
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
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WantedRoundModel&&(identical(other.roundNumber, _this.roundNumber) || other.roundNumber == _this.roundNumber)&&(identical(other.totalRounds, _this.totalRounds) || other.totalRounds == _this.totalRounds)&&(identical(other.wantedParticipantId, _this.wantedParticipantId) || other.wantedParticipantId == _this.wantedParticipantId)&&(identical(other.startedAt, _this.startedAt) || other.startedAt == _this.startedAt)&&(identical(other.gameStartedAt, _this.gameStartedAt) || other.gameStartedAt == _this.gameStartedAt)&&(identical(other.bounty, _this.bounty) || other.bounty == _this.bounty)&&(identical(other.previous, _this.previous) || other.previous == _this.previous));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WantedRoundModel;
  return Object.hash(runtimeType,_this.roundNumber,_this.totalRounds,_this.wantedParticipantId,_this.startedAt,_this.gameStartedAt,_this.bounty,_this.previous);
}

@override
String toString() {
  final _this = this as WantedRoundModel;
  return 'WantedRoundModel(roundNumber: ${_this.roundNumber}, totalRounds: ${_this.totalRounds}, wantedParticipantId: ${_this.wantedParticipantId}, startedAt: ${_this.startedAt}, gameStartedAt: ${_this.gameStartedAt}, bounty: ${_this.bounty}, previous: ${_this.previous})';
}


}

/// @nodoc
abstract mixin class $WantedRoundModelCopyWith<$Res>  {
  factory $WantedRoundModelCopyWith(WantedRoundModel value, $Res Function(WantedRoundModel) _then) = _$WantedRoundModelCopyWithImpl;
@useResult
$Res call({
 int roundNumber, int totalRounds, int wantedParticipantId, String startedAt, String? gameStartedAt, int bounty, WantedPreviousRound? previous
});


$WantedPreviousRoundCopyWith<$Res>? get previous;

}
/// @nodoc
class _$WantedRoundModelCopyWithImpl<$Res>
    implements $WantedRoundModelCopyWith<$Res> {
  _$WantedRoundModelCopyWithImpl(this._self, this._then);

  final WantedRoundModel _self;
  final $Res Function(WantedRoundModel) _then;

/// Create a copy of WantedRoundModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? roundNumber = null,Object? totalRounds = null,Object? wantedParticipantId = null,Object? startedAt = null,Object? gameStartedAt = freezed,Object? bounty = null,Object? previous = freezed,}) {
  return _then(WantedRoundModel(
roundNumber: null == roundNumber ? _self.roundNumber : roundNumber // ignore: cast_nullable_to_non_nullable
as int,totalRounds: null == totalRounds ? _self.totalRounds : totalRounds // ignore: cast_nullable_to_non_nullable
as int,wantedParticipantId: null == wantedParticipantId ? _self.wantedParticipantId : wantedParticipantId // ignore: cast_nullable_to_non_nullable
as int,startedAt: null == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as String,gameStartedAt: freezed == gameStartedAt ? _self.gameStartedAt : gameStartedAt // ignore: cast_nullable_to_non_nullable
as String?,bounty: null == bounty ? _self.bounty : bounty // ignore: cast_nullable_to_non_nullable
as int,previous: freezed == previous ? _self.previous : previous // ignore: cast_nullable_to_non_nullable
as WantedPreviousRound?,
  ));
}
/// Create a copy of WantedRoundModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WantedPreviousRoundCopyWith<$Res>? get previous {
    if (_self.previous == null) {
    return null;
  }

  return $WantedPreviousRoundCopyWith<$Res>(_self.previous!, (value) {
    return _then(_self.copyWith(previous: value));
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int roundNumber,  int totalRounds,  int wantedParticipantId,  String startedAt,  String? gameStartedAt,  int bounty,  WantedPreviousRound? previous)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WantedRoundModel() when $default != null:
return $default(_that.roundNumber,_that.totalRounds,_that.wantedParticipantId,_that.startedAt,_that.gameStartedAt,_that.bounty,_that.previous);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int roundNumber,  int totalRounds,  int wantedParticipantId,  String startedAt,  String? gameStartedAt,  int bounty,  WantedPreviousRound? previous)  $default,) {final _that = this;
switch (_that) {
case _WantedRoundModel():
return $default(_that.roundNumber,_that.totalRounds,_that.wantedParticipantId,_that.startedAt,_that.gameStartedAt,_that.bounty,_that.previous);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int roundNumber,  int totalRounds,  int wantedParticipantId,  String startedAt,  String? gameStartedAt,  int bounty,  WantedPreviousRound? previous)?  $default,) {final _that = this;
switch (_that) {
case _WantedRoundModel() when $default != null:
return $default(_that.roundNumber,_that.totalRounds,_that.wantedParticipantId,_that.startedAt,_that.gameStartedAt,_that.bounty,_that.previous);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WantedRoundModel implements WantedRoundModel {
  const _WantedRoundModel({required this.roundNumber, required this.totalRounds, required this.wantedParticipantId, required this.startedAt, this.gameStartedAt, this.bounty = 0, this.previous});
  factory _WantedRoundModel.fromJson(Map<String, dynamic> json) => _$WantedRoundModelFromJson(json);

@override final  int roundNumber;
@override final  int totalRounds;
/// 이번 판의 수배범. 나머지는 모두 보안관이다
@override final  int wantedParticipantId;
/// 이번 판 시작 시각 (ISO-8601)
@override final  String startedAt;
/// 게임 전체(1판) 시작 시각
@override final  String? gameStartedAt;
@override@JsonKey() final  int bounty;
/// 지난 판 결과. 첫 판과 상태 조회에는 없다
@override final  WantedPreviousRound? previous;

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
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WantedRoundModel&&(identical(other.roundNumber, roundNumber) || other.roundNumber == roundNumber)&&(identical(other.totalRounds, totalRounds) || other.totalRounds == totalRounds)&&(identical(other.wantedParticipantId, wantedParticipantId) || other.wantedParticipantId == wantedParticipantId)&&(identical(other.startedAt, startedAt) || other.startedAt == startedAt)&&(identical(other.gameStartedAt, gameStartedAt) || other.gameStartedAt == gameStartedAt)&&(identical(other.bounty, bounty) || other.bounty == bounty)&&(identical(other.previous, previous) || other.previous == previous));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,roundNumber,totalRounds,wantedParticipantId,startedAt,gameStartedAt,bounty,previous);
}

@override
String toString() {
    return 'WantedRoundModel(roundNumber: $roundNumber, totalRounds: $totalRounds, wantedParticipantId: $wantedParticipantId, startedAt: $startedAt, gameStartedAt: $gameStartedAt, bounty: $bounty, previous: $previous)';
}


}

/// @nodoc
abstract mixin class _$WantedRoundModelCopyWith<$Res> implements $WantedRoundModelCopyWith<$Res> {
  factory _$WantedRoundModelCopyWith(_WantedRoundModel value, $Res Function(_WantedRoundModel) _then) = __$WantedRoundModelCopyWithImpl;
@override @useResult
$Res call({
 int roundNumber, int totalRounds, int wantedParticipantId, String startedAt, String? gameStartedAt, int bounty, WantedPreviousRound? previous
});


@override $WantedPreviousRoundCopyWith<$Res>? get previous;

}
/// @nodoc
class __$WantedRoundModelCopyWithImpl<$Res>
    implements _$WantedRoundModelCopyWith<$Res> {
  __$WantedRoundModelCopyWithImpl(this._self, this._then);

  final _WantedRoundModel _self;
  final $Res Function(_WantedRoundModel) _then;

/// Create a copy of WantedRoundModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? roundNumber = null,Object? totalRounds = null,Object? wantedParticipantId = null,Object? startedAt = null,Object? gameStartedAt = freezed,Object? bounty = null,Object? previous = freezed,}) {
  return _then(_WantedRoundModel(
roundNumber: null == roundNumber ? _self.roundNumber : roundNumber // ignore: cast_nullable_to_non_nullable
as int,totalRounds: null == totalRounds ? _self.totalRounds : totalRounds // ignore: cast_nullable_to_non_nullable
as int,wantedParticipantId: null == wantedParticipantId ? _self.wantedParticipantId : wantedParticipantId // ignore: cast_nullable_to_non_nullable
as int,startedAt: null == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as String,gameStartedAt: freezed == gameStartedAt ? _self.gameStartedAt : gameStartedAt // ignore: cast_nullable_to_non_nullable
as String?,bounty: null == bounty ? _self.bounty : bounty // ignore: cast_nullable_to_non_nullable
as int,previous: freezed == previous ? _self.previous : previous // ignore: cast_nullable_to_non_nullable
as WantedPreviousRound?,
  ));
}

/// Create a copy of WantedRoundModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WantedPreviousRoundCopyWith<$Res>? get previous {
    if (_self.previous == null) {
    return null;
  }

  return $WantedPreviousRoundCopyWith<$Res>(_self.previous!, (value) {
    return _then(_self.copyWith(previous: value));
  });
}
}


/// @nodoc
mixin _$WantedPreviousRound {

 int get roundNumber;/// 수배범을 잡은 보안관. 잡히지 않고 끝났으면 null
 int? get winnerParticipantId; String get reason;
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
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WantedPreviousRound&&(identical(other.roundNumber, _this.roundNumber) || other.roundNumber == _this.roundNumber)&&(identical(other.winnerParticipantId, _this.winnerParticipantId) || other.winnerParticipantId == _this.winnerParticipantId)&&(identical(other.reason, _this.reason) || other.reason == _this.reason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WantedPreviousRound;
  return Object.hash(runtimeType,_this.roundNumber,_this.winnerParticipantId,_this.reason);
}

@override
String toString() {
  final _this = this as WantedPreviousRound;
  return 'WantedPreviousRound(roundNumber: ${_this.roundNumber}, winnerParticipantId: ${_this.winnerParticipantId}, reason: ${_this.reason})';
}


}

/// @nodoc
abstract mixin class $WantedPreviousRoundCopyWith<$Res>  {
  factory $WantedPreviousRoundCopyWith(WantedPreviousRound value, $Res Function(WantedPreviousRound) _then) = _$WantedPreviousRoundCopyWithImpl;
@useResult
$Res call({
 int roundNumber, int? winnerParticipantId, String reason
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
@pragma('vm:prefer-inline') @override $Res call({Object? roundNumber = null,Object? winnerParticipantId = freezed,Object? reason = null,}) {
  return _then(WantedPreviousRound(
roundNumber: null == roundNumber ? _self.roundNumber : roundNumber // ignore: cast_nullable_to_non_nullable
as int,winnerParticipantId: freezed == winnerParticipantId ? _self.winnerParticipantId : winnerParticipantId // ignore: cast_nullable_to_non_nullable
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int roundNumber,  int? winnerParticipantId,  String reason)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WantedPreviousRound() when $default != null:
return $default(_that.roundNumber,_that.winnerParticipantId,_that.reason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int roundNumber,  int? winnerParticipantId,  String reason)  $default,) {final _that = this;
switch (_that) {
case _WantedPreviousRound():
return $default(_that.roundNumber,_that.winnerParticipantId,_that.reason);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int roundNumber,  int? winnerParticipantId,  String reason)?  $default,) {final _that = this;
switch (_that) {
case _WantedPreviousRound() when $default != null:
return $default(_that.roundNumber,_that.winnerParticipantId,_that.reason);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WantedPreviousRound implements WantedPreviousRound {
  const _WantedPreviousRound({required this.roundNumber, this.winnerParticipantId, this.reason = ''});
  factory _WantedPreviousRound.fromJson(Map<String, dynamic> json) => _$WantedPreviousRoundFromJson(json);

@override final  int roundNumber;
/// 수배범을 잡은 보안관. 잡히지 않고 끝났으면 null
@override final  int? winnerParticipantId;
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
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WantedPreviousRound&&(identical(other.roundNumber, roundNumber) || other.roundNumber == roundNumber)&&(identical(other.winnerParticipantId, winnerParticipantId) || other.winnerParticipantId == winnerParticipantId)&&(identical(other.reason, reason) || other.reason == reason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,roundNumber,winnerParticipantId,reason);
}

@override
String toString() {
    return 'WantedPreviousRound(roundNumber: $roundNumber, winnerParticipantId: $winnerParticipantId, reason: $reason)';
}


}

/// @nodoc
abstract mixin class _$WantedPreviousRoundCopyWith<$Res> implements $WantedPreviousRoundCopyWith<$Res> {
  factory _$WantedPreviousRoundCopyWith(_WantedPreviousRound value, $Res Function(_WantedPreviousRound) _then) = __$WantedPreviousRoundCopyWithImpl;
@override @useResult
$Res call({
 int roundNumber, int? winnerParticipantId, String reason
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
@override @pragma('vm:prefer-inline') $Res call({Object? roundNumber = null,Object? winnerParticipantId = freezed,Object? reason = null,}) {
  return _then(_WantedPreviousRound(
roundNumber: null == roundNumber ? _self.roundNumber : roundNumber // ignore: cast_nullable_to_non_nullable
as int,winnerParticipantId: freezed == winnerParticipantId ? _self.winnerParticipantId : winnerParticipantId // ignore: cast_nullable_to_non_nullable
as int?,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
