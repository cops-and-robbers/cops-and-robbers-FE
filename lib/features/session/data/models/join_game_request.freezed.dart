// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'join_game_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$JoinGameRequest {

/// 초대 코드
 String get inviteCode;/// 이 앱이 현상수배를 지원한다는 표시 — 서버가 구버전 앱을 거르는 데 쓴다
 bool get supportsWanted;
/// Create a copy of JoinGameRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JoinGameRequestCopyWith<JoinGameRequest> get copyWith => _$JoinGameRequestCopyWithImpl<JoinGameRequest>(this as JoinGameRequest, _$identity);

  /// Serializes this JoinGameRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as JoinGameRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is JoinGameRequest&&(identical(other.inviteCode, _this.inviteCode) || other.inviteCode == _this.inviteCode)&&(identical(other.supportsWanted, _this.supportsWanted) || other.supportsWanted == _this.supportsWanted));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as JoinGameRequest;
  return Object.hash(runtimeType,_this.inviteCode,_this.supportsWanted);
}

@override
String toString() {
  final _this = this as JoinGameRequest;
  return 'JoinGameRequest(inviteCode: ${_this.inviteCode}, supportsWanted: ${_this.supportsWanted})';
}


}

/// @nodoc
abstract mixin class $JoinGameRequestCopyWith<$Res>  {
  factory $JoinGameRequestCopyWith(JoinGameRequest value, $Res Function(JoinGameRequest) _then) = _$JoinGameRequestCopyWithImpl;
@useResult
$Res call({
 String inviteCode, bool supportsWanted
});




}
/// @nodoc
class _$JoinGameRequestCopyWithImpl<$Res>
    implements $JoinGameRequestCopyWith<$Res> {
  _$JoinGameRequestCopyWithImpl(this._self, this._then);

  final JoinGameRequest _self;
  final $Res Function(JoinGameRequest) _then;

/// Create a copy of JoinGameRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? inviteCode = null,Object? supportsWanted = null,}) {
  return _then(JoinGameRequest(
inviteCode: null == inviteCode ? _self.inviteCode : inviteCode // ignore: cast_nullable_to_non_nullable
as String,supportsWanted: null == supportsWanted ? _self.supportsWanted : supportsWanted // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [JoinGameRequest].
extension JoinGameRequestPatterns on JoinGameRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _JoinGameRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _JoinGameRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _JoinGameRequest value)  $default,){
final _that = this;
switch (_that) {
case _JoinGameRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _JoinGameRequest value)?  $default,){
final _that = this;
switch (_that) {
case _JoinGameRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String inviteCode,  bool supportsWanted)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _JoinGameRequest() when $default != null:
return $default(_that.inviteCode,_that.supportsWanted);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String inviteCode,  bool supportsWanted)  $default,) {final _that = this;
switch (_that) {
case _JoinGameRequest():
return $default(_that.inviteCode,_that.supportsWanted);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String inviteCode,  bool supportsWanted)?  $default,) {final _that = this;
switch (_that) {
case _JoinGameRequest() when $default != null:
return $default(_that.inviteCode,_that.supportsWanted);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _JoinGameRequest implements JoinGameRequest {
  const _JoinGameRequest({required this.inviteCode, this.supportsWanted = true});
  factory _JoinGameRequest.fromJson(Map<String, dynamic> json) => _$JoinGameRequestFromJson(json);

/// 초대 코드
@override final  String inviteCode;
/// 이 앱이 현상수배를 지원한다는 표시 — 서버가 구버전 앱을 거르는 데 쓴다
@override@JsonKey() final  bool supportsWanted;

/// Create a copy of JoinGameRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$JoinGameRequestCopyWith<_JoinGameRequest> get copyWith => __$JoinGameRequestCopyWithImpl<_JoinGameRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$JoinGameRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _JoinGameRequest&&(identical(other.inviteCode, inviteCode) || other.inviteCode == inviteCode)&&(identical(other.supportsWanted, supportsWanted) || other.supportsWanted == supportsWanted));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,inviteCode,supportsWanted);
}

@override
String toString() {
    return 'JoinGameRequest(inviteCode: $inviteCode, supportsWanted: $supportsWanted)';
}


}

/// @nodoc
abstract mixin class _$JoinGameRequestCopyWith<$Res> implements $JoinGameRequestCopyWith<$Res> {
  factory _$JoinGameRequestCopyWith(_JoinGameRequest value, $Res Function(_JoinGameRequest) _then) = __$JoinGameRequestCopyWithImpl;
@override @useResult
$Res call({
 String inviteCode, bool supportsWanted
});




}
/// @nodoc
class __$JoinGameRequestCopyWithImpl<$Res>
    implements _$JoinGameRequestCopyWith<$Res> {
  __$JoinGameRequestCopyWithImpl(this._self, this._then);

  final _JoinGameRequest _self;
  final $Res Function(_JoinGameRequest) _then;

/// Create a copy of JoinGameRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? inviteCode = null,Object? supportsWanted = null,}) {
  return _then(_JoinGameRequest(
inviteCode: null == inviteCode ? _self.inviteCode : inviteCode // ignore: cast_nullable_to_non_nullable
as String,supportsWanted: null == supportsWanted ? _self.supportsWanted : supportsWanted // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
