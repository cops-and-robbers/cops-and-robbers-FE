// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'chat_send_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChatSendRequest {

 String get message;/// "TEAM" 또는 "ALL"
 String get scope;
/// Create a copy of ChatSendRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChatSendRequestCopyWith<ChatSendRequest> get copyWith => _$ChatSendRequestCopyWithImpl<ChatSendRequest>(this as ChatSendRequest, _$identity);

  /// Serializes this ChatSendRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ChatSendRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatSendRequest&&(identical(other.message, _this.message) || other.message == _this.message)&&(identical(other.scope, _this.scope) || other.scope == _this.scope));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ChatSendRequest;
  return Object.hash(runtimeType,_this.message,_this.scope);
}

@override
String toString() {
  final _this = this as ChatSendRequest;
  return 'ChatSendRequest(message: ${_this.message}, scope: ${_this.scope})';
}


}

/// @nodoc
abstract mixin class $ChatSendRequestCopyWith<$Res>  {
  factory $ChatSendRequestCopyWith(ChatSendRequest value, $Res Function(ChatSendRequest) _then) = _$ChatSendRequestCopyWithImpl;
@useResult
$Res call({
 String message, String scope
});




}
/// @nodoc
class _$ChatSendRequestCopyWithImpl<$Res>
    implements $ChatSendRequestCopyWith<$Res> {
  _$ChatSendRequestCopyWithImpl(this._self, this._then);

  final ChatSendRequest _self;
  final $Res Function(ChatSendRequest) _then;

/// Create a copy of ChatSendRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? message = null,Object? scope = null,}) {
  return _then(ChatSendRequest(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,scope: null == scope ? _self.scope : scope // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ChatSendRequest].
extension ChatSendRequestPatterns on ChatSendRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChatSendRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChatSendRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChatSendRequest value)  $default,){
final _that = this;
switch (_that) {
case _ChatSendRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChatSendRequest value)?  $default,){
final _that = this;
switch (_that) {
case _ChatSendRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String message,  String scope)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChatSendRequest() when $default != null:
return $default(_that.message,_that.scope);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String message,  String scope)  $default,) {final _that = this;
switch (_that) {
case _ChatSendRequest():
return $default(_that.message,_that.scope);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String message,  String scope)?  $default,) {final _that = this;
switch (_that) {
case _ChatSendRequest() when $default != null:
return $default(_that.message,_that.scope);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ChatSendRequest implements ChatSendRequest {
  const _ChatSendRequest({required this.message, required this.scope});
  factory _ChatSendRequest.fromJson(Map<String, dynamic> json) => _$ChatSendRequestFromJson(json);

@override final  String message;
/// "TEAM" 또는 "ALL"
@override final  String scope;

/// Create a copy of ChatSendRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChatSendRequestCopyWith<_ChatSendRequest> get copyWith => __$ChatSendRequestCopyWithImpl<_ChatSendRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChatSendRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChatSendRequest&&(identical(other.message, message) || other.message == message)&&(identical(other.scope, scope) || other.scope == scope));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,message,scope);
}

@override
String toString() {
    return 'ChatSendRequest(message: $message, scope: $scope)';
}


}

/// @nodoc
abstract mixin class _$ChatSendRequestCopyWith<$Res> implements $ChatSendRequestCopyWith<$Res> {
  factory _$ChatSendRequestCopyWith(_ChatSendRequest value, $Res Function(_ChatSendRequest) _then) = __$ChatSendRequestCopyWithImpl;
@override @useResult
$Res call({
 String message, String scope
});




}
/// @nodoc
class __$ChatSendRequestCopyWithImpl<$Res>
    implements _$ChatSendRequestCopyWith<$Res> {
  __$ChatSendRequestCopyWithImpl(this._self, this._then);

  final _ChatSendRequest _self;
  final $Res Function(_ChatSendRequest) _then;

/// Create a copy of ChatSendRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,Object? scope = null,}) {
  return _then(_ChatSendRequest(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,scope: null == scope ? _self.scope : scope // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
