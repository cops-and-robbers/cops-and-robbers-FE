// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'community_chat_message_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CommunityChatMessageBody {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CommunityChatMessageBody);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CommunityChatMessageBody()';
}


}

/// @nodoc
class $CommunityChatMessageBodyCopyWith<$Res>  {
$CommunityChatMessageBodyCopyWith(CommunityChatMessageBody _, $Res Function(CommunityChatMessageBody) __);
}


/// Adds pattern-matching-related methods to [CommunityChatMessageBody].
extension CommunityChatMessageBodyPatterns on CommunityChatMessageBody {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( CommunityChatTextBody value)?  text,TResult Function( CommunityChatSystemBody value)?  system,TResult Function( CommunityChatGameInviteBody value)?  gameInvite,TResult Function( CommunityChatUnknownBody value)?  unknown,required TResult orElse(),}){
final _that = this;
switch (_that) {
case CommunityChatTextBody() when text != null:
return text(_that);case CommunityChatSystemBody() when system != null:
return system(_that);case CommunityChatGameInviteBody() when gameInvite != null:
return gameInvite(_that);case CommunityChatUnknownBody() when unknown != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( CommunityChatTextBody value)  text,required TResult Function( CommunityChatSystemBody value)  system,required TResult Function( CommunityChatGameInviteBody value)  gameInvite,required TResult Function( CommunityChatUnknownBody value)  unknown,}){
final _that = this;
switch (_that) {
case CommunityChatTextBody():
return text(_that);case CommunityChatSystemBody():
return system(_that);case CommunityChatGameInviteBody():
return gameInvite(_that);case CommunityChatUnknownBody():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( CommunityChatTextBody value)?  text,TResult? Function( CommunityChatSystemBody value)?  system,TResult? Function( CommunityChatGameInviteBody value)?  gameInvite,TResult? Function( CommunityChatUnknownBody value)?  unknown,}){
final _that = this;
switch (_that) {
case CommunityChatTextBody() when text != null:
return text(_that);case CommunityChatSystemBody() when system != null:
return system(_that);case CommunityChatGameInviteBody() when gameInvite != null:
return gameInvite(_that);case CommunityChatUnknownBody() when unknown != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String text)?  text,TResult Function( CommunityChatSystemEvent event)?  system,TResult Function( String inviteCode)?  gameInvite,TResult Function()?  unknown,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CommunityChatTextBody() when text != null:
return text(_that.text);case CommunityChatSystemBody() when system != null:
return system(_that.event);case CommunityChatGameInviteBody() when gameInvite != null:
return gameInvite(_that.inviteCode);case CommunityChatUnknownBody() when unknown != null:
return unknown();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String text)  text,required TResult Function( CommunityChatSystemEvent event)  system,required TResult Function( String inviteCode)  gameInvite,required TResult Function()  unknown,}) {final _that = this;
switch (_that) {
case CommunityChatTextBody():
return text(_that.text);case CommunityChatSystemBody():
return system(_that.event);case CommunityChatGameInviteBody():
return gameInvite(_that.inviteCode);case CommunityChatUnknownBody():
return unknown();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String text)?  text,TResult? Function( CommunityChatSystemEvent event)?  system,TResult? Function( String inviteCode)?  gameInvite,TResult? Function()?  unknown,}) {final _that = this;
switch (_that) {
case CommunityChatTextBody() when text != null:
return text(_that.text);case CommunityChatSystemBody() when system != null:
return system(_that.event);case CommunityChatGameInviteBody() when gameInvite != null:
return gameInvite(_that.inviteCode);case CommunityChatUnknownBody() when unknown != null:
return unknown();case _:
  return null;

}
}

}

/// @nodoc


class CommunityChatTextBody implements CommunityChatMessageBody {
  const CommunityChatTextBody(this.text);
  

 final  String text;

/// Create a copy of CommunityChatMessageBody
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommunityChatTextBodyCopyWith<CommunityChatTextBody> get copyWith => _$CommunityChatTextBodyCopyWithImpl<CommunityChatTextBody>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CommunityChatTextBody&&(identical(other.text, text) || other.text == text));
}


