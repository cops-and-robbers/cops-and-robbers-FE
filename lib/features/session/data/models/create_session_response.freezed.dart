// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_session_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CreateSessionResponse {

/// 게임 세션 ID
 int get gameId;/// 초대 코드 (예: "ABC123")
 String get inviteCode;/// 세션 상태 (예: "WAITING")
 String get status;/// 라운드 시간 (분)
 int get roundDurationMinutes;/// 위치 공개 주기 (분)
 int get locationRevealIntervalMinutes;/// 경찰 대기 시간 (분)
 int get policeWaitMinutes;/// 최대 참가자 수
 int get maxParticipants;/// 생성 시각 (v2.7.0부터 `+09:00` timezone suffix 포함 ISO 8601)
///
/// `fromJson`은 json_serializable 기본 동작으로 String → DateTime 파싱.
/// `toJson`은 UTC로 강제 변환하여 ISO 8601 + `Z` suffix를 보장
/// (로컬 DateTime 직렬화 시 timezone 정보가 누락되는 문제 방지).
@JsonKey(toJson: _dateTimeToIso) DateTime get createdAt;
/// Create a copy of CreateSessionResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateSessionResponseCopyWith<CreateSessionResponse> get copyWith => _$CreateSessionResponseCopyWithImpl<CreateSessionResponse>(this as CreateSessionResponse, _$identity);

  /// Serializes this CreateSessionResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CreateSessionResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateSessionResponse&&(identical(other.gameId, _this.gameId) || other.gameId == _this.gameId)&&(identical(other.inviteCode, _this.inviteCode) || other.inviteCode == _this.inviteCode)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.roundDurationMinutes, _this.roundDurationMinutes) || other.roundDurationMinutes == _this.roundDurationMinutes)&&(identical(other.locationRevealIntervalMinutes, _this.locationRevealIntervalMinutes) || other.locationRevealIntervalMinutes == _this.locationRevealIntervalMinutes)&&(identical(other.policeWaitMinutes, _this.policeWaitMinutes) || other.policeWaitMinutes == _this.policeWaitMinutes)&&(identical(other.maxParticipants, _this.maxParticipants) || other.maxParticipants == _this.maxParticipants)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CreateSessionResponse;
  return Object.hash(runtimeType,_this.gameId,_this.inviteCode,_this.status,_this.roundDurationMinutes,_this.locationRevealIntervalMinutes,_this.policeWaitMinutes,_this.maxParticipants,_this.createdAt);
}

