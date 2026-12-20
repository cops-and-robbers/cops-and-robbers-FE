// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'leave_game_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LeaveGameResponse {

/// 퇴장한 사용자 ID
 int get leftUserId;/// 남은 참여자 수
 int get remainingCount;
/// Create a copy of LeaveGameResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LeaveGameResponseCopyWith<LeaveGameResponse> get copyWith => _$LeaveGameResponseCopyWithImpl<LeaveGameResponse>(this as LeaveGameResponse, _$identity);

  /// Serializes this LeaveGameResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LeaveGameResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LeaveGameResponse&&(identical(other.leftUserId, _this.leftUserId) || other.leftUserId == _this.leftUserId)&&(identical(other.remainingCount, _this.remainingCount) || other.remainingCount == _this.remainingCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LeaveGameResponse;
  return Object.hash(runtimeType,_this.leftUserId,_this.remainingCount);
}

@override
String toString() {
  final _this = this as LeaveGameResponse;
  return 'LeaveGameResponse(leftUserId: ${_this.leftUserId}, remainingCount: ${_this.remainingCount})';
}


}

/// @nodoc
abstract mixin class $LeaveGameResponseCopyWith<$Res>  {
  factory $LeaveGameResponseCopyWith(LeaveGameResponse value, $Res Function(LeaveGameResponse) _then) = _$LeaveGameResponseCopyWithImpl;
@useResult
$Res call({
 int leftUserId, int remainingCount
});




}
/// @nodoc
class _$LeaveGameResponseCopyWithImpl<$Res>
    implements $LeaveGameResponseCopyWith<$Res> {
  _$LeaveGameResponseCopyWithImpl(this._self, this._then);

  final LeaveGameResponse _self;
  final $Res Function(LeaveGameResponse) _then;

/// Create a copy of LeaveGameResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? leftUserId = null,Object? remainingCount = null,}) {
  return _then(LeaveGameResponse(
leftUserId: null == leftUserId ? _self.leftUserId : leftUserId // ignore: cast_nullable_to_non_nullable
as int,remainingCount: null == remainingCount ? _self.remainingCount : remainingCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [LeaveGameResponse].
extension LeaveGameResponsePatterns on LeaveGameResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LeaveGameResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LeaveGameResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LeaveGameResponse value)  $default,){
final _that = this;
switch (_that) {
case _LeaveGameResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LeaveGameResponse value)?  $default,){
final _that = this;
switch (_that) {
case _LeaveGameResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int leftUserId,  int remainingCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LeaveGameResponse() when $default != null:
return $default(_that.leftUserId,_that.remainingCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int leftUserId,  int remainingCount)  $default,) {final _that = this;
switch (_that) {
case _LeaveGameResponse():
return $default(_that.leftUserId,_that.remainingCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int leftUserId,  int remainingCount)?  $default,) {final _that = this;
switch (_that) {
case _LeaveGameResponse() when $default != null:
return $default(_that.leftUserId,_that.remainingCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LeaveGameResponse implements LeaveGameResponse {
  const _LeaveGameResponse({required this.leftUserId, required this.remainingCount});
  factory _LeaveGameResponse.fromJson(Map<String, dynamic> json) => _$LeaveGameResponseFromJson(json);

/// 퇴장한 사용자 ID
@override final  int leftUserId;
/// 남은 참여자 수
@override final  int remainingCount;

/// Create a copy of LeaveGameResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LeaveGameResponseCopyWith<_LeaveGameResponse> get copyWith => __$LeaveGameResponseCopyWithImpl<_LeaveGameResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LeaveGameResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LeaveGameResponse&&(identical(other.leftUserId, leftUserId) || other.leftUserId == leftUserId)&&(identical(other.remainingCount, remainingCount) || other.remainingCount == remainingCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,leftUserId,remainingCount);
}

@override
String toString() {
    return 'LeaveGameResponse(leftUserId: $leftUserId, remainingCount: $remainingCount)';
}


}

/// @nodoc
abstract mixin class _$LeaveGameResponseCopyWith<$Res> implements $LeaveGameResponseCopyWith<$Res> {
  factory _$LeaveGameResponseCopyWith(_LeaveGameResponse value, $Res Function(_LeaveGameResponse) _then) = __$LeaveGameResponseCopyWithImpl;
@override @useResult
$Res call({
 int leftUserId, int remainingCount
});




}
/// @nodoc
class __$LeaveGameResponseCopyWithImpl<$Res>
    implements _$LeaveGameResponseCopyWith<$Res> {
  __$LeaveGameResponseCopyWithImpl(this._self, this._then);

  final _LeaveGameResponse _self;
  final $Res Function(_LeaveGameResponse) _then;

/// Create a copy of LeaveGameResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? leftUserId = null,Object? remainingCount = null,}) {
  return _then(_LeaveGameResponse(
leftUserId: null == leftUserId ? _self.leftUserId : leftUserId // ignore: cast_nullable_to_non_nullable
as int,remainingCount: null == remainingCount ? _self.remainingCount : remainingCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