@override
int get hashCode {
    return Object.hash(runtimeType,text);
}

@override
String toString() {
    return 'CommunityChatMessageBody.text(text: $text)';
}


}

/// @nodoc
abstract mixin class $CommunityChatTextBodyCopyWith<$Res> implements $CommunityChatMessageBodyCopyWith<$Res> {
  factory $CommunityChatTextBodyCopyWith(CommunityChatTextBody value, $Res Function(CommunityChatTextBody) _then) = _$CommunityChatTextBodyCopyWithImpl;
@useResult
$Res call({
 String text
});




}
/// @nodoc
class _$CommunityChatTextBodyCopyWithImpl<$Res>
    implements $CommunityChatTextBodyCopyWith<$Res> {
  _$CommunityChatTextBodyCopyWithImpl(this._self, this._then);

  final CommunityChatTextBody _self;
  final $Res Function(CommunityChatTextBody) _then;

/// Create a copy of CommunityChatMessageBody
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? text = null,}) {
  return _then(CommunityChatTextBody(
null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class CommunityChatSystemBody implements CommunityChatMessageBody {
  const CommunityChatSystemBody(this.event);
  

 final  CommunityChatSystemEvent event;

/// Create a copy of CommunityChatMessageBody
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommunityChatSystemBodyCopyWith<CommunityChatSystemBody> get copyWith => _$CommunityChatSystemBodyCopyWithImpl<CommunityChatSystemBody>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CommunityChatSystemBody&&(identical(other.event, event) || other.event == event));
}


@override
int get hashCode {
    return Object.hash(runtimeType,event);
}

@override
String toString() {
    return 'CommunityChatMessageBody.system(event: $event)';
}


}

/// @nodoc
abstract mixin class $CommunityChatSystemBodyCopyWith<$Res> implements $CommunityChatMessageBodyCopyWith<$Res> {
  factory $CommunityChatSystemBodyCopyWith(CommunityChatSystemBody value, $Res Function(CommunityChatSystemBody) _then) = _$CommunityChatSystemBodyCopyWithImpl;
@useResult
$Res call({
 CommunityChatSystemEvent event
});




}
/// @nodoc
class _$CommunityChatSystemBodyCopyWithImpl<$Res>
    implements $CommunityChatSystemBodyCopyWith<$Res> {
  _$CommunityChatSystemBodyCopyWithImpl(this._self, this._then);

  final CommunityChatSystemBody _self;
  final $Res Function(CommunityChatSystemBody) _then;

/// Create a copy of CommunityChatMessageBody
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? event = null,}) {
  return _then(CommunityChatSystemBody(
null == event ? _self.event : event // ignore: cast_nullable_to_non_nullable
as CommunityChatSystemEvent,
  ));
}


}

/// @nodoc


class CommunityChatGameInviteBody implements CommunityChatMessageBody {
  const CommunityChatGameInviteBody(this.inviteCode);
  

 final  String inviteCode;

/// Create a copy of CommunityChatMessageBody
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommunityChatGameInviteBodyCopyWith<CommunityChatGameInviteBody> get copyWith => _$CommunityChatGameInviteBodyCopyWithImpl<CommunityChatGameInviteBody>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CommunityChatGameInviteBody&&(identical(other.inviteCode, inviteCode) || other.inviteCode == inviteCode));
}


@override
int get hashCode {
    return Object.hash(runtimeType,inviteCode);
}

@override
String toString() {
    return 'CommunityChatMessageBody.gameInvite(inviteCode: $inviteCode)';
}


}

