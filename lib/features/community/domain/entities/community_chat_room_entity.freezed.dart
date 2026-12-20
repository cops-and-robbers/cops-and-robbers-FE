// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'community_chat_room_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CommunityChatLastMessageEntity {

 int get id; CommunityChatMessageBody get body; DateTime get createdAt; String? get senderNickname; int? get senderProfileIcon;
/// Create a copy of CommunityChatLastMessageEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommunityChatLastMessageEntityCopyWith<CommunityChatLastMessageEntity> get copyWith => _$CommunityChatLastMessageEntityCopyWithImpl<CommunityChatLastMessageEntity>(this as CommunityChatLastMessageEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CommunityChatLastMessageEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CommunityChatLastMessageEntity&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.body, _this.body) || other.body == _this.body)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.senderNickname, _this.senderNickname) || other.senderNickname == _this.senderNickname)&&(identical(other.senderProfileIcon, _this.senderProfileIcon) || other.senderProfileIcon == _this.senderProfileIcon));
}


@override
int get hashCode {
  final _this = this as CommunityChatLastMessageEntity;
  return Object.hash(runtimeType,_this.id,_this.body,_this.createdAt,_this.senderNickname,_this.senderProfileIcon);
}

@override
String toString() {
  final _this = this as CommunityChatLastMessageEntity;
  return 'CommunityChatLastMessageEntity(id: ${_this.id}, body: ${_this.body}, createdAt: ${_this.createdAt}, senderNickname: ${_this.senderNickname}, senderProfileIcon: ${_this.senderProfileIcon})';
}


}

/// @nodoc
abstract mixin class $CommunityChatLastMessageEntityCopyWith<$Res>  {
  factory $CommunityChatLastMessageEntityCopyWith(CommunityChatLastMessageEntity value, $Res Function(CommunityChatLastMessageEntity) _then) = _$CommunityChatLastMessageEntityCopyWithImpl;
@useResult
$Res call({
 int id, CommunityChatMessageBody body, DateTime createdAt, String? senderNickname, int? senderProfileIcon
});


$CommunityChatMessageBodyCopyWith<$Res> get body;

}
/// @nodoc
class _$CommunityChatLastMessageEntityCopyWithImpl<$Res>
    implements $CommunityChatLastMessageEntityCopyWith<$Res> {
  _$CommunityChatLastMessageEntityCopyWithImpl(this._self, this._then);

  final CommunityChatLastMessageEntity _self;
  final $Res Function(CommunityChatLastMessageEntity) _then;

/// Create a copy of CommunityChatLastMessageEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? body = null,Object? createdAt = null,Object? senderNickname = freezed,Object? senderProfileIcon = freezed,}) {
  return _then(CommunityChatLastMessageEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as CommunityChatMessageBody,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,senderNickname: freezed == senderNickname ? _self.senderNickname : senderNickname // ignore: cast_nullable_to_non_nullable
as String?,senderProfileIcon: freezed == senderProfileIcon ? _self.senderProfileIcon : senderProfileIcon // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
/// Create a copy of CommunityChatLastMessageEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CommunityChatMessageBodyCopyWith<$Res> get body {
  
  return $CommunityChatMessageBodyCopyWith<$Res>(_self.body, (value) {
    return _then(_self.copyWith(body: value));
  });
}
}


/// Adds pattern-matching-related methods to [CommunityChatLastMessageEntity].
extension CommunityChatLastMessageEntityPatterns on CommunityChatLastMessageEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CommunityChatLastMessageEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CommunityChatLastMessageEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CommunityChatLastMessageEntity value)  $default,){
final _that = this;
switch (_that) {
case _CommunityChatLastMessageEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CommunityChatLastMessageEntity value)?  $default,){
final _that = this;
switch (_that) {
case _CommunityChatLastMessageEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  CommunityChatMessageBody body,  DateTime createdAt,  String? senderNickname,  int? senderProfileIcon)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CommunityChatLastMessageEntity() when $default != null:
return $default(_that.id,_that.body,_that.createdAt,_that.senderNickname,_that.senderProfileIcon);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  CommunityChatMessageBody body,  DateTime createdAt,  String? senderNickname,  int? senderProfileIcon)  $default,) {final _that = this;
switch (_that) {
case _CommunityChatLastMessageEntity():
return $default(_that.id,_that.body,_that.createdAt,_that.senderNickname,_that.senderProfileIcon);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  CommunityChatMessageBody body,  DateTime createdAt,  String? senderNickname,  int? senderProfileIcon)?  $default,) {final _that = this;
switch (_that) {
case _CommunityChatLastMessageEntity() when $default != null:
return $default(_that.id,_that.body,_that.createdAt,_that.senderNickname,_that.senderProfileIcon);case _:
  return null;

}
}

}

