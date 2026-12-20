// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'push_navigation_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PushNavigationEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PushNavigationEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'PushNavigationEvent()';
}


}

/// @nodoc
class $PushNavigationEventCopyWith<$Res>  {
$PushNavigationEventCopyWith(PushNavigationEvent _, $Res Function(PushNavigationEvent) __);
}


/// Adds pattern-matching-related methods to [PushNavigationEvent].
extension PushNavigationEventPatterns on PushNavigationEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( CommunityPostPushEvent value)?  communityPost,TResult Function( CommunityChatPushEvent value)?  communityChat,TResult Function( GameChatPushEvent value)?  gameChat,required TResult orElse(),}){
final _that = this;
switch (_that) {
case CommunityPostPushEvent() when communityPost != null:
return communityPost(_that);case CommunityChatPushEvent() when communityChat != null:
return communityChat(_that);case GameChatPushEvent() when gameChat != null:
return gameChat(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( CommunityPostPushEvent value)  communityPost,required TResult Function( CommunityChatPushEvent value)  communityChat,required TResult Function( GameChatPushEvent value)  gameChat,}){
final _that = this;
switch (_that) {
case CommunityPostPushEvent():
return communityPost(_that);case CommunityChatPushEvent():
return communityChat(_that);case GameChatPushEvent():
return gameChat(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( CommunityPostPushEvent value)?  communityPost,TResult? Function( CommunityChatPushEvent value)?  communityChat,TResult? Function( GameChatPushEvent value)?  gameChat,}){
final _that = this;
switch (_that) {
case CommunityPostPushEvent() when communityPost != null:
return communityPost(_that);case CommunityChatPushEvent() when communityChat != null:
return communityChat(_that);case GameChatPushEvent() when gameChat != null:
return gameChat(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int postId)?  communityPost,TResult Function( int postId)?  communityChat,TResult Function( int gameId,  String scope)?  gameChat,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CommunityPostPushEvent() when communityPost != null:
return communityPost(_that.postId);case CommunityChatPushEvent() when communityChat != null:
return communityChat(_that.postId);case GameChatPushEvent() when gameChat != null:
return gameChat(_that.gameId,_that.scope);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int postId)  communityPost,required TResult Function( int postId)  communityChat,required TResult Function( int gameId,  String scope)  gameChat,}) {final _that = this;
switch (_that) {
case CommunityPostPushEvent():
return communityPost(_that.postId);case CommunityChatPushEvent():
return communityChat(_that.postId);case GameChatPushEvent():
return gameChat(_that.gameId,_that.scope);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int postId)?  communityPost,TResult? Function( int postId)?  communityChat,TResult? Function( int gameId,  String scope)?  gameChat,}) {final _that = this;
switch (_that) {
case CommunityPostPushEvent() when communityPost != null:
return communityPost(_that.postId);case CommunityChatPushEvent() when communityChat != null:
return communityChat(_that.postId);case GameChatPushEvent() when gameChat != null:
return gameChat(_that.gameId,_that.scope);case _:
  return null;

}
}

}

/// @nodoc


class CommunityPostPushEvent implements PushNavigationEvent {
  const CommunityPostPushEvent({required this.postId});
  

 final  int postId;

/// Create a copy of PushNavigationEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommunityPostPushEventCopyWith<CommunityPostPushEvent> get copyWith => _$CommunityPostPushEventCopyWithImpl<CommunityPostPushEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CommunityPostPushEvent&&(identical(other.postId, postId) || other.postId == postId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,postId);
}

@override
String toString() {
    return 'PushNavigationEvent.communityPost(postId: $postId)';
}


}

/// @nodoc
abstract mixin class $CommunityPostPushEventCopyWith<$Res> implements $PushNavigationEventCopyWith<$Res> {
  factory $CommunityPostPushEventCopyWith(CommunityPostPushEvent value, $Res Function(CommunityPostPushEvent) _then) = _$CommunityPostPushEventCopyWithImpl;
@useResult
$Res call({
 int postId
});




}
/// @nodoc
class _$CommunityPostPushEventCopyWithImpl<$Res>
    implements $CommunityPostPushEventCopyWith<$Res> {
  _$CommunityPostPushEventCopyWithImpl(this._self, this._then);

  final CommunityPostPushEvent _self;
  final $Res Function(CommunityPostPushEvent) _then;

/// Create a copy of PushNavigationEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? postId = null,}) {
  return _then(CommunityPostPushEvent(
postId: null == postId ? _self.postId : postId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class CommunityChatPushEvent implements PushNavigationEvent {
  const CommunityChatPushEvent({required this.postId});
  

 final  int postId;

/// Create a copy of PushNavigationEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommunityChatPushEventCopyWith<CommunityChatPushEvent> get copyWith => _$CommunityChatPushEventCopyWithImpl<CommunityChatPushEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CommunityChatPushEvent&&(identical(other.postId, postId) || other.postId == postId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,postId);
}

@override
String toString() {
    return 'PushNavigationEvent.communityChat(postId: $postId)';
}


}

/// @nodoc
abstract mixin class $CommunityChatPushEventCopyWith<$Res> implements $PushNavigationEventCopyWith<$Res> {
  factory $CommunityChatPushEventCopyWith(CommunityChatPushEvent value, $Res Function(CommunityChatPushEvent) _then) = _$CommunityChatPushEventCopyWithImpl;
@useResult
$Res call({
 int postId
});




}
/// @nodoc
class _$CommunityChatPushEventCopyWithImpl<$Res>
    implements $CommunityChatPushEventCopyWith<$Res> {
  _$CommunityChatPushEventCopyWithImpl(this._self, this._then);

  final CommunityChatPushEvent _self;
  final $Res Function(CommunityChatPushEvent) _then;

/// Create a copy of PushNavigationEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? postId = null,}) {
  return _then(CommunityChatPushEvent(
postId: null == postId ? _self.postId : postId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class GameChatPushEvent implements PushNavigationEvent {
  const GameChatPushEvent({required this.gameId, required this.scope});
  

 final  int gameId;
 final  String scope;

/// Create a copy of PushNavigationEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GameChatPushEventCopyWith<GameChatPushEvent> get copyWith => _$GameChatPushEventCopyWithImpl<GameChatPushEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is GameChatPushEvent&&(identical(other.gameId, gameId) || other.gameId == gameId)&&(identical(other.scope, scope) || other.scope == scope));
}


@override
int get hashCode {
    return Object.hash(runtimeType,gameId,scope);
}

@override
String toString() {
    return 'PushNavigationEvent.gameChat(gameId: $gameId, scope: $scope)';
}


}

/// @nodoc
abstract mixin class $GameChatPushEventCopyWith<$Res> implements $PushNavigationEventCopyWith<$Res> {
  factory $GameChatPushEventCopyWith(GameChatPushEvent value, $Res Function(GameChatPushEvent) _then) = _$GameChatPushEventCopyWithImpl;
@useResult
$Res call({
 int gameId, String scope
});




}
/// @nodoc
class _$GameChatPushEventCopyWithImpl<$Res>
    implements $GameChatPushEventCopyWith<$Res> {
  _$GameChatPushEventCopyWithImpl(this._self, this._then);

  final GameChatPushEvent _self;
  final $Res Function(GameChatPushEvent) _then;

/// Create a copy of PushNavigationEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? gameId = null,Object? scope = null,}) {
  return _then(GameChatPushEvent(
gameId: null == gameId ? _self.gameId : gameId // ignore: cast_nullable_to_non_nullable
as int,scope: null == scope ? _self.scope : scope // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
