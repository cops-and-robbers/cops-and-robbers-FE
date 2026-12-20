// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'community_chat_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CommunityChatEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CommunityChatEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CommunityChatEvent()';
}


}

/// @nodoc
class $CommunityChatEventCopyWith<$Res>  {
$CommunityChatEventCopyWith(CommunityChatEvent _, $Res Function(CommunityChatEvent) __);
}


/// Adds pattern-matching-related methods to [CommunityChatEvent].
extension CommunityChatEventPatterns on CommunityChatEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( CommunityChatMessageEvent value)?  message,TResult Function( CommunityChatConnectionEvent value)?  connection,TResult Function( CommunityChatNoticeChangedEvent value)?  noticeChanged,TResult Function( CommunityChatErrorEvent value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case CommunityChatMessageEvent() when message != null:
return message(_that);case CommunityChatConnectionEvent() when connection != null:
return connection(_that);case CommunityChatNoticeChangedEvent() when noticeChanged != null:
return noticeChanged(_that);case CommunityChatErrorEvent() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( CommunityChatMessageEvent value)  message,required TResult Function( CommunityChatConnectionEvent value)  connection,required TResult Function( CommunityChatNoticeChangedEvent value)  noticeChanged,required TResult Function( CommunityChatErrorEvent value)  error,}){
final _that = this;
switch (_that) {
case CommunityChatMessageEvent():
return message(_that);case CommunityChatConnectionEvent():
return connection(_that);case CommunityChatNoticeChangedEvent():
return noticeChanged(_that);case CommunityChatErrorEvent():
return error(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( CommunityChatMessageEvent value)?  message,TResult? Function( CommunityChatConnectionEvent value)?  connection,TResult? Function( CommunityChatNoticeChangedEvent value)?  noticeChanged,TResult? Function( CommunityChatErrorEvent value)?  error,}){
final _that = this;
switch (_that) {
case CommunityChatMessageEvent() when message != null:
return message(_that);case CommunityChatConnectionEvent() when connection != null:
return connection(_that);case CommunityChatNoticeChangedEvent() when noticeChanged != null:
return noticeChanged(_that);case CommunityChatErrorEvent() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int postId,  CommunityChatMessageEntity message)?  message,TResult Function( CommunityChatConnectionState state)?  connection,TResult Function( int postId)?  noticeChanged,TResult Function( String errorCode)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CommunityChatMessageEvent() when message != null:
return message(_that.postId,_that.message);case CommunityChatConnectionEvent() when connection != null:
return connection(_that.state);case CommunityChatNoticeChangedEvent() when noticeChanged != null:
return noticeChanged(_that.postId);case CommunityChatErrorEvent() when error != null:
return error(_that.errorCode);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int postId,  CommunityChatMessageEntity message)  message,required TResult Function( CommunityChatConnectionState state)  connection,required TResult Function( int postId)  noticeChanged,required TResult Function( String errorCode)  error,}) {final _that = this;
switch (_that) {
case CommunityChatMessageEvent():
return message(_that.postId,_that.message);case CommunityChatConnectionEvent():
return connection(_that.state);case CommunityChatNoticeChangedEvent():
return noticeChanged(_that.postId);case CommunityChatErrorEvent():
return error(_that.errorCode);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int postId,  CommunityChatMessageEntity message)?  message,TResult? Function( CommunityChatConnectionState state)?  connection,TResult? Function( int postId)?  noticeChanged,TResult? Function( String errorCode)?  error,}) {final _that = this;
switch (_that) {
case CommunityChatMessageEvent() when message != null:
return message(_that.postId,_that.message);case CommunityChatConnectionEvent() when connection != null:
return connection(_that.state);case CommunityChatNoticeChangedEvent() when noticeChanged != null:
return noticeChanged(_that.postId);case CommunityChatErrorEvent() when error != null:
return error(_that.errorCode);case _:
  return null;

}
}

}

/// @nodoc


class CommunityChatMessageEvent implements CommunityChatEvent {
  const CommunityChatMessageEvent(this.postId, this.message);
  

 final  int postId;
 final  CommunityChatMessageEntity message;

/// Create a copy of CommunityChatEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommunityChatMessageEventCopyWith<CommunityChatMessageEvent> get copyWith => _$CommunityChatMessageEventCopyWithImpl<CommunityChatMessageEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CommunityChatMessageEvent&&(identical(other.postId, postId) || other.postId == postId)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode {
    return Object.hash(runtimeType,postId,message);
}

@override
String toString() {
    return 'CommunityChatEvent.message(postId: $postId, message: $message)';
}


}

/// @nodoc
abstract mixin class $CommunityChatMessageEventCopyWith<$Res> implements $CommunityChatEventCopyWith<$Res> {
  factory $CommunityChatMessageEventCopyWith(CommunityChatMessageEvent value, $Res Function(CommunityChatMessageEvent) _then) = _$CommunityChatMessageEventCopyWithImpl;
@useResult
$Res call({
 int postId, CommunityChatMessageEntity message
});


$CommunityChatMessageEntityCopyWith<$Res> get message;

}
/// @nodoc
class _$CommunityChatMessageEventCopyWithImpl<$Res>
    implements $CommunityChatMessageEventCopyWith<$Res> {
  _$CommunityChatMessageEventCopyWithImpl(this._self, this._then);

  final CommunityChatMessageEvent _self;
  final $Res Function(CommunityChatMessageEvent) _then;

/// Create a copy of CommunityChatEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? postId = null,Object? message = null,}) {
  return _then(CommunityChatMessageEvent(
null == postId ? _self.postId : postId // ignore: cast_nullable_to_non_nullable
as int,null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as CommunityChatMessageEntity,
  ));
}

