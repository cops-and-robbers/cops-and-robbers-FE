// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_session_result.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CreateSessionResult {

/// 게임 세션 ID
 int get gameId;/// 초대 코드 (예: "ABC123")
 String get inviteCode;/// 세션 상태 (예: "WAITING")
 String get status;/// 최대 참가 인원
 int get maxParticipants;/// 위치 공개 주기 (분)
 int get locationRevealIntervalMinutes;/// 생성 시각 (단말 local 기준으로 정규화됨)
 DateTime get createdAt;
/// Create a copy of CreateSessionResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateSessionResultCopyWith<CreateSessionResult> get copyWith => _$CreateSessionResultCopyWithImpl<CreateSessionResult>(this as CreateSessionResult, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CreateSessionResult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateSessionResult&&(identical(other.gameId, _this.gameId) || other.gameId == _this.gameId)&&(identical(other.inviteCode, _this.inviteCode) || other.inviteCode == _this.inviteCode)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.maxParticipants, _this.maxParticipants) || other.maxParticipants == _this.maxParticipants)&&(identical(other.locationRevealIntervalMinutes, _this.locationRevealIntervalMinutes) || other.locationRevealIntervalMinutes == _this.locationRevealIntervalMinutes)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}


@override
int get hashCode {
  final _this = this as CreateSessionResult;
  return Object.hash(runtimeType,_this.gameId,_this.inviteCode,_this.status,_this.maxParticipants,_this.locationRevealIntervalMinutes,_this.createdAt);
}

@override
String toString() {
  final _this = this as CreateSessionResult;
  return 'CreateSessionResult(gameId: ${_this.gameId}, inviteCode: ${_this.inviteCode}, status: ${_this.status}, maxParticipants: ${_this.maxParticipants}, locationRevealIntervalMinutes: ${_this.locationRevealIntervalMinutes}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $CreateSessionResultCopyWith<$Res>  {
  factory $CreateSessionResultCopyWith(CreateSessionResult value, $Res Function(CreateSessionResult) _then) = _$CreateSessionResultCopyWithImpl;
@useResult
$Res call({
 int gameId, String inviteCode, String status, int maxParticipants, int locationRevealIntervalMinutes, DateTime createdAt
});




}
/// @nodoc
class _$CreateSessionResultCopyWithImpl<$Res>
    implements $CreateSessionResultCopyWith<$Res> {
  _$CreateSessionResultCopyWithImpl(this._self, this._then);

  final CreateSessionResult _self;
  final $Res Function(CreateSessionResult) _then;

/// Create a copy of CreateSessionResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? gameId = null,Object? inviteCode = null,Object? status = null,Object? maxParticipants = null,Object? locationRevealIntervalMinutes = null,Object? createdAt = null,}) {
  return _then(CreateSessionResult(
gameId: null == gameId ? _self.gameId : gameId // ignore: cast_nullable_to_non_nullable
as int,inviteCode: null == inviteCode ? _self.inviteCode : inviteCode // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,maxParticipants: null == maxParticipants ? _self.maxParticipants : maxParticipants // ignore: cast_nullable_to_non_nullable
as int,locationRevealIntervalMinutes: null == locationRevealIntervalMinutes ? _self.locationRevealIntervalMinutes : locationRevealIntervalMinutes // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [CreateSessionResult].
extension CreateSessionResultPatterns on CreateSessionResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreateSessionResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreateSessionResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreateSessionResult value)  $default,){
final _that = this;
switch (_that) {
case _CreateSessionResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreateSessionResult value)?  $default,){
final _that = this;
switch (_that) {
case _CreateSessionResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int gameId,  String inviteCode,  String status,  int maxParticipants,  int locationRevealIntervalMinutes,  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreateSessionResult() when $default != null:
return $default(_that.gameId,_that.inviteCode,_that.status,_that.maxParticipants,_that.locationRevealIntervalMinutes,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int gameId,  String inviteCode,  String status,  int maxParticipants,  int locationRevealIntervalMinutes,  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _CreateSessionResult():
return $default(_that.gameId,_that.inviteCode,_that.status,_that.maxParticipants,_that.locationRevealIntervalMinutes,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int gameId,  String inviteCode,  String status,  int maxParticipants,  int locationRevealIntervalMinutes,  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _CreateSessionResult() when $default != null:
return $default(_that.gameId,_that.inviteCode,_that.status,_that.maxParticipants,_that.locationRevealIntervalMinutes,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc


class _CreateSessionResult implements CreateSessionResult {
  const _CreateSessionResult({required this.gameId, required this.inviteCode, required this.status, required this.maxParticipants, required this.locationRevealIntervalMinutes, required this.createdAt});
  

/// 게임 세션 ID
@override final  int gameId;
/// 초대 코드 (예: "ABC123")
@override final  String inviteCode;
/// 세션 상태 (예: "WAITING")
@override final  String status;
/// 최대 참가 인원
@override final  int maxParticipants;
/// 위치 공개 주기 (분)
@override final  int locationRevealIntervalMinutes;
/// 생성 시각 (단말 local 기준으로 정규화됨)
@override final  DateTime createdAt;

/// Create a copy of CreateSessionResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateSessionResultCopyWith<_CreateSessionResult> get copyWith => __$CreateSessionResultCopyWithImpl<_CreateSessionResult>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateSessionResult&&(identical(other.gameId, gameId) || other.gameId == gameId)&&(identical(other.inviteCode, inviteCode) || other.inviteCode == inviteCode)&&(identical(other.status, status) || other.status == status)&&(identical(other.maxParticipants, maxParticipants) || other.maxParticipants == maxParticipants)&&(identical(other.locationRevealIntervalMinutes, locationRevealIntervalMinutes) || other.locationRevealIntervalMinutes == locationRevealIntervalMinutes)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,gameId,inviteCode,status,maxParticipants,locationRevealIntervalMinutes,createdAt);
}

@override
String toString() {
    return 'CreateSessionResult(gameId: $gameId, inviteCode: $inviteCode, status: $status, maxParticipants: $maxParticipants, locationRevealIntervalMinutes: $locationRevealIntervalMinutes, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$CreateSessionResultCopyWith<$Res> implements $CreateSessionResultCopyWith<$Res> {
  factory _$CreateSessionResultCopyWith(_CreateSessionResult value, $Res Function(_CreateSessionResult) _then) = __$CreateSessionResultCopyWithImpl;
@override @useResult
$Res call({
 int gameId, String inviteCode, String status, int maxParticipants, int locationRevealIntervalMinutes, DateTime createdAt
});




}
/// @nodoc
class __$CreateSessionResultCopyWithImpl<$Res>
    implements _$CreateSessionResultCopyWith<$Res> {
  __$CreateSessionResultCopyWithImpl(this._self, this._then);

  final _CreateSessionResult _self;
  final $Res Function(_CreateSessionResult) _then;

/// Create a copy of CreateSessionResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? gameId = null,Object? inviteCode = null,Object? status = null,Object? maxParticipants = null,Object? locationRevealIntervalMinutes = null,Object? createdAt = null,}) {
  return _then(_CreateSessionResult(
gameId: null == gameId ? _self.gameId : gameId // ignore: cast_nullable_to_non_nullable
as int,inviteCode: null == inviteCode ? _self.inviteCode : inviteCode // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,maxParticipants: null == maxParticipants ? _self.maxParticipants : maxParticipants // ignore: cast_nullable_to_non_nullable
as int,locationRevealIntervalMinutes: null == locationRevealIntervalMinutes ? _self.locationRevealIntervalMinutes : locationRevealIntervalMinutes // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