/// @nodoc


class _CommunityChatLastMessageEntity implements CommunityChatLastMessageEntity {
  const _CommunityChatLastMessageEntity({required this.id, required this.body, required this.createdAt, this.senderNickname, this.senderProfileIcon});
  

@override final  int id;
@override final  CommunityChatMessageBody body;
@override final  DateTime createdAt;
@override final  String? senderNickname;
@override final  int? senderProfileIcon;

/// Create a copy of CommunityChatLastMessageEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CommunityChatLastMessageEntityCopyWith<_CommunityChatLastMessageEntity> get copyWith => __$CommunityChatLastMessageEntityCopyWithImpl<_CommunityChatLastMessageEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CommunityChatLastMessageEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.body, body) || other.body == body)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.senderNickname, senderNickname) || other.senderNickname == senderNickname)&&(identical(other.senderProfileIcon, senderProfileIcon) || other.senderProfileIcon == senderProfileIcon));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,body,createdAt,senderNickname,senderProfileIcon);
}

@override
String toString() {
    return 'CommunityChatLastMessageEntity(id: $id, body: $body, createdAt: $createdAt, senderNickname: $senderNickname, senderProfileIcon: $senderProfileIcon)';
}


}

/// @nodoc
abstract mixin class _$CommunityChatLastMessageEntityCopyWith<$Res> implements $CommunityChatLastMessageEntityCopyWith<$Res> {
  factory _$CommunityChatLastMessageEntityCopyWith(_CommunityChatLastMessageEntity value, $Res Function(_CommunityChatLastMessageEntity) _then) = __$CommunityChatLastMessageEntityCopyWithImpl;
@override @useResult
$Res call({
 int id, CommunityChatMessageBody body, DateTime createdAt, String? senderNickname, int? senderProfileIcon
});


@override $CommunityChatMessageBodyCopyWith<$Res> get body;

}
/// @nodoc
class __$CommunityChatLastMessageEntityCopyWithImpl<$Res>
    implements _$CommunityChatLastMessageEntityCopyWith<$Res> {
  __$CommunityChatLastMessageEntityCopyWithImpl(this._self, this._then);

  final _CommunityChatLastMessageEntity _self;
  final $Res Function(_CommunityChatLastMessageEntity) _then;

/// Create a copy of CommunityChatLastMessageEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? body = null,Object? createdAt = null,Object? senderNickname = freezed,Object? senderProfileIcon = freezed,}) {
  return _then(_CommunityChatLastMessageEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as CommunityChatMessageBody,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,senderNickname: freezed == senderNickname ? _self.senderNickname : senderNickname // ignore: cast_nullable_to_non_nullable
as String?,senderProfileIcon: freezed == senderProfileIcon ? _self.senderProfileIcon : senderProfileIcon // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

/// Create a copy of CommunityChatLastMessageEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CommunityChatMessageBodyCopyWith<$Res> get body {
  
  return $CommunityChatMessageBodyCopyWith<$Res>(_self.body, (value) {
    return _then(_self.copyWith(body: value));
  });
}
}

/// @nodoc
mixin _$CommunityChatRoomEntity {

 int get postId; String get title; CommunityPostStatus get status; DateTime get meetingAt; int get memberCount; CommunityChatLastMessageEntity? get lastMessage;/// 안 읽은 개수. 서버 기준선에 소켓 이벤트로 +1 한다(DEC-0044).
 int get unreadCount;
/// Create a copy of CommunityChatRoomEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommunityChatRoomEntityCopyWith<CommunityChatRoomEntity> get copyWith => _$CommunityChatRoomEntityCopyWithImpl<CommunityChatRoomEntity>(this as CommunityChatRoomEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CommunityChatRoomEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CommunityChatRoomEntity&&(identical(other.postId, _this.postId) || other.postId == _this.postId)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.meetingAt, _this.meetingAt) || other.meetingAt == _this.meetingAt)&&(identical(other.memberCount, _this.memberCount) || other.memberCount == _this.memberCount)&&(identical(other.lastMessage, _this.lastMessage) || other.lastMessage == _this.lastMessage)&&(identical(other.unreadCount, _this.unreadCount) || other.unreadCount == _this.unreadCount));
}