/// @nodoc
abstract mixin class $CommunityChatGameInviteBodyCopyWith<$Res> implements $CommunityChatMessageBodyCopyWith<$Res> {
  factory $CommunityChatGameInviteBodyCopyWith(CommunityChatGameInviteBody value, $Res Function(CommunityChatGameInviteBody) _then) = _$CommunityChatGameInviteBodyCopyWithImpl;
@useResult
$Res call({
 String inviteCode
});




}
/// @nodoc
class _$CommunityChatGameInviteBodyCopyWithImpl<$Res>
    implements $CommunityChatGameInviteBodyCopyWith<$Res> {
  _$CommunityChatGameInviteBodyCopyWithImpl(this._self, this._then);

  final CommunityChatGameInviteBody _self;
  final $Res Function(CommunityChatGameInviteBody) _then;

/// Create a copy of CommunityChatMessageBody
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? inviteCode = null,}) {
  return _then(CommunityChatGameInviteBody(
null == inviteCode ? _self.inviteCode : inviteCode // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class CommunityChatUnknownBody implements CommunityChatMessageBody {
  const CommunityChatUnknownBody();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CommunityChatUnknownBody);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CommunityChatMessageBody.unknown()';
}


}




/// @nodoc
mixin _$CommunityChatMessageEntity {

 int? get id; String get messageKey; int get senderId; String get senderNickname;/// 프로필 아이콘 번호. 서버가 안 줬으면 null — 화면이 기본 아이콘을 쓴다.
 int? get senderProfileIcon; CommunityChatMessageBody get body; DateTime get createdAt; CommunityChatMessageStatus get status;/// 와이어 `messageType == 'SYSTEM'`. 본문 타입으로 판정하지 않는 이유: 파서는
/// 모르는 시스템 이벤트를 `unknown` 본문으로 접는데, 서버의 안 읽은 개수 집계는
/// `messageType`으로만 제외한다 — 본문으로 세면 그 경우 숫자가 어긋난다.
 bool get isSystem;
/// Create a copy of CommunityChatMessageEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommunityChatMessageEntityCopyWith<CommunityChatMessageEntity> get copyWith => _$CommunityChatMessageEntityCopyWithImpl<CommunityChatMessageEntity>(this as CommunityChatMessageEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CommunityChatMessageEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CommunityChatMessageEntity&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.messageKey, _this.messageKey) || other.messageKey == _this.messageKey)&&(identical(other.senderId, _this.senderId) || other.senderId == _this.senderId)&&(identical(other.senderNickname, _this.senderNickname) || other.senderNickname == _this.senderNickname)&&(identical(other.senderProfileIcon, _this.senderProfileIcon) || other.senderProfileIcon == _this.senderProfileIcon)&&(identical(other.body, _this.body) || other.body == _this.body)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.isSystem, _this.isSystem) || other.isSystem == _this.isSystem));
}


@override
int get hashCode {
  final _this = this as CommunityChatMessageEntity;
  return Object.hash(runtimeType,_this.id,_this.messageKey,_this.senderId,_this.senderNickname,_this.senderProfileIcon,_this.body,_this.createdAt,_this.status,_this.isSystem);
}

@override
String toString() {
  final _this = this as CommunityChatMessageEntity;
  return 'CommunityChatMessageEntity(id: ${_this.id}, messageKey: ${_this.messageKey}, senderId: ${_this.senderId}, senderNickname: ${_this.senderNickname}, senderProfileIcon: ${_this.senderProfileIcon}, body: ${_this.body}, createdAt: ${_this.createdAt}, status: ${_this.status}, isSystem: ${_this.isSystem})';
}


}

