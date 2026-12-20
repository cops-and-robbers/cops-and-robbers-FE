// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'radio_session_provider.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RadioSessionState {

 RadioStatus get status;/// 내가 버튼을 누르고 말하는 중
 bool get isTalking;/// 다른 경찰이 발언권을 쥐고 있으면 그 참가자 ID
 String? get speakerIdentity;/// 마이크가 올라가 있어 누르면 바로 말할 수 있다. false면 첫 누름에 권한을 묻는다.
 bool get isMicReady;
/// Create a copy of RadioSessionState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RadioSessionStateCopyWith<RadioSessionState> get copyWith => _$RadioSessionStateCopyWithImpl<RadioSessionState>(this as RadioSessionState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as RadioSessionState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RadioSessionState&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.isTalking, _this.isTalking) || other.isTalking == _this.isTalking)&&(identical(other.speakerIdentity, _this.speakerIdentity) || other.speakerIdentity == _this.speakerIdentity)&&(identical(other.isMicReady, _this.isMicReady) || other.isMicReady == _this.isMicReady));
}


@override
int get hashCode {
  final _this = this as RadioSessionState;
  return Object.hash(runtimeType,_this.status,_this.isTalking,_this.speakerIdentity,_this.isMicReady);
}

@override
String toString() {
  final _this = this as RadioSessionState;
  return 'RadioSessionState(status: ${_this.status}, isTalking: ${_this.isTalking}, speakerIdentity: ${_this.speakerIdentity}, isMicReady: ${_this.isMicReady})';
}


}

/// @nodoc
abstract mixin class $RadioSessionStateCopyWith<$Res>  {
  factory $RadioSessionStateCopyWith(RadioSessionState value, $Res Function(RadioSessionState) _then) = _$RadioSessionStateCopyWithImpl;
@useResult
$Res call({
 RadioStatus status, bool isTalking, String? speakerIdentity, bool isMicReady
});




}
/// @nodoc
class _$RadioSessionStateCopyWithImpl<$Res>
    implements $RadioSessionStateCopyWith<$Res> {
  _$RadioSessionStateCopyWithImpl(this._self, this._then);

  final RadioSessionState _self;
  final $Res Function(RadioSessionState) _then;

/// Create a copy of RadioSessionState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? isTalking = null,Object? speakerIdentity = freezed,Object? isMicReady = null,}) {
  return _then(RadioSessionState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as RadioStatus,isTalking: null == isTalking ? _self.isTalking : isTalking // ignore: cast_nullable_to_non_nullable
as bool,speakerIdentity: freezed == speakerIdentity ? _self.speakerIdentity : speakerIdentity // ignore: cast_nullable_to_non_nullable
as String?,isMicReady: null == isMicReady ? _self.isMicReady : isMicReady // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [RadioSessionState].
extension RadioSessionStatePatterns on RadioSessionState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RadioSessionState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RadioSessionState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RadioSessionState value)  $default,){
final _that = this;
switch (_that) {
case _RadioSessionState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RadioSessionState value)?  $default,){
final _that = this;
switch (_that) {
case _RadioSessionState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( RadioStatus status,  bool isTalking,  String? speakerIdentity,  bool isMicReady)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RadioSessionState() when $default != null:
return $default(_that.status,_that.isTalking,_that.speakerIdentity,_that.isMicReady);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( RadioStatus status,  bool isTalking,  String? speakerIdentity,  bool isMicReady)  $default,) {final _that = this;
switch (_that) {
case _RadioSessionState():
return $default(_that.status,_that.isTalking,_that.speakerIdentity,_that.isMicReady);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( RadioStatus status,  bool isTalking,  String? speakerIdentity,  bool isMicReady)?  $default,) {final _that = this;
switch (_that) {
case _RadioSessionState() when $default != null:
return $default(_that.status,_that.isTalking,_that.speakerIdentity,_that.isMicReady);case _:
  return null;

}
}

}

/// @nodoc


class _RadioSessionState implements RadioSessionState {
  const _RadioSessionState({this.status = RadioStatus.off, this.isTalking = false, this.speakerIdentity, this.isMicReady = false});
  

@override@JsonKey() final  RadioStatus status;
/// 내가 버튼을 누르고 말하는 중
@override@JsonKey() final  bool isTalking;
/// 다른 경찰이 발언권을 쥐고 있으면 그 참가자 ID
@override final  String? speakerIdentity;
/// 마이크가 올라가 있어 누르면 바로 말할 수 있다. false면 첫 누름에 권한을 묻는다.
@override@JsonKey() final  bool isMicReady;

/// Create a copy of RadioSessionState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RadioSessionStateCopyWith<_RadioSessionState> get copyWith => __$RadioSessionStateCopyWithImpl<_RadioSessionState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RadioSessionState&&(identical(other.status, status) || other.status == status)&&(identical(other.isTalking, isTalking) || other.isTalking == isTalking)&&(identical(other.speakerIdentity, speakerIdentity) || other.speakerIdentity == speakerIdentity)&&(identical(other.isMicReady, isMicReady) || other.isMicReady == isMicReady));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,isTalking,speakerIdentity,isMicReady);
}

@override
String toString() {
    return 'RadioSessionState(status: $status, isTalking: $isTalking, speakerIdentity: $speakerIdentity, isMicReady: $isMicReady)';
}


}

/// @nodoc
abstract mixin class _$RadioSessionStateCopyWith<$Res> implements $RadioSessionStateCopyWith<$Res> {
  factory _$RadioSessionStateCopyWith(_RadioSessionState value, $Res Function(_RadioSessionState) _then) = __$RadioSessionStateCopyWithImpl;
@override @useResult
$Res call({
 RadioStatus status, bool isTalking, String? speakerIdentity, bool isMicReady
});




}
/// @nodoc
class __$RadioSessionStateCopyWithImpl<$Res>
    implements _$RadioSessionStateCopyWith<$Res> {
  __$RadioSessionStateCopyWithImpl(this._self, this._then);

  final _RadioSessionState _self;
  final $Res Function(_RadioSessionState) _then;

/// Create a copy of RadioSessionState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? isTalking = null,Object? speakerIdentity = freezed,Object? isMicReady = null,}) {
  return _then(_RadioSessionState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as RadioStatus,isTalking: null == isTalking ? _self.isTalking : isTalking // ignore: cast_nullable_to_non_nullable
as bool,speakerIdentity: freezed == speakerIdentity ? _self.speakerIdentity : speakerIdentity // ignore: cast_nullable_to_non_nullable
as String?,isMicReady: null == isMicReady ? _self.isMicReady : isMicReady // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