@override
int get hashCode {
  final _this = this as CommunityChatRoomEntity;
  return Object.hash(runtimeType,_this.postId,_this.title,_this.status,_this.meetingAt,_this.memberCount,_this.lastMessage,_this.unreadCount);
}

@override
String toString() {
  final _this = this as CommunityChatRoomEntity;
  return 'CommunityChatRoomEntity(postId: ${_this.postId}, title: ${_this.title}, status: ${_this.status}, meetingAt: ${_this.meetingAt}, memberCount: ${_this.memberCount}, lastMessage: ${_this.lastMessage}, unreadCount: ${_this.unreadCount})';
}


}

/// @nodoc
abstract mixin class $CommunityChatRoomEntityCopyWith<$Res>  {
  factory $CommunityChatRoomEntityCopyWith(CommunityChatRoomEntity value, $Res Function(CommunityChatRoomEntity) _then) = _$CommunityChatRoomEntityCopyWithImpl;
@useResult
$Res call({
 int postId, String title, CommunityPostStatus status, DateTime meetingAt, int memberCount, CommunityChatLastMessageEntity? lastMessage, int unreadCount
});


$CommunityChatLastMessageEntityCopyWith<$Res>? get lastMessage;

}
/// @nodoc
class _$CommunityChatRoomEntityCopyWithImpl<$Res>
    implements $CommunityChatRoomEntityCopyWith<$Res> {
  _$CommunityChatRoomEntityCopyWithImpl(this._self, this._then);

  final CommunityChatRoomEntity _self;
  final $Res Function(CommunityChatRoomEntity) _then;

/// Create a copy of CommunityChatRoomEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? postId = null,Object? title = null,Object? status = null,Object? meetingAt = null,Object? memberCount = null,Object? lastMessage = freezed,Object? unreadCount = null,}) {
  return _then(CommunityChatRoomEntity(
postId: null == postId ? _self.postId : postId // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CommunityPostStatus,meetingAt: null == meetingAt ? _self.meetingAt : meetingAt // ignore: cast_nullable_to_non_nullable
as DateTime,memberCount: null == memberCount ? _self.memberCount : memberCount // ignore: cast_nullable_to_non_nullable
as int,lastMessage: freezed == lastMessage ? _self.lastMessage : lastMessage // ignore: cast_nullable_to_non_nullable
as CommunityChatLastMessageEntity?,unreadCount: null == unreadCount ? _self.unreadCount : unreadCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of CommunityChatRoomEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CommunityChatLastMessageEntityCopyWith<$Res>? get lastMessage {
    if (_self.lastMessage == null) {
    return null;
  }

  return $CommunityChatLastMessageEntityCopyWith<$Res>(_self.lastMessage!, (value) {
    return _then(_self.copyWith(lastMessage: value));
  });
}
}


/// Adds pattern-matching-related methods to [CommunityChatRoomEntity].
extension CommunityChatRoomEntityPatterns on CommunityChatRoomEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CommunityChatRoomEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CommunityChatRoomEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CommunityChatRoomEntity value)  $default,){
final _that = this;
switch (_that) {
case _CommunityChatRoomEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CommunityChatRoomEntity value)?  $default,){
final _that = this;
switch (_that) {
case _CommunityChatRoomEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int postId,  String title,  CommunityPostStatus status,  DateTime meetingAt,  int memberCount,  CommunityChatLastMessageEntity? lastMessage,  int unreadCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CommunityChatRoomEntity() when $default != null:
return $default(_that.postId,_that.title,_that.status,_that.meetingAt,_that.memberCount,_that.lastMessage,_that.unreadCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int postId,  String title,  CommunityPostStatus status,  DateTime meetingAt,  int memberCount,  CommunityChatLastMessageEntity? lastMessage,  int unreadCount)  $default,) {final _that = this;
switch (_that) {
case _CommunityChatRoomEntity():
return $default(_that.postId,_that.title,_that.status,_that.meetingAt,_that.memberCount,_that.lastMessage,_that.unreadCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int postId,  String title,  CommunityPostStatus status,  DateTime meetingAt,  int memberCount,  CommunityChatLastMessageEntity? lastMessage,  int unreadCount)?  $default,) {final _that = this;
switch (_that) {
case _CommunityChatRoomEntity() when $default != null:
return $default(_that.postId,_that.title,_that.status,_that.meetingAt,_that.memberCount,_that.lastMessage,_that.unreadCount);case _:
  return null;

}
}

}

/// @nodoc


class _CommunityChatRoomEntity implements CommunityChatRoomEntity {
  const _CommunityChatRoomEntity({required this.postId, required this.title, required this.status, required this.meetingAt, required this.memberCount, this.lastMessage, this.unreadCount = 0});
  

@override final  int postId;
@override final  String title;
@override final  CommunityPostStatus status;
@override final  DateTime meetingAt;
@override final  int memberCount;
@override final  CommunityChatLastMessageEntity? lastMessage;
/// 안 읽은 개수. 서버 기준선에 소켓 이벤트로 +1 한다(DEC-0044).
@override@JsonKey() final  int unreadCount;

/// Create a copy of CommunityChatRoomEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CommunityChatRoomEntityCopyWith<_CommunityChatRoomEntity> get copyWith => __$CommunityChatRoomEntityCopyWithImpl<_CommunityChatRoomEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CommunityChatRoomEntity&&(identical(other.postId, postId) || other.postId == postId)&&(identical(other.title, title) || other.title == title)&&(identical(other.status, status) || other.status == status)&&(identical(other.meetingAt, meetingAt) || other.meetingAt == meetingAt)&&(identical(other.memberCount, memberCount) || other.memberCount == memberCount)&&(identical(other.lastMessage, lastMessage) || other.lastMessage == lastMessage)&&(identical(other.unreadCount, unreadCount) || other.unreadCount == unreadCount));
}


@override
int get hashCode {
    return Object.hash(runtimeType,postId,title,status,meetingAt,memberCount,lastMessage,unreadCount);
}

@override
String toString() {
    return 'CommunityChatRoomEntity(postId: $postId, title: $title, status: $status, meetingAt: $meetingAt, memberCount: $memberCount, lastMessage: $lastMessage, unreadCount: $unreadCount)';
}


}

