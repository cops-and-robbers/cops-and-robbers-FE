// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'community_chat_socket_provider.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CommunityChatSocketState implements DiagnosticableTreeMixin {

 CommunityChatConnectionState get connection;/// 자동 재연결 5회 실패 — 띠에 "다시 연결" 버튼을 준다.
 bool get reconnectExhausted;
/// Create a copy of CommunityChatSocketState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommunityChatSocketStateCopyWith<CommunityChatSocketState> get copyWith => _$CommunityChatSocketStateCopyWithImpl<CommunityChatSocketState>(this as CommunityChatSocketState, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as CommunityChatSocketState;
  properties
    ..add(DiagnosticsProperty('type', 'CommunityChatSocketState'))
    ..add(DiagnosticsProperty('connection', _this.connection))..add(DiagnosticsProperty('reconnectExhausted', _this.reconnectExhausted));
}

@override
bool operator ==(Object other) {
  final _this = this as CommunityChatSocketState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CommunityChatSocketState&&(identical(other.connection, _this.connection) || other.connection == _this.connection)&&(identical(other.reconnectExhausted, _this.reconnectExhausted) || other.reconnectExhausted == _this.reconnectExhausted));
}


@override
int get hashCode {
  final _this = this as CommunityChatSocketState;
  return Object.hash(runtimeType,_this.connection,_this.reconnectExhausted);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as CommunityChatSocketState;
  return 'CommunityChatSocketState(connection: ${_this.connection}, reconnectExhausted: ${_this.reconnectExhausted})';
}


}

/// @nodoc
abstract mixin class $CommunityChatSocketStateCopyWith<$Res>  {
  factory $CommunityChatSocketStateCopyWith(CommunityChatSocketState value, $Res Function(CommunityChatSocketState) _then) = _$CommunityChatSocketStateCopyWithImpl;
@useResult
$Res call({
 CommunityChatConnectionState connection, bool reconnectExhausted
});




}
/// @nodoc
class _$CommunityChatSocketStateCopyWithImpl<$Res>
    implements $CommunityChatSocketStateCopyWith<$Res> {
  _$CommunityChatSocketStateCopyWithImpl(this._self, this._then);

  final CommunityChatSocketState _self;
  final $Res Function(CommunityChatSocketState) _then;

/// Create a copy of CommunityChatSocketState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? connection = null,Object? reconnectExhausted = null,}) {
  return _then(CommunityChatSocketState(
connection: null == connection ? _self.connection : connection // ignore: cast_nullable_to_non_nullable
as CommunityChatConnectionState,reconnectExhausted: null == reconnectExhausted ? _self.reconnectExhausted : reconnectExhausted // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [CommunityChatSocketState].
extension CommunityChatSocketStatePatterns on CommunityChatSocketState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CommunityChatSocketState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CommunityChatSocketState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CommunityChatSocketState value)  $default,){
final _that = this;
switch (_that) {
case _CommunityChatSocketState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CommunityChatSocketState value)?  $default,){
final _that = this;
switch (_that) {
case _CommunityChatSocketState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CommunityChatConnectionState connection,  bool reconnectExhausted)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CommunityChatSocketState() when $default != null:
return $default(_that.connection,_that.reconnectExhausted);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CommunityChatConnectionState connection,  bool reconnectExhausted)  $default,) {final _that = this;
switch (_that) {
case _CommunityChatSocketState():
return $default(_that.connection,_that.reconnectExhausted);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CommunityChatConnectionState connection,  bool reconnectExhausted)?  $default,) {final _that = this;
switch (_that) {
case _CommunityChatSocketState() when $default != null:
return $default(_that.connection,_that.reconnectExhausted);case _:
  return null;

}
}

}

/// @nodoc


class _CommunityChatSocketState with DiagnosticableTreeMixin implements CommunityChatSocketState {
  const _CommunityChatSocketState({this.connection = CommunityChatConnectionState.disconnected, this.reconnectExhausted = false});
  

@override@JsonKey() final  CommunityChatConnectionState connection;
/// 자동 재연결 5회 실패 — 띠에 "다시 연결" 버튼을 준다.
@override@JsonKey() final  bool reconnectExhausted;

/// Create a copy of CommunityChatSocketState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CommunityChatSocketStateCopyWith<_CommunityChatSocketState> get copyWith => __$CommunityChatSocketStateCopyWithImpl<_CommunityChatSocketState>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'CommunityChatSocketState'))
    ..add(DiagnosticsProperty('connection', connection))..add(DiagnosticsProperty('reconnectExhausted', reconnectExhausted));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CommunityChatSocketState&&(identical(other.connection, connection) || other.connection == connection)&&(identical(other.reconnectExhausted, reconnectExhausted) || other.reconnectExhausted == reconnectExhausted));
}


@override
int get hashCode {
    return Object.hash(runtimeType,connection,reconnectExhausted);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'CommunityChatSocketState(connection: $connection, reconnectExhausted: $reconnectExhausted)';
}


}

/// @nodoc
abstract mixin class _$CommunityChatSocketStateCopyWith<$Res> implements $CommunityChatSocketStateCopyWith<$Res> {
  factory _$CommunityChatSocketStateCopyWith(_CommunityChatSocketState value, $Res Function(_CommunityChatSocketState) _then) = __$CommunityChatSocketStateCopyWithImpl;
@override @useResult
$Res call({
 CommunityChatConnectionState connection, bool reconnectExhausted
});




}
/// @nodoc
class __$CommunityChatSocketStateCopyWithImpl<$Res>
    implements _$CommunityChatSocketStateCopyWith<$Res> {
  __$CommunityChatSocketStateCopyWithImpl(this._self, this._then);

  final _CommunityChatSocketState _self;
  final $Res Function(_CommunityChatSocketState) _then;

/// Create a copy of CommunityChatSocketState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? connection = null,Object? reconnectExhausted = null,}) {
  return _then(_CommunityChatSocketState(
connection: null == connection ? _self.connection : connection // ignore: cast_nullable_to_non_nullable
as CommunityChatConnectionState,reconnectExhausted: null == reconnectExhausted ? _self.reconnectExhausted : reconnectExhausted // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