@override
String toString() {
  final _this = this as CreateSessionResponse;
  return 'CreateSessionResponse(gameId: ${_this.gameId}, inviteCode: ${_this.inviteCode}, status: ${_this.status}, roundDurationMinutes: ${_this.roundDurationMinutes}, locationRevealIntervalMinutes: ${_this.locationRevealIntervalMinutes}, policeWaitMinutes: ${_this.policeWaitMinutes}, maxParticipants: ${_this.maxParticipants}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $CreateSessionResponseCopyWith<$Res>  {
  factory $CreateSessionResponseCopyWith(CreateSessionResponse value, $Res Function(CreateSessionResponse) _then) = _$CreateSessionResponseCopyWithImpl;
@useResult
$Res call({
 int gameId, String inviteCode, String status, int roundDurationMinutes, int locationRevealIntervalMinutes, int policeWaitMinutes, int maxParticipants,@JsonKey(toJson: _dateTimeToIso) DateTime createdAt
});




}
/// @nodoc
class _$CreateSessionResponseCopyWithImpl<$Res>
    implements $CreateSessionResponseCopyWith<$Res> {
  _$CreateSessionResponseCopyWithImpl(this._self, this._then);

  final CreateSessionResponse _self;
  final $Res Function(CreateSessionResponse) _then;

/// Create a copy of CreateSessionResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? gameId = null,Object? inviteCode = null,Object? status = null,Object? roundDurationMinutes = null,Object? locationRevealIntervalMinutes = null,Object? policeWaitMinutes = null,Object? maxParticipants = null,Object? createdAt = null,}) {
  return _then(CreateSessionResponse(
gameId: null == gameId ? _self.gameId : gameId // ignore: cast_nullable_to_non_nullable
as int,inviteCode: null == inviteCode ? _self.inviteCode : inviteCode // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,roundDurationMinutes: null == roundDurationMinutes ? _self.roundDurationMinutes : roundDurationMinutes // ignore: cast_nullable_to_non_nullable
as int,locationRevealIntervalMinutes: null == locationRevealIntervalMinutes ? _self.locationRevealIntervalMinutes : locationRevealIntervalMinutes // ignore: cast_nullable_to_non_nullable
as int,policeWaitMinutes: null == policeWaitMinutes ? _self.policeWaitMinutes : policeWaitMinutes // ignore: cast_nullable_to_non_nullable
as int,maxParticipants: null == maxParticipants ? _self.maxParticipants : maxParticipants // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [CreateSessionResponse].
extension CreateSessionResponsePatterns on CreateSessionResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreateSessionResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreateSessionResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreateSessionResponse value)  $default,){
final _that = this;
switch (_that) {
case _CreateSessionResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreateSessionResponse value)?  $default,){
final _that = this;
switch (_that) {
case _CreateSessionResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int gameId,  String inviteCode,  String status,  int roundDurationMinutes,  int locationRevealIntervalMinutes,  int policeWaitMinutes,  int maxParticipants, @JsonKey(toJson: _dateTimeToIso)  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreateSessionResponse() when $default != null:
return $default(_that.gameId,_that.inviteCode,_that.status,_that.roundDurationMinutes,_that.locationRevealIntervalMinutes,_that.policeWaitMinutes,_that.maxParticipants,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int gameId,  String inviteCode,  String status,  int roundDurationMinutes,  int locationRevealIntervalMinutes,  int policeWaitMinutes,  int maxParticipants, @JsonKey(toJson: _dateTimeToIso)  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _CreateSessionResponse():
return $default(_that.gameId,_that.inviteCode,_that.status,_that.roundDurationMinutes,_that.locationRevealIntervalMinutes,_that.policeWaitMinutes,_that.maxParticipants,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int gameId,  String inviteCode,  String status,  int roundDurationMinutes,  int locationRevealIntervalMinutes,  int policeWaitMinutes,  int maxParticipants, @JsonKey(toJson: _dateTimeToIso)  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _CreateSessionResponse() when $default != null:
return $default(_that.gameId,_that.inviteCode,_that.status,_that.roundDurationMinutes,_that.locationRevealIntervalMinutes,_that.policeWaitMinutes,_that.maxParticipants,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CreateSessionResponse implements CreateSessionResponse {
  const _CreateSessionResponse({required this.gameId, required this.inviteCode, required this.status, required this.roundDurationMinutes, required this.locationRevealIntervalMinutes, required this.policeWaitMinutes, required this.maxParticipants, @JsonKey(toJson: _dateTimeToIso) required this.createdAt});
  factory _CreateSessionResponse.fromJson(Map<String, dynamic> json) => _$CreateSessionResponseFromJson(json);

/// 게임 세션 ID
@override final  int gameId;
/// 초대 코드 (예: "ABC123")
@override final  String inviteCode;
/// 세션 상태 (예: "WAITING")
@override final  String status;
/// 라운드 시간 (분)
@override final  int roundDurationMinutes;
/// 위치 공개 주기 (분)
@override final  int locationRevealIntervalMinutes;
/// 경찰 대기 시간 (분)
@override final  int policeWaitMinutes;
/// 최대 참가자 수
@override final  int maxParticipants;
/// 생성 시각 (v2.7.0부터 `+09:00` timezone suffix 포함 ISO 8601)
///
/// `fromJson`은 json_serializable 기본 동작으로 String → DateTime 파싱.
/// `toJson`은 UTC로 강제 변환하여 ISO 8601 + `Z` suffix를 보장
/// (로컬 DateTime 직렬화 시 timezone 정보가 누락되는 문제 방지).
@override@JsonKey(toJson: _dateTimeToIso) final  DateTime createdAt;

/// Create a copy of CreateSessionResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateSessionResponseCopyWith<_CreateSessionResponse> get copyWith => __$CreateSessionResponseCopyWithImpl<_CreateSessionResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreateSessionResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateSessionResponse&&(identical(other.gameId, gameId) || other.gameId == gameId)&&(identical(other.inviteCode, inviteCode) || other.inviteCode == inviteCode)&&(identical(other.status, status) || other.status == status)&&(identical(other.roundDurationMinutes, roundDurationMinutes) || other.roundDurationMinutes == roundDurationMinutes)&&(identical(other.locationRevealIntervalMinutes, locationRevealIntervalMinutes) || other.locationRevealIntervalMinutes == locationRevealIntervalMinutes)&&(identical(other.policeWaitMinutes, policeWaitMinutes) || other.policeWaitMinutes == policeWaitMinutes)&&(identical(other.maxParticipants, maxParticipants) || other.maxParticipants == maxParticipants)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,gameId,inviteCode,status,roundDurationMinutes,locationRevealIntervalMinutes,policeWaitMinutes,maxParticipants,createdAt);
}

@override
String toString() {
    return 'CreateSessionResponse(gameId: $gameId, inviteCode: $inviteCode, status: $status, roundDurationMinutes: $roundDurationMinutes, locationRevealIntervalMinutes: $locationRevealIntervalMinutes, policeWaitMinutes: $policeWaitMinutes, maxParticipants: $maxParticipants, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$CreateSessionResponseCopyWith<$Res> implements $CreateSessionResponseCopyWith<$Res> {
  factory _$CreateSessionResponseCopyWith(_CreateSessionResponse value, $Res Function(_CreateSessionResponse) _then) = __$CreateSessionResponseCopyWithImpl;
@override @useResult
$Res call({
 int gameId, String inviteCode, String status, int roundDurationMinutes, int locationRevealIntervalMinutes, int policeWaitMinutes, int maxParticipants,@JsonKey(toJson: _dateTimeToIso) DateTime createdAt
});




}
/// @nodoc
class __$CreateSessionResponseCopyWithImpl<$Res>
    implements _$CreateSessionResponseCopyWith<$Res> {
  __$CreateSessionResponseCopyWithImpl(this._self, this._then);

  final _CreateSessionResponse _self;
  final $Res Function(_CreateSessionResponse) _then;

/// Create a copy of CreateSessionResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? gameId = null,Object? inviteCode = null,Object? status = null,Object? roundDurationMinutes = null,Object? locationRevealIntervalMinutes = null,Object? policeWaitMinutes = null,Object? maxParticipants = null,Object? createdAt = null,}) {
  return _then(_CreateSessionResponse(
gameId: null == gameId ? _self.gameId : gameId // ignore: cast_nullable_to_non_nullable
as int,inviteCode: null == inviteCode ? _self.inviteCode : inviteCode // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,roundDurationMinutes: null == roundDurationMinutes ? _self.roundDurationMinutes : roundDurationMinutes // ignore: cast_nullable_to_non_nullable
as int,locationRevealIntervalMinutes: null == locationRevealIntervalMinutes ? _self.locationRevealIntervalMinutes : locationRevealIntervalMinutes // ignore: cast_nullable_to_non_nullable
as int,policeWaitMinutes: null == policeWaitMinutes ? _self.policeWaitMinutes : policeWaitMinutes // ignore: cast_nullable_to_non_nullable
as int,maxParticipants: null == maxParticipants ? _self.maxParticipants : maxParticipants // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