/// @nodoc
abstract mixin class _$CommunityChatRoomEntityCopyWith<$Res> implements $CommunityChatRoomEntityCopyWith<$Res> {
  factory _$CommunityChatRoomEntityCopyWith(_CommunityChatRoomEntity value, $Res Function(_CommunityChatRoomEntity) _then) = __$CommunityChatRoomEntityCopyWithImpl;
@override @useResult
$Res call({
 int postId, String title, CommunityPostStatus status, DateTime meetingAt, int memberCount, CommunityChatLastMessageEntity? lastMessage, int unreadCount
});


@override $CommunityChatLastMessageEntityCopyWith<$Res>? get lastMessage;

}
/// @nodoc
class __$CommunityChatRoomEntityCopyWithImpl<$Res>
    implements _$CommunityChatRoomEntityCopyWith<$Res> {
  __$CommunityChatRoomEntityCopyWithImpl(this._self, this._then);

  final _CommunityChatRoomEntity _self;
  final $Res Function(_CommunityChatRoomEntity) _then;

/// Create a copy of CommunityChatRoomEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? postId = null,Object? title = null,Object? status = null,Object? meetingAt = null,Object? memberCount = null,Object? lastMessage = freezed,Object? unreadCount = null,}) {
  return _then(_CommunityChatRoomEntity(
postId: null == postId ? _self.postId : postId // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CommunityPostStatus,meetingAt: null == meetingAt ? _self.meetingAt : meetingAt // ignore: cast_nullable_to_non_nullable
as DateTime,memberCount: null == memberCount ? _self.memberCount : memberCount // ignore: cast_nullable_to_non_nullable
as int,lastMessage: freezed == lastMessage ? _self.lastMessage : lastMessage // ignore: cast_nullable_to_non_nullable
as CommunityChatLastMessageEntity?,unreadCount: null == unreadCount ? _self.unreadCount : unreadCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of CommunityChatRoomEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CommunityChatLastMessageEntityCopyWith<$Res>? get lastMessage {
    if (_self.lastMessage == null) {
    return null;
  }

  return $CommunityChatLastMessageEntityCopyWith<$Res>(_self.lastMessage!, (value) {
    return _then(_self.copyWith(lastMessage: value));
  });
}
}

// dart format on