/// @nodoc
abstract mixin class $CommunityChatMessageEntityCopyWith<$Res>  {
  factory $CommunityChatMessageEntityCopyWith(CommunityChatMessageEntity value, $Res Function(CommunityChatMessageEntity) _then) = _$CommunityChatMessageEntityCopyWithImpl;
@useResult
$Res call({
 int? id, String messageKey, int senderId, String senderNickname, int? senderProfileIcon, CommunityChatMessageBody body, DateTime createdAt, CommunityChatMessageStatus status, bool isSystem
});


$CommunityChatMessageBodyCopyWith<$Res> get body;

}
/// @nodoc
class _$CommunityChatMessageEntityCopyWithImpl<$Res>
    implements $CommunityChatMessageEntityCopyWith<$Res> {
  _$CommunityChatMessageEntityCopyWithImpl(this._self, this._then);

  final CommunityChatMessageEntity _self;
  final $Res Function(CommunityChatMessageEntity) _then;

/// Create a copy of CommunityChatMessageEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? messageKey = null,Object? senderId = null,Object? senderNickname = null,Object? senderProfileIcon = freezed,Object? body = null,Object? createdAt = null,Object? status = null,Object? isSystem = null,}) {
  return _then(CommunityChatMessageEntity(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,messageKey: null == messageKey ? _self.messageKey : messageKey // ignore: cast_nullable_to_non_nullable
as String,senderId: null == senderId ? _self.senderId : senderId // ignore: cast_nullable_to_non_nullable
as int,senderNickname: null == senderNickname ? _self.senderNickname : senderNickname // ignore: cast_nullable_to_non_nullable
as String,senderProfileIcon: freezed == senderProfileIcon ? _self.senderProfileIcon : senderProfileIcon // ignore: cast_nullable_to_non_nullable
as int?,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as CommunityChatMessageBody,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CommunityChatMessageStatus,isSystem: null == isSystem ? _self.isSystem : isSystem // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of CommunityChatMessageEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CommunityChatMessageBodyCopyWith<$Res> get body {
  
  return $CommunityChatMessageBodyCopyWith<$Res>(_self.body, (value) {
    return _then(_self.copyWith(body: value));
  });
}
}


/// Adds pattern-matching-related methods to [CommunityChatMessageEntity].
extension CommunityChatMessageEntityPatterns on CommunityChatMessageEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CommunityChatMessageEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CommunityChatMessageEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CommunityChatMessageEntity value)  $default,){
final _that = this;
switch (_that) {
case _CommunityChatMessageEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CommunityChatMessageEntity value)?  $default,){
final _that = this;
switch (_that) {
case _CommunityChatMessageEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? id,  String messageKey,  int senderId,  String senderNickname,  int? senderProfileIcon,  CommunityChatMessageBody body,  DateTime createdAt,  CommunityChatMessageStatus status,  bool isSystem)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CommunityChatMessageEntity() when $default != null:
return $default(_that.id,_that.messageKey,_that.senderId,_that.senderNickname,_that.senderProfileIcon,_that.body,_that.createdAt,_that.status,_that.isSystem);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? id,  String messageKey,  int senderId,  String senderNickname,  int? senderProfileIcon,  CommunityChatMessageBody body,  DateTime createdAt,  CommunityChatMessageStatus status,  bool isSystem)  $default,) {final _that = this;
switch (_that) {
case _CommunityChatMessageEntity():
return $default(_that.id,_that.messageKey,_that.senderId,_that.senderNickname,_that.senderProfileIcon,_that.body,_that.createdAt,_that.status,_that.isSystem);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? id,  String messageKey,  int senderId,  String senderNickname,  int? senderProfileIcon,  CommunityChatMessageBody body,  DateTime createdAt,  CommunityChatMessageStatus status,  bool isSystem)?  $default,) {final _that = this;
switch (_that) {
case _CommunityChatMessageEntity() when $default != null:
return $default(_that.id,_that.messageKey,_that.senderId,_that.senderNickname,_that.senderProfileIcon,_that.body,_that.createdAt,_that.status,_that.isSystem);case _:
  return null;

}
}

}

/// @nodoc