/// Create a copy of CommunityChatEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CommunityChatMessageEntityCopyWith<$Res> get message {
  
  return $CommunityChatMessageEntityCopyWith<$Res>(_self.message, (value) {
    return _then(_self.copyWith(message: value));
  });
}
}

/// @nodoc


class CommunityChatConnectionEvent implements CommunityChatEvent {
  const CommunityChatConnectionEvent(this.state);
  

 final  CommunityChatConnectionState state;

/// Create a copy of CommunityChatEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommunityChatConnectionEventCopyWith<CommunityChatConnectionEvent> get copyWith => _$CommunityChatConnectionEventCopyWithImpl<CommunityChatConnectionEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CommunityChatConnectionEvent&&(identical(other.state, state) || other.state == state));
}


@override
int get hashCode {
    return Object.hash(runtimeType,state);
}

@override
String toString() {
    return 'CommunityChatEvent.connection(state: $state)';
}


}

/// @nodoc
abstract mixin class $CommunityChatConnectionEventCopyWith<$Res> implements $CommunityChatEventCopyWith<$Res> {
  factory $CommunityChatConnectionEventCopyWith(CommunityChatConnectionEvent value, $Res Function(CommunityChatConnectionEvent) _then) = _$CommunityChatConnectionEventCopyWithImpl;
@useResult
$Res call({
 CommunityChatConnectionState state
});




}
/// @nodoc
class _$CommunityChatConnectionEventCopyWithImpl<$Res>
    implements $CommunityChatConnectionEventCopyWith<$Res> {
  _$CommunityChatConnectionEventCopyWithImpl(this._self, this._then);

  final CommunityChatConnectionEvent _self;
  final $Res Function(CommunityChatConnectionEvent) _then;

/// Create a copy of CommunityChatEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? state = null,}) {
  return _then(CommunityChatConnectionEvent(
null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as CommunityChatConnectionState,
  ));
}


}

/// @nodoc


class CommunityChatNoticeChangedEvent implements CommunityChatEvent {
  const CommunityChatNoticeChangedEvent(this.postId);
  

 final  int postId;

/// Create a copy of CommunityChatEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommunityChatNoticeChangedEventCopyWith<CommunityChatNoticeChangedEvent> get copyWith => _$CommunityChatNoticeChangedEventCopyWithImpl<CommunityChatNoticeChangedEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CommunityChatNoticeChangedEvent&&(identical(other.postId, postId) || other.postId == postId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,postId);
}

@override
String toString() {
    return 'CommunityChatEvent.noticeChanged(postId: $postId)';
}


}

/// @nodoc
abstract mixin class $CommunityChatNoticeChangedEventCopyWith<$Res> implements $CommunityChatEventCopyWith<$Res> {
  factory $CommunityChatNoticeChangedEventCopyWith(CommunityChatNoticeChangedEvent value, $Res Function(CommunityChatNoticeChangedEvent) _then) = _$CommunityChatNoticeChangedEventCopyWithImpl;
@useResult
$Res call({
 int postId
});




}
/// @nodoc
class _$CommunityChatNoticeChangedEventCopyWithImpl<$Res>
    implements $CommunityChatNoticeChangedEventCopyWith<$Res> {
  _$CommunityChatNoticeChangedEventCopyWithImpl(this._self, this._then);

  final CommunityChatNoticeChangedEvent _self;
  final $Res Function(CommunityChatNoticeChangedEvent) _then;

/// Create a copy of CommunityChatEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? postId = null,}) {
  return _then(CommunityChatNoticeChangedEvent(
null == postId ? _self.postId : postId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class CommunityChatErrorEvent implements CommunityChatEvent {
  const CommunityChatErrorEvent(this.errorCode);
  

 final  String errorCode;

/// Create a copy of CommunityChatEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommunityChatErrorEventCopyWith<CommunityChatErrorEvent> get copyWith => _$CommunityChatErrorEventCopyWithImpl<CommunityChatErrorEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CommunityChatErrorEvent&&(identical(other.errorCode, errorCode) || other.errorCode == errorCode));
}


@override
int get hashCode {
    return Object.hash(runtimeType,errorCode);
}

@override
String toString() {
    return 'CommunityChatEvent.error(errorCode: $errorCode)';
}


}

/// @nodoc
abstract mixin class $CommunityChatErrorEventCopyWith<$Res> implements $CommunityChatEventCopyWith<$Res> {
  factory $CommunityChatErrorEventCopyWith(CommunityChatErrorEvent value, $Res Function(CommunityChatErrorEvent) _then) = _$CommunityChatErrorEventCopyWithImpl;
@useResult
$Res call({
 String errorCode
});




}
/// @nodoc
class _$CommunityChatErrorEventCopyWithImpl<$Res>
    implements $CommunityChatErrorEventCopyWith<$Res> {
  _$CommunityChatErrorEventCopyWithImpl(this._self, this._then);

  final CommunityChatErrorEvent _self;
  final $Res Function(CommunityChatErrorEvent) _then;

/// Create a copy of CommunityChatEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? errorCode = null,}) {
  return _then(CommunityChatErrorEvent(
null == errorCode ? _self.errorCode : errorCode // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
