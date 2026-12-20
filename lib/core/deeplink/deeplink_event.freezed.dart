// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'deeplink_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DeeplinkEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DeeplinkEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'DeeplinkEvent()';
}


}

/// @nodoc
class $DeeplinkEventCopyWith<$Res>  {
$DeeplinkEventCopyWith(DeeplinkEvent _, $Res Function(DeeplinkEvent) __);
}


/// Adds pattern-matching-related methods to [DeeplinkEvent].
extension DeeplinkEventPatterns on DeeplinkEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( InviteJoinEvent value)?  inviteJoin,TResult Function( CommunityPostEvent value)?  communityPost,TResult Function( UnknownEvent value)?  unknown,required TResult orElse(),}){
final _that = this;
switch (_that) {
case InviteJoinEvent() when inviteJoin != null:
return inviteJoin(_that);case CommunityPostEvent() when communityPost != null:
return communityPost(_that);case UnknownEvent() when unknown != null:
return unknown(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( InviteJoinEvent value)  inviteJoin,required TResult Function( CommunityPostEvent value)  communityPost,required TResult Function( UnknownEvent value)  unknown,}){
final _that = this;
switch (_that) {
case InviteJoinEvent():
return inviteJoin(_that);case CommunityPostEvent():
return communityPost(_that);case UnknownEvent():
return unknown(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( InviteJoinEvent value)?  inviteJoin,TResult? Function( CommunityPostEvent value)?  communityPost,TResult? Function( UnknownEvent value)?  unknown,}){
final _that = this;
switch (_that) {
case InviteJoinEvent() when inviteJoin != null:
return inviteJoin(_that);case CommunityPostEvent() when communityPost != null:
return communityPost(_that);case UnknownEvent() when unknown != null:
return unknown(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String inviteCode)?  inviteJoin,TResult Function( int postId)?  communityPost,TResult Function( Uri uri)?  unknown,required TResult orElse(),}) {final _that = this;
switch (_that) {
case InviteJoinEvent() when inviteJoin != null:
return inviteJoin(_that.inviteCode);case CommunityPostEvent() when communityPost != null:
return communityPost(_that.postId);case UnknownEvent() when unknown != null:
return unknown(_that.uri);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String inviteCode)  inviteJoin,required TResult Function( int postId)  communityPost,required TResult Function( Uri uri)  unknown,}) {final _that = this;
switch (_that) {
case InviteJoinEvent():
return inviteJoin(_that.inviteCode);case CommunityPostEvent():
return communityPost(_that.postId);case UnknownEvent():
return unknown(_that.uri);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String inviteCode)?  inviteJoin,TResult? Function( int postId)?  communityPost,TResult? Function( Uri uri)?  unknown,}) {final _that = this;
switch (_that) {
case InviteJoinEvent() when inviteJoin != null:
return inviteJoin(_that.inviteCode);case CommunityPostEvent() when communityPost != null:
return communityPost(_that.postId);case UnknownEvent() when unknown != null:
return unknown(_that.uri);case _:
  return null;

}
}

}

/// @nodoc


class InviteJoinEvent implements DeeplinkEvent {
  const InviteJoinEvent({required this.inviteCode});
  

 final  String inviteCode;

/// Create a copy of DeeplinkEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InviteJoinEventCopyWith<InviteJoinEvent> get copyWith => _$InviteJoinEventCopyWithImpl<InviteJoinEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is InviteJoinEvent&&(identical(other.inviteCode, inviteCode) || other.inviteCode == inviteCode));
}


@override
int get hashCode {
    return Object.hash(runtimeType,inviteCode);
}

@override
String toString() {
    return 'DeeplinkEvent.inviteJoin(inviteCode: $inviteCode)';
}


}

/// @nodoc
abstract mixin class $InviteJoinEventCopyWith<$Res> implements $DeeplinkEventCopyWith<$Res> {
  factory $InviteJoinEventCopyWith(InviteJoinEvent value, $Res Function(InviteJoinEvent) _then) = _$InviteJoinEventCopyWithImpl;
@useResult
$Res call({
 String inviteCode
});




}
/// @nodoc
class _$InviteJoinEventCopyWithImpl<$Res>
    implements $InviteJoinEventCopyWith<$Res> {
  _$InviteJoinEventCopyWithImpl(this._self, this._then);

  final InviteJoinEvent _self;
  final $Res Function(InviteJoinEvent) _then;

/// Create a copy of DeeplinkEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? inviteCode = null,}) {
  return _then(InviteJoinEvent(
inviteCode: null == inviteCode ? _self.inviteCode : inviteCode // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class CommunityPostEvent implements DeeplinkEvent {
  const CommunityPostEvent({required this.postId});
  

 final  int postId;

/// Create a copy of DeeplinkEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommunityPostEventCopyWith<CommunityPostEvent> get copyWith => _$CommunityPostEventCopyWithImpl<CommunityPostEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CommunityPostEvent&&(identical(other.postId, postId) || other.postId == postId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,postId);
}

@override
String toString() {
    return 'DeeplinkEvent.communityPost(postId: $postId)';
}


}

/// @nodoc
abstract mixin class $CommunityPostEventCopyWith<$Res> implements $DeeplinkEventCopyWith<$Res> {
  factory $CommunityPostEventCopyWith(CommunityPostEvent value, $Res Function(CommunityPostEvent) _then) = _$CommunityPostEventCopyWithImpl;
@useResult
$Res call({
 int postId
});




}
/// @nodoc
class _$CommunityPostEventCopyWithImpl<$Res>
    implements $CommunityPostEventCopyWith<$Res> {
  _$CommunityPostEventCopyWithImpl(this._self, this._then);

  final CommunityPostEvent _self;
  final $Res Function(CommunityPostEvent) _then;

/// Create a copy of DeeplinkEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? postId = null,}) {
  return _then(CommunityPostEvent(
postId: null == postId ? _self.postId : postId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class UnknownEvent implements DeeplinkEvent {
  const UnknownEvent({required this.uri});
  

 final  Uri uri;

/// Create a copy of DeeplinkEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UnknownEventCopyWith<UnknownEvent> get copyWith => _$UnknownEventCopyWithImpl<UnknownEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is UnknownEvent&&(identical(other.uri, uri) || other.uri == uri));
}


@override
int get hashCode {
    return Object.hash(runtimeType,uri);
}

@override
String toString() {
    return 'DeeplinkEvent.unknown(uri: $uri)';
}


}

/// @nodoc
abstract mixin class $UnknownEventCopyWith<$Res> implements $DeeplinkEventCopyWith<$Res> {
  factory $UnknownEventCopyWith(UnknownEvent value, $Res Function(UnknownEvent) _then) = _$UnknownEventCopyWithImpl;
@useResult
$Res call({
 Uri uri
});




}
/// @nodoc
class _$UnknownEventCopyWithImpl<$Res>
    implements $UnknownEventCopyWith<$Res> {
  _$UnknownEventCopyWithImpl(this._self, this._then);

  final UnknownEvent _self;
  final $Res Function(UnknownEvent) _then;

/// Create a copy of DeeplinkEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? uri = null,}) {
  return _then(UnknownEvent(
uri: null == uri ? _self.uri : uri // ignore: cast_nullable_to_non_nullable
as Uri,
  ));
}


}

// dart format on