class _CommunityChatMessageEntity extends CommunityChatMessageEntity {
  const _CommunityChatMessageEntity({this.id, required this.messageKey, required this.senderId, required this.senderNickname, this.senderProfileIcon, required this.body, required this.createdAt, this.status = CommunityChatMessageStatus.sent, this.isSystem = false}): super._();
  

@override final  int? id;
@override final  String messageKey;
@override final  int senderId;
@override final  String senderNickname;
/// 프로필 아이콘 번호. 서버가 안 줬으면 null — 화면이 기본 아이콘을 쓴다.
@override final  int? senderProfileIcon;
@override final  CommunityChatMessageBody body;
@override final  DateTime createdAt;
@override@JsonKey() final  CommunityChatMessageStatus status;
/// 와이어 `messageType == 'SYSTEM'`. 본문 타입으로 판정하지 않는 이유: 파서는
/// 모르는 시스템 이벤트를 `unknown` 본문으로 접는데, 서버의 안 읽은 개수 집계는
/// `messageType`으로만 제외한다 — 본문으로 세면 그 경우 숫자가 어긋난다.
@override@JsonKey() final  bool isSystem;

/// Create a copy of CommunityChatMessageEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CommunityChatMessageEntityCopyWith<_CommunityChatMessageEntity> get copyWith => __$CommunityChatMessageEntityCopyWithImpl<_CommunityChatMessageEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CommunityChatMessageEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.messageKey, messageKey) || other.messageKey == messageKey)&&(identical(other.senderId, senderId) || other.senderId == senderId)&&(identical(other.senderNickname, senderNickname) || other.senderNickname == senderNickname)&&(identical(other.senderProfileIcon, senderProfileIcon) || other.senderProfileIcon == senderProfileIcon)&&(identical(other.body, body) || other.body == body)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.status, status) || other.status == status)&&(identical(other.isSystem, isSystem) || other.isSystem == isSystem));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,messageKey,senderId,senderNickname,senderProfileIcon,body,createdAt,status,isSystem);
}

@override
String toString() {
    return 'CommunityChatMessageEntity(id: $id, messageKey: $messageKey, senderId: $senderId, senderNickname: $senderNickname, senderProfileIcon: $senderProfileIcon, body: $body, createdAt: $createdAt, status: $status, isSystem: $isSystem)';
}


}

/// @nodoc
abstract mixin class _$CommunityChatMessageEntityCopyWith<$Res> implements $CommunityChatMessageEntityCopyWith<$Res> {
  factory _$CommunityChatMessageEntityCopyWith(_CommunityChatMessageEntity value, $Res Function(_CommunityChatMessageEntity) _then) = __$CommunityChatMessageEntityCopyWithImpl;
@override @useResult
$Res call({
 int? id, String messageKey, int senderId, String senderNickname, int? senderProfileIcon, CommunityChatMessageBody body, DateTime createdAt, CommunityChatMessageStatus status, bool isSystem
});


@override $CommunityChatMessageBodyCopyWith<$Res> get body;

}
/// @nodoc
class __$CommunityChatMessageEntityCopyWithImpl<$Res>
    implements _$CommunityChatMessageEntityCopyWith<$Res> {
  __$CommunityChatMessageEntityCopyWithImpl(this._self, this._then);

  final _CommunityChatMessageEntity _self;
  final $Res Function(_CommunityChatMessageEntity) _then;

/// Create a copy of CommunityChatMessageEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? messageKey = null,Object? senderId = null,Object? senderNickname = null,Object? senderProfileIcon = freezed,Object? body = null,Object? createdAt = null,Object? status = null,Object? isSystem = null,}) {
  return _then(_CommunityChatMessageEntity(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,messageKey: null == messageKey ? _self.messageKey : messageKey // ignore: cast_nullable_to_non_nullable
as String,senderId: null == senderId ? _self.senderId : senderId // ignore: cast_nullable_to_non_nullable
as int,senderNickname: null == senderNickname ? _self.senderNickname : senderNickname // ignore: cast_nullable_to_non_nullable
as String,senderProfileIcon: freezed == senderProfileIcon ? _self.senderProfileIcon : senderProfileIcon // ignore: cast_nullable_to_non_nullable
as int?,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as CommunityChatMessageBody,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CommunityChatMessageStatus,isSystem: null == isSystem ? _self.isSystem : isSystem // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of CommunityChatMessageEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CommunityChatMessageBodyCopyWith<$Res> get body {
  
  return $CommunityChatMessageBodyCopyWith<$Res>(_self.body, (value) {
    return _then(_self.copyWith(body: value));
  });
}
}

// dart format on
