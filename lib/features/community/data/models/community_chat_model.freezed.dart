// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'community_chat_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CommunityChatLastMessageResponseModel {

 int get id;/// 본문. `SYSTEM`·`GAME_INVITE`는 JSON 문자열이다 —
/// 해석은 `communityChatMessageBodyFromWire`가 한다.
 String? get message; String? get messageType; DateTime? get createdAt; String? get senderNickname;/// 프로필 아이콘 번호. 탈퇴자는 기본값이 채워져 온다 (DEC-0041).
 int? get senderProfileIcon;
/// Create a copy of CommunityChatLastMessageResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommunityChatLastMessageResponseModelCopyWith<CommunityChatLastMessageResponseModel> get copyWith => _$CommunityChatLastMessageResponseModelCopyWithImpl<CommunityChatLastMessageResponseModel>(this as CommunityChatLastMessageResponseModel, _$identity);

  /// Serializes this CommunityChatLastMessageResponseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CommunityChatLastMessageResponseModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CommunityChatLastMessageResponseModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.message, _this.message) || other.message == _this.message)&&(identical(other.messageType, _this.messageType) || other.messageType == _this.messageType)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.senderNickname, _this.senderNickname) || other.senderNickname == _this.senderNickname)&&(identical(other.senderProfileIcon, _this.senderProfileIcon) || other.senderProfileIcon == _this.senderProfileIcon));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CommunityChatLastMessageResponseModel;
  return Object.hash(runtimeType,_this.id,_this.message,_this.messageType,_this.createdAt,_this.senderNickname,_this.senderProfileIcon);
}

@override
String toString() {
  final _this = this as CommunityChatLastMessageResponseModel;
  return 'CommunityChatLastMessageResponseModel(id: ${_this.id}, message: ${_this.message}, messageType: ${_this.messageType}, createdAt: ${_this.createdAt}, senderNickname: ${_this.senderNickname}, senderProfileIcon: ${_this.senderProfileIcon})';
}


}

/// @nodoc
abstract mixin class $CommunityChatLastMessageResponseModelCopyWith<$Res>  {
  factory $CommunityChatLastMessageResponseModelCopyWith(CommunityChatLastMessageResponseModel value, $Res Function(CommunityChatLastMessageResponseModel) _then) = _$CommunityChatLastMessageResponseModelCopyWithImpl;
@useResult
$Res call({
 int id, String? message, String? messageType, DateTime? createdAt, String? senderNickname, int? senderProfileIcon
});




}
/// @nodoc
class _$CommunityChatLastMessageResponseModelCopyWithImpl<$Res>
    implements $CommunityChatLastMessageResponseModelCopyWith<$Res> {
  _$CommunityChatLastMessageResponseModelCopyWithImpl(this._self, this._then);

  final CommunityChatLastMessageResponseModel _self;
  final $Res Function(CommunityChatLastMessageResponseModel) _then;

/// Create a copy of CommunityChatLastMessageResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? message = freezed,Object? messageType = freezed,Object? createdAt = freezed,Object? senderNickname = freezed,Object? senderProfileIcon = freezed,}) {
  return _then(CommunityChatLastMessageResponseModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,messageType: freezed == messageType ? _self.messageType : messageType // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,senderNickname: freezed == senderNickname ? _self.senderNickname : senderNickname // ignore: cast_nullable_to_non_nullable
as String?,senderProfileIcon: freezed == senderProfileIcon ? _self.senderProfileIcon : senderProfileIcon // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [CommunityChatLastMessageResponseModel].
extension CommunityChatLastMessageResponseModelPatterns on CommunityChatLastMessageResponseModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CommunityChatLastMessageResponseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CommunityChatLastMessageResponseModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CommunityChatLastMessageResponseModel value)  $default,){
final _that = this;
switch (_that) {
case _CommunityChatLastMessageResponseModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CommunityChatLastMessageResponseModel value)?  $default,){
final _that = this;
switch (_that) {
case _CommunityChatLastMessageResponseModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String? message,  String? messageType,  DateTime? createdAt,  String? senderNickname,  int? senderProfileIcon)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CommunityChatLastMessageResponseModel() when $default != null:
return $default(_that.id,_that.message,_that.messageType,_that.createdAt,_that.senderNickname,_that.senderProfileIcon);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String? message,  String? messageType,  DateTime? createdAt,  String? senderNickname,  int? senderProfileIcon)  $default,) {final _that = this;
switch (_that) {
case _CommunityChatLastMessageResponseModel():
return $default(_that.id,_that.message,_that.messageType,_that.createdAt,_that.senderNickname,_that.senderProfileIcon);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String? message,  String? messageType,  DateTime? createdAt,  String? senderNickname,  int? senderProfileIcon)?  $default,) {final _that = this;
switch (_that) {
case _CommunityChatLastMessageResponseModel() when $default != null:
return $default(_that.id,_that.message,_that.messageType,_that.createdAt,_that.senderNickname,_that.senderProfileIcon);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CommunityChatLastMessageResponseModel implements CommunityChatLastMessageResponseModel {
  const _CommunityChatLastMessageResponseModel({required this.id, this.message, this.messageType, this.createdAt, this.senderNickname, this.senderProfileIcon});
  factory _CommunityChatLastMessageResponseModel.fromJson(Map<String, dynamic> json) => _$CommunityChatLastMessageResponseModelFromJson(json);

@override final  int id;
/// 본문. `SYSTEM`·`GAME_INVITE`는 JSON 문자열이다 —
/// 해석은 `communityChatMessageBodyFromWire`가 한다.
@override final  String? message;
@override final  String? messageType;
@override final  DateTime? createdAt;
@override final  String? senderNickname;
/// 프로필 아이콘 번호. 탈퇴자는 기본값이 채워져 온다 (DEC-0041).
@override final  int? senderProfileIcon;

/// Create a copy of CommunityChatLastMessageResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CommunityChatLastMessageResponseModelCopyWith<_CommunityChatLastMessageResponseModel> get copyWith => __$CommunityChatLastMessageResponseModelCopyWithImpl<_CommunityChatLastMessageResponseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CommunityChatLastMessageResponseModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CommunityChatLastMessageResponseModel&&(identical(other.id, id) || other.id == id)&&(identical(other.message, message) || other.message == message)&&(identical(other.messageType, messageType) || other.messageType == messageType)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.senderNickname, senderNickname) || other.senderNickname == senderNickname)&&(identical(other.senderProfileIcon, senderProfileIcon) || other.senderProfileIcon == senderProfileIcon));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,message,messageType,createdAt,senderNickname,senderProfileIcon);
}

@override
String toString() {
    return 'CommunityChatLastMessageResponseModel(id: $id, message: $message, messageType: $messageType, createdAt: $createdAt, senderNickname: $senderNickname, senderProfileIcon: $senderProfileIcon)';
}


}

/// @nodoc
abstract mixin class _$CommunityChatLastMessageResponseModelCopyWith<$Res> implements $CommunityChatLastMessageResponseModelCopyWith<$Res> {
  factory _$CommunityChatLastMessageResponseModelCopyWith(_CommunityChatLastMessageResponseModel value, $Res Function(_CommunityChatLastMessageResponseModel) _then) = __$CommunityChatLastMessageResponseModelCopyWithImpl;
@override @useResult
$Res call({
 int id, String? message, String? messageType, DateTime? createdAt, String? senderNickname, int? senderProfileIcon
});




}
/// @nodoc
class __$CommunityChatLastMessageResponseModelCopyWithImpl<$Res>
    implements _$CommunityChatLastMessageResponseModelCopyWith<$Res> {
  __$CommunityChatLastMessageResponseModelCopyWithImpl(this._self, this._then);

  final _CommunityChatLastMessageResponseModel _self;
  final $Res Function(_CommunityChatLastMessageResponseModel) _then;

/// Create a copy of CommunityChatLastMessageResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? message = freezed,Object? messageType = freezed,Object? createdAt = freezed,Object? senderNickname = freezed,Object? senderProfileIcon = freezed,}) {
  return _then(_CommunityChatLastMessageResponseModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,messageType: freezed == messageType ? _self.messageType : messageType // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,senderNickname: freezed == senderNickname ? _self.senderNickname : senderNickname // ignore: cast_nullable_to_non_nullable
as String?,senderProfileIcon: freezed == senderProfileIcon ? _self.senderProfileIcon : senderProfileIcon // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$CommunityChatRoomResponseModel {

 int get postId;/// 게시글 제목. 스키마에 required가 없어 nullable로 받는다 — 제목 한 줄이
/// 비는 편이 목록 전체가 파싱 실패로 날아가는 것보다 낫다 (LSN-0009).
 String? get title; String? get status; DateTime? get meetingAt; int? get memberCount;/// 아직 대화가 없는 방은 null이다. 목록에서 맨 뒤로 밀린다.
 CommunityChatLastMessageResponseModel? get lastMessage;/// 안 읽은 메시지 수 (v2.26.0, DEC-0044). 서버가 방별 읽음 커서로 센다 —
/// 내가 보낸 것과 입장·퇴장 안내는 제외. 앱은 이 값을 기준선으로 +1 한다.
 int get unreadCount;
/// Create a copy of CommunityChatRoomResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommunityChatRoomResponseModelCopyWith<CommunityChatRoomResponseModel> get copyWith => _$CommunityChatRoomResponseModelCopyWithImpl<CommunityChatRoomResponseModel>(this as CommunityChatRoomResponseModel, _$identity);

  /// Serializes this CommunityChatRoomResponseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CommunityChatRoomResponseModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CommunityChatRoomResponseModel&&(identical(other.postId, _this.postId) || other.postId == _this.postId)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.meetingAt, _this.meetingAt) || other.meetingAt == _this.meetingAt)&&(identical(other.memberCount, _this.memberCount) || other.memberCount == _this.memberCount)&&(identical(other.lastMessage, _this.lastMessage) || other.lastMessage == _this.lastMessage)&&(identical(other.unreadCount, _this.unreadCount) || other.unreadCount == _this.unreadCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CommunityChatRoomResponseModel;
  return Object.hash(runtimeType,_this.postId,_this.title,_this.status,_this.meetingAt,_this.memberCount,_this.lastMessage,_this.unreadCount);
}

@override
String toString() {
  final _this = this as CommunityChatRoomResponseModel;
  return 'CommunityChatRoomResponseModel(postId: ${_this.postId}, title: ${_this.title}, status: ${_this.status}, meetingAt: ${_this.meetingAt}, memberCount: ${_this.memberCount}, lastMessage: ${_this.lastMessage}, unreadCount: ${_this.unreadCount})';
}


}

/// @nodoc
abstract mixin class $CommunityChatRoomResponseModelCopyWith<$Res>  {
  factory $CommunityChatRoomResponseModelCopyWith(CommunityChatRoomResponseModel value, $Res Function(CommunityChatRoomResponseModel) _then) = _$CommunityChatRoomResponseModelCopyWithImpl;
@useResult
$Res call({
 int postId, String? title, String? status, DateTime? meetingAt, int? memberCount, CommunityChatLastMessageResponseModel? lastMessage, int unreadCount
});


$CommunityChatLastMessageResponseModelCopyWith<$Res>? get lastMessage;

}
/// @nodoc
class _$CommunityChatRoomResponseModelCopyWithImpl<$Res>
    implements $CommunityChatRoomResponseModelCopyWith<$Res> {
  _$CommunityChatRoomResponseModelCopyWithImpl(this._self, this._then);

  final CommunityChatRoomResponseModel _self;
  final $Res Function(CommunityChatRoomResponseModel) _then;

/// Create a copy of CommunityChatRoomResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? postId = null,Object? title = freezed,Object? status = freezed,Object? meetingAt = freezed,Object? memberCount = freezed,Object? lastMessage = freezed,Object? unreadCount = null,}) {
  return _then(CommunityChatRoomResponseModel(
postId: null == postId ? _self.postId : postId // ignore: cast_nullable_to_non_nullable
as int,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,meetingAt: freezed == meetingAt ? _self.meetingAt : meetingAt // ignore: cast_nullable_to_non_nullable
as DateTime?,memberCount: freezed == memberCount ? _self.memberCount : memberCount // ignore: cast_nullable_to_non_nullable
as int?,lastMessage: freezed == lastMessage ? _self.lastMessage : lastMessage // ignore: cast_nullable_to_non_nullable
as CommunityChatLastMessageResponseModel?,unreadCount: null == unreadCount ? _self.unreadCount : unreadCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of CommunityChatRoomResponseModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CommunityChatLastMessageResponseModelCopyWith<$Res>? get lastMessage {
    if (_self.lastMessage == null) {
    return null;
  }

  return $CommunityChatLastMessageResponseModelCopyWith<$Res>(_self.lastMessage!, (value) {
    return _then(_self.copyWith(lastMessage: value));
  });
}
}


/// Adds pattern-matching-related methods to [CommunityChatRoomResponseModel].
extension CommunityChatRoomResponseModelPatterns on CommunityChatRoomResponseModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CommunityChatRoomResponseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CommunityChatRoomResponseModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CommunityChatRoomResponseModel value)  $default,){
final _that = this;
switch (_that) {
case _CommunityChatRoomResponseModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CommunityChatRoomResponseModel value)?  $default,){
final _that = this;
switch (_that) {
case _CommunityChatRoomResponseModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int postId,  String? title,  String? status,  DateTime? meetingAt,  int? memberCount,  CommunityChatLastMessageResponseModel? lastMessage,  int unreadCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CommunityChatRoomResponseModel() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int postId,  String? title,  String? status,  DateTime? meetingAt,  int? memberCount,  CommunityChatLastMessageResponseModel? lastMessage,  int unreadCount)  $default,) {final _that = this;
switch (_that) {
case _CommunityChatRoomResponseModel():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int postId,  String? title,  String? status,  DateTime? meetingAt,  int? memberCount,  CommunityChatLastMessageResponseModel? lastMessage,  int unreadCount)?  $default,) {final _that = this;
switch (_that) {
case _CommunityChatRoomResponseModel() when $default != null:
return $default(_that.postId,_that.title,_that.status,_that.meetingAt,_that.memberCount,_that.lastMessage,_that.unreadCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CommunityChatRoomResponseModel implements CommunityChatRoomResponseModel {
  const _CommunityChatRoomResponseModel({required this.postId, this.title, this.status, this.meetingAt, this.memberCount, this.lastMessage, this.unreadCount = 0});
  factory _CommunityChatRoomResponseModel.fromJson(Map<String, dynamic> json) => _$CommunityChatRoomResponseModelFromJson(json);

@override final  int postId;
/// 게시글 제목. 스키마에 required가 없어 nullable로 받는다 — 제목 한 줄이
/// 비는 편이 목록 전체가 파싱 실패로 날아가는 것보다 낫다 (LSN-0009).
@override final  String? title;
@override final  String? status;
@override final  DateTime? meetingAt;
@override final  int? memberCount;
/// 아직 대화가 없는 방은 null이다. 목록에서 맨 뒤로 밀린다.
@override final  CommunityChatLastMessageResponseModel? lastMessage;
/// 안 읽은 메시지 수 (v2.26.0, DEC-0044). 서버가 방별 읽음 커서로 센다 —
/// 내가 보낸 것과 입장·퇴장 안내는 제외. 앱은 이 값을 기준선으로 +1 한다.
@override@JsonKey() final  int unreadCount;

/// Create a copy of CommunityChatRoomResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CommunityChatRoomResponseModelCopyWith<_CommunityChatRoomResponseModel> get copyWith => __$CommunityChatRoomResponseModelCopyWithImpl<_CommunityChatRoomResponseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CommunityChatRoomResponseModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CommunityChatRoomResponseModel&&(identical(other.postId, postId) || other.postId == postId)&&(identical(other.title, title) || other.title == title)&&(identical(other.status, status) || other.status == status)&&(identical(other.meetingAt, meetingAt) || other.meetingAt == meetingAt)&&(identical(other.memberCount, memberCount) || other.memberCount == memberCount)&&(identical(other.lastMessage, lastMessage) || other.lastMessage == lastMessage)&&(identical(other.unreadCount, unreadCount) || other.unreadCount == unreadCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,postId,title,status,meetingAt,memberCount,lastMessage,unreadCount);
}

@override
String toString() {
    return 'CommunityChatRoomResponseModel(postId: $postId, title: $title, status: $status, meetingAt: $meetingAt, memberCount: $memberCount, lastMessage: $lastMessage, unreadCount: $unreadCount)';
}


}

/// @nodoc
abstract mixin class _$CommunityChatRoomResponseModelCopyWith<$Res> implements $CommunityChatRoomResponseModelCopyWith<$Res> {
  factory _$CommunityChatRoomResponseModelCopyWith(_CommunityChatRoomResponseModel value, $Res Function(_CommunityChatRoomResponseModel) _then) = __$CommunityChatRoomResponseModelCopyWithImpl;
@override @useResult
$Res call({
 int postId, String? title, String? status, DateTime? meetingAt, int? memberCount, CommunityChatLastMessageResponseModel? lastMessage, int unreadCount
});


@override $CommunityChatLastMessageResponseModelCopyWith<$Res>? get lastMessage;

}
/// @nodoc
class __$CommunityChatRoomResponseModelCopyWithImpl<$Res>
    implements _$CommunityChatRoomResponseModelCopyWith<$Res> {
  __$CommunityChatRoomResponseModelCopyWithImpl(this._self, this._then);

  final _CommunityChatRoomResponseModel _self;
  final $Res Function(_CommunityChatRoomResponseModel) _then;

/// Create a copy of CommunityChatRoomResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? postId = null,Object? title = freezed,Object? status = freezed,Object? meetingAt = freezed,Object? memberCount = freezed,Object? lastMessage = freezed,Object? unreadCount = null,}) {
  return _then(_CommunityChatRoomResponseModel(
postId: null == postId ? _self.postId : postId // ignore: cast_nullable_to_non_nullable
as int,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,meetingAt: freezed == meetingAt ? _self.meetingAt : meetingAt // ignore: cast_nullable_to_non_nullable
as DateTime?,memberCount: freezed == memberCount ? _self.memberCount : memberCount // ignore: cast_nullable_to_non_nullable
as int?,lastMessage: freezed == lastMessage ? _self.lastMessage : lastMessage // ignore: cast_nullable_to_non_nullable
as CommunityChatLastMessageResponseModel?,unreadCount: null == unreadCount ? _self.unreadCount : unreadCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of CommunityChatRoomResponseModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CommunityChatLastMessageResponseModelCopyWith<$Res>? get lastMessage {
    if (_self.lastMessage == null) {
    return null;
  }

  return $CommunityChatLastMessageResponseModelCopyWith<$Res>(_self.lastMessage!, (value) {
    return _then(_self.copyWith(lastMessage: value));
  });
}
}


/// @nodoc
mixin _$CommunityChatRoomListResponseModel {

 List<CommunityChatRoomResponseModel> get chatRooms;
/// Create a copy of CommunityChatRoomListResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommunityChatRoomListResponseModelCopyWith<CommunityChatRoomListResponseModel> get copyWith => _$CommunityChatRoomListResponseModelCopyWithImpl<CommunityChatRoomListResponseModel>(this as CommunityChatRoomListResponseModel, _$identity);

  /// Serializes this CommunityChatRoomListResponseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CommunityChatRoomListResponseModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CommunityChatRoomListResponseModel&&const DeepCollectionEquality().equals(other.chatRooms, _this.chatRooms));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CommunityChatRoomListResponseModel;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.chatRooms));
}

@override
String toString() {
  final _this = this as CommunityChatRoomListResponseModel;
  return 'CommunityChatRoomListResponseModel(chatRooms: ${_this.chatRooms})';
}


}

/// @nodoc
abstract mixin class $CommunityChatRoomListResponseModelCopyWith<$Res>  {
  factory $CommunityChatRoomListResponseModelCopyWith(CommunityChatRoomListResponseModel value, $Res Function(CommunityChatRoomListResponseModel) _then) = _$CommunityChatRoomListResponseModelCopyWithImpl;
@useResult
$Res call({
 List<CommunityChatRoomResponseModel> chatRooms
});




}
/// @nodoc
class _$CommunityChatRoomListResponseModelCopyWithImpl<$Res>
    implements $CommunityChatRoomListResponseModelCopyWith<$Res> {
  _$CommunityChatRoomListResponseModelCopyWithImpl(this._self, this._then);

  final CommunityChatRoomListResponseModel _self;
  final $Res Function(CommunityChatRoomListResponseModel) _then;

/// Create a copy of CommunityChatRoomListResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? chatRooms = null,}) {
  return _then(CommunityChatRoomListResponseModel(
chatRooms: null == chatRooms ? _self.chatRooms : chatRooms // ignore: cast_nullable_to_non_nullable
as List<CommunityChatRoomResponseModel>,
  ));
}

}


/// Adds pattern-matching-related methods to [CommunityChatRoomListResponseModel].
extension CommunityChatRoomListResponseModelPatterns on CommunityChatRoomListResponseModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CommunityChatRoomListResponseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CommunityChatRoomListResponseModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CommunityChatRoomListResponseModel value)  $default,){
final _that = this;
switch (_that) {
case _CommunityChatRoomListResponseModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CommunityChatRoomListResponseModel value)?  $default,){
final _that = this;
switch (_that) {
case _CommunityChatRoomListResponseModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<CommunityChatRoomResponseModel> chatRooms)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CommunityChatRoomListResponseModel() when $default != null:
return $default(_that.chatRooms);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<CommunityChatRoomResponseModel> chatRooms)  $default,) {final _that = this;
switch (_that) {
case _CommunityChatRoomListResponseModel():
return $default(_that.chatRooms);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<CommunityChatRoomResponseModel> chatRooms)?  $default,) {final _that = this;
switch (_that) {
case _CommunityChatRoomListResponseModel() when $default != null:
return $default(_that.chatRooms);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CommunityChatRoomListResponseModel implements CommunityChatRoomListResponseModel {
  const _CommunityChatRoomListResponseModel({ List<CommunityChatRoomResponseModel> chatRooms = const <CommunityChatRoomResponseModel>[]}): _chatRooms = chatRooms;
  factory _CommunityChatRoomListResponseModel.fromJson(Map<String, dynamic> json) => _$CommunityChatRoomListResponseModelFromJson(json);

 final  List<CommunityChatRoomResponseModel> _chatRooms;
@override@JsonKey() List<CommunityChatRoomResponseModel> get chatRooms {
  if (_chatRooms is EqualUnmodifiableListView) return _chatRooms;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_chatRooms);
}


/// Create a copy of CommunityChatRoomListResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CommunityChatRoomListResponseModelCopyWith<_CommunityChatRoomListResponseModel> get copyWith => __$CommunityChatRoomListResponseModelCopyWithImpl<_CommunityChatRoomListResponseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CommunityChatRoomListResponseModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CommunityChatRoomListResponseModel&&const DeepCollectionEquality().equals(other.chatRooms, _chatRooms));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_chatRooms));
}

@override
String toString() {
    return 'CommunityChatRoomListResponseModel(chatRooms: $chatRooms)';
}


}

/// @nodoc
abstract mixin class _$CommunityChatRoomListResponseModelCopyWith<$Res> implements $CommunityChatRoomListResponseModelCopyWith<$Res> {
  factory _$CommunityChatRoomListResponseModelCopyWith(_CommunityChatRoomListResponseModel value, $Res Function(_CommunityChatRoomListResponseModel) _then) = __$CommunityChatRoomListResponseModelCopyWithImpl;
@override @useResult
$Res call({
 List<CommunityChatRoomResponseModel> chatRooms
});




}
/// @nodoc
class __$CommunityChatRoomListResponseModelCopyWithImpl<$Res>
    implements _$CommunityChatRoomListResponseModelCopyWith<$Res> {
  __$CommunityChatRoomListResponseModelCopyWithImpl(this._self, this._then);

  final _CommunityChatRoomListResponseModel _self;
  final $Res Function(_CommunityChatRoomListResponseModel) _then;

/// Create a copy of CommunityChatRoomListResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? chatRooms = null,}) {
  return _then(_CommunityChatRoomListResponseModel(
chatRooms: null == chatRooms ? _self._chatRooms : chatRooms // ignore: cast_nullable_to_non_nullable
as List<CommunityChatRoomResponseModel>,
  ));
}


}


/// @nodoc
mixin _$CommunityChatMessageResponseModel {

 int get id;/// 앱이 만든 UUID. 낙관적 말풍선을 에코와 맞추는 열쇠다.
 String? get messageKey; int? get senderId; String? get senderNickname;/// 프로필 아이콘 번호. REST 내역과 소켓 브로드캐스트가 같은 이름으로 실어
/// 보내므로(소켓은 BE #178에서 붙었다) 이 DTO 하나로 둘 다 읽는다.
/// 값이 없으면 화면이 기본 아이콘으로 물러선다.
 int? get senderProfileIcon;/// 이 메시지가 속한 방. 소켓 payload에만 실린다(REST 내역에는 없다 — 경로가
/// 이미 방을 가리키므로). 유저당 알림 채널은 모든 방의 메시지를 한 구독으로
/// 받기 때문에 이 값이 없으면 어느 방 이벤트인지 알 수 없다 (DEC-0045).
 int? get communityPostId;/// 본문. `SYSTEM`·`GAME_INVITE`는 JSON 문자열이다.
 String? get message; String? get messageType; DateTime? get createdAt;
/// Create a copy of CommunityChatMessageResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommunityChatMessageResponseModelCopyWith<CommunityChatMessageResponseModel> get copyWith => _$CommunityChatMessageResponseModelCopyWithImpl<CommunityChatMessageResponseModel>(this as CommunityChatMessageResponseModel, _$identity);

  /// Serializes this CommunityChatMessageResponseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CommunityChatMessageResponseModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CommunityChatMessageResponseModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.messageKey, _this.messageKey) || other.messageKey == _this.messageKey)&&(identical(other.senderId, _this.senderId) || other.senderId == _this.senderId)&&(identical(other.senderNickname, _this.senderNickname) || other.senderNickname == _this.senderNickname)&&(identical(other.senderProfileIcon, _this.senderProfileIcon) || other.senderProfileIcon == _this.senderProfileIcon)&&(identical(other.communityPostId, _this.communityPostId) || other.communityPostId == _this.communityPostId)&&(identical(other.message, _this.message) || other.message == _this.message)&&(identical(other.messageType, _this.messageType) || other.messageType == _this.messageType)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CommunityChatMessageResponseModel;
  return Object.hash(runtimeType,_this.id,_this.messageKey,_this.senderId,_this.senderNickname,_this.senderProfileIcon,_this.communityPostId,_this.message,_this.messageType,_this.createdAt);
}

@override
String toString() {
  final _this = this as CommunityChatMessageResponseModel;
  return 'CommunityChatMessageResponseModel(id: ${_this.id}, messageKey: ${_this.messageKey}, senderId: ${_this.senderId}, senderNickname: ${_this.senderNickname}, senderProfileIcon: ${_this.senderProfileIcon}, communityPostId: ${_this.communityPostId}, message: ${_this.message}, messageType: ${_this.messageType}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $CommunityChatMessageResponseModelCopyWith<$Res>  {
  factory $CommunityChatMessageResponseModelCopyWith(CommunityChatMessageResponseModel value, $Res Function(CommunityChatMessageResponseModel) _then) = _$CommunityChatMessageResponseModelCopyWithImpl;
@useResult
$Res call({
 int id, String? messageKey, int? senderId, String? senderNickname, int? senderProfileIcon, int? communityPostId, String? message, String? messageType, DateTime? createdAt
});




}
/// @nodoc
class _$CommunityChatMessageResponseModelCopyWithImpl<$Res>
    implements $CommunityChatMessageResponseModelCopyWith<$Res> {
  _$CommunityChatMessageResponseModelCopyWithImpl(this._self, this._then);

  final CommunityChatMessageResponseModel _self;
  final $Res Function(CommunityChatMessageResponseModel) _then;

/// Create a copy of CommunityChatMessageResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? messageKey = freezed,Object? senderId = freezed,Object? senderNickname = freezed,Object? senderProfileIcon = freezed,Object? communityPostId = freezed,Object? message = freezed,Object? messageType = freezed,Object? createdAt = freezed,}) {
  return _then(CommunityChatMessageResponseModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,messageKey: freezed == messageKey ? _self.messageKey : messageKey // ignore: cast_nullable_to_non_nullable
as String?,senderId: freezed == senderId ? _self.senderId : senderId // ignore: cast_nullable_to_non_nullable
as int?,senderNickname: freezed == senderNickname ? _self.senderNickname : senderNickname // ignore: cast_nullable_to_non_nullable
as String?,senderProfileIcon: freezed == senderProfileIcon ? _self.senderProfileIcon : senderProfileIcon // ignore: cast_nullable_to_non_nullable
as int?,communityPostId: freezed == communityPostId ? _self.communityPostId : communityPostId // ignore: cast_nullable_to_non_nullable
as int?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,messageType: freezed == messageType ? _self.messageType : messageType // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [CommunityChatMessageResponseModel].
extension CommunityChatMessageResponseModelPatterns on CommunityChatMessageResponseModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CommunityChatMessageResponseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CommunityChatMessageResponseModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CommunityChatMessageResponseModel value)  $default,){
final _that = this;
switch (_that) {
case _CommunityChatMessageResponseModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CommunityChatMessageResponseModel value)?  $default,){
final _that = this;
switch (_that) {
case _CommunityChatMessageResponseModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String? messageKey,  int? senderId,  String? senderNickname,  int? senderProfileIcon,  int? communityPostId,  String? message,  String? messageType,  DateTime? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CommunityChatMessageResponseModel() when $default != null:
return $default(_that.id,_that.messageKey,_that.senderId,_that.senderNickname,_that.senderProfileIcon,_that.communityPostId,_that.message,_that.messageType,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String? messageKey,  int? senderId,  String? senderNickname,  int? senderProfileIcon,  int? communityPostId,  String? message,  String? messageType,  DateTime? createdAt)  $default,) {final _that = this;
switch (_that) {
case _CommunityChatMessageResponseModel():
return $default(_that.id,_that.messageKey,_that.senderId,_that.senderNickname,_that.senderProfileIcon,_that.communityPostId,_that.message,_that.messageType,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String? messageKey,  int? senderId,  String? senderNickname,  int? senderProfileIcon,  int? communityPostId,  String? message,  String? messageType,  DateTime? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _CommunityChatMessageResponseModel() when $default != null:
return $default(_that.id,_that.messageKey,_that.senderId,_that.senderNickname,_that.senderProfileIcon,_that.communityPostId,_that.message,_that.messageType,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CommunityChatMessageResponseModel implements CommunityChatMessageResponseModel {
  const _CommunityChatMessageResponseModel({required this.id, this.messageKey, this.senderId, this.senderNickname, this.senderProfileIcon, this.communityPostId, this.message, this.messageType, this.createdAt});
  factory _CommunityChatMessageResponseModel.fromJson(Map<String, dynamic> json) => _$CommunityChatMessageResponseModelFromJson(json);

@override final  int id;
/// 앱이 만든 UUID. 낙관적 말풍선을 에코와 맞추는 열쇠다.
@override final  String? messageKey;
@override final  int? senderId;
@override final  String? senderNickname;
/// 프로필 아이콘 번호. REST 내역과 소켓 브로드캐스트가 같은 이름으로 실어
/// 보내므로(소켓은 BE #178에서 붙었다) 이 DTO 하나로 둘 다 읽는다.
/// 값이 없으면 화면이 기본 아이콘으로 물러선다.
@override final  int? senderProfileIcon;
/// 이 메시지가 속한 방. 소켓 payload에만 실린다(REST 내역에는 없다 — 경로가
/// 이미 방을 가리키므로). 유저당 알림 채널은 모든 방의 메시지를 한 구독으로
/// 받기 때문에 이 값이 없으면 어느 방 이벤트인지 알 수 없다 (DEC-0045).
@override final  int? communityPostId;
/// 본문. `SYSTEM`·`GAME_INVITE`는 JSON 문자열이다.
@override final  String? message;
@override final  String? messageType;
@override final  DateTime? createdAt;

/// Create a copy of CommunityChatMessageResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CommunityChatMessageResponseModelCopyWith<_CommunityChatMessageResponseModel> get copyWith => __$CommunityChatMessageResponseModelCopyWithImpl<_CommunityChatMessageResponseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CommunityChatMessageResponseModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CommunityChatMessageResponseModel&&(identical(other.id, id) || other.id == id)&&(identical(other.messageKey, messageKey) || other.messageKey == messageKey)&&(identical(other.senderId, senderId) || other.senderId == senderId)&&(identical(other.senderNickname, senderNickname) || other.senderNickname == senderNickname)&&(identical(other.senderProfileIcon, senderProfileIcon) || other.senderProfileIcon == senderProfileIcon)&&(identical(other.communityPostId, communityPostId) || other.communityPostId == communityPostId)&&(identical(other.message, message) || other.message == message)&&(identical(other.messageType, messageType) || other.messageType == messageType)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,messageKey,senderId,senderNickname,senderProfileIcon,communityPostId,message,messageType,createdAt);
}

@override
String toString() {
    return 'CommunityChatMessageResponseModel(id: $id, messageKey: $messageKey, senderId: $senderId, senderNickname: $senderNickname, senderProfileIcon: $senderProfileIcon, communityPostId: $communityPostId, message: $message, messageType: $messageType, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$CommunityChatMessageResponseModelCopyWith<$Res> implements $CommunityChatMessageResponseModelCopyWith<$Res> {
  factory _$CommunityChatMessageResponseModelCopyWith(_CommunityChatMessageResponseModel value, $Res Function(_CommunityChatMessageResponseModel) _then) = __$CommunityChatMessageResponseModelCopyWithImpl;
@override @useResult
$Res call({
 int id, String? messageKey, int? senderId, String? senderNickname, int? senderProfileIcon, int? communityPostId, String? message, String? messageType, DateTime? createdAt
});




}
/// @nodoc
class __$CommunityChatMessageResponseModelCopyWithImpl<$Res>
    implements _$CommunityChatMessageResponseModelCopyWith<$Res> {
  __$CommunityChatMessageResponseModelCopyWithImpl(this._self, this._then);

  final _CommunityChatMessageResponseModel _self;
  final $Res Function(_CommunityChatMessageResponseModel) _then;

/// Create a copy of CommunityChatMessageResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? messageKey = freezed,Object? senderId = freezed,Object? senderNickname = freezed,Object? senderProfileIcon = freezed,Object? communityPostId = freezed,Object? message = freezed,Object? messageType = freezed,Object? createdAt = freezed,}) {
  return _then(_CommunityChatMessageResponseModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,messageKey: freezed == messageKey ? _self.messageKey : messageKey // ignore: cast_nullable_to_non_nullable
as String?,senderId: freezed == senderId ? _self.senderId : senderId // ignore: cast_nullable_to_non_nullable
as int?,senderNickname: freezed == senderNickname ? _self.senderNickname : senderNickname // ignore: cast_nullable_to_non_nullable
as String?,senderProfileIcon: freezed == senderProfileIcon ? _self.senderProfileIcon : senderProfileIcon // ignore: cast_nullable_to_non_nullable
as int?,communityPostId: freezed == communityPostId ? _self.communityPostId : communityPostId // ignore: cast_nullable_to_non_nullable
as int?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,messageType: freezed == messageType ? _self.messageType : messageType // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$CommunityChatHistoryResponseModel {

 List<CommunityChatMessageResponseModel> get messages; int? get nextCursor; bool get hasNext;
/// Create a copy of CommunityChatHistoryResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommunityChatHistoryResponseModelCopyWith<CommunityChatHistoryResponseModel> get copyWith => _$CommunityChatHistoryResponseModelCopyWithImpl<CommunityChatHistoryResponseModel>(this as CommunityChatHistoryResponseModel, _$identity);

  /// Serializes this CommunityChatHistoryResponseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CommunityChatHistoryResponseModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CommunityChatHistoryResponseModel&&const DeepCollectionEquality().equals(other.messages, _this.messages)&&(identical(other.nextCursor, _this.nextCursor) || other.nextCursor == _this.nextCursor)&&(identical(other.hasNext, _this.hasNext) || other.hasNext == _this.hasNext));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CommunityChatHistoryResponseModel;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.messages),_this.nextCursor,_this.hasNext);
}

@override
String toString() {
  final _this = this as CommunityChatHistoryResponseModel;
  return 'CommunityChatHistoryResponseModel(messages: ${_this.messages}, nextCursor: ${_this.nextCursor}, hasNext: ${_this.hasNext})';
}


}

/// @nodoc
abstract mixin class $CommunityChatHistoryResponseModelCopyWith<$Res>  {
  factory $CommunityChatHistoryResponseModelCopyWith(CommunityChatHistoryResponseModel value, $Res Function(CommunityChatHistoryResponseModel) _then) = _$CommunityChatHistoryResponseModelCopyWithImpl;
@useResult
$Res call({
 List<CommunityChatMessageResponseModel> messages, int? nextCursor, bool hasNext
});




}
/// @nodoc
class _$CommunityChatHistoryResponseModelCopyWithImpl<$Res>
    implements $CommunityChatHistoryResponseModelCopyWith<$Res> {
  _$CommunityChatHistoryResponseModelCopyWithImpl(this._self, this._then);

  final CommunityChatHistoryResponseModel _self;
  final $Res Function(CommunityChatHistoryResponseModel) _then;

/// Create a copy of CommunityChatHistoryResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? messages = null,Object? nextCursor = freezed,Object? hasNext = null,}) {
  return _then(CommunityChatHistoryResponseModel(
messages: null == messages ? _self.messages : messages // ignore: cast_nullable_to_non_nullable
as List<CommunityChatMessageResponseModel>,nextCursor: freezed == nextCursor ? _self.nextCursor : nextCursor // ignore: cast_nullable_to_non_nullable
as int?,hasNext: null == hasNext ? _self.hasNext : hasNext // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [CommunityChatHistoryResponseModel].
extension CommunityChatHistoryResponseModelPatterns on CommunityChatHistoryResponseModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CommunityChatHistoryResponseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CommunityChatHistoryResponseModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CommunityChatHistoryResponseModel value)  $default,){
final _that = this;
switch (_that) {
case _CommunityChatHistoryResponseModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CommunityChatHistoryResponseModel value)?  $default,){
final _that = this;
switch (_that) {
case _CommunityChatHistoryResponseModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<CommunityChatMessageResponseModel> messages,  int? nextCursor,  bool hasNext)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CommunityChatHistoryResponseModel() when $default != null:
return $default(_that.messages,_that.nextCursor,_that.hasNext);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<CommunityChatMessageResponseModel> messages,  int? nextCursor,  bool hasNext)  $default,) {final _that = this;
switch (_that) {
case _CommunityChatHistoryResponseModel():
return $default(_that.messages,_that.nextCursor,_that.hasNext);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<CommunityChatMessageResponseModel> messages,  int? nextCursor,  bool hasNext)?  $default,) {final _that = this;
switch (_that) {
case _CommunityChatHistoryResponseModel() when $default != null:
return $default(_that.messages,_that.nextCursor,_that.hasNext);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CommunityChatHistoryResponseModel implements CommunityChatHistoryResponseModel {
  const _CommunityChatHistoryResponseModel({ List<CommunityChatMessageResponseModel> messages = const <CommunityChatMessageResponseModel>[], this.nextCursor, this.hasNext = false}): _messages = messages;
  factory _CommunityChatHistoryResponseModel.fromJson(Map<String, dynamic> json) => _$CommunityChatHistoryResponseModelFromJson(json);

 final  List<CommunityChatMessageResponseModel> _messages;
@override@JsonKey() List<CommunityChatMessageResponseModel> get messages {
  if (_messages is EqualUnmodifiableListView) return _messages;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_messages);
}

@override final  int? nextCursor;
@override@JsonKey() final  bool hasNext;

/// Create a copy of CommunityChatHistoryResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CommunityChatHistoryResponseModelCopyWith<_CommunityChatHistoryResponseModel> get copyWith => __$CommunityChatHistoryResponseModelCopyWithImpl<_CommunityChatHistoryResponseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CommunityChatHistoryResponseModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CommunityChatHistoryResponseModel&&const DeepCollectionEquality().equals(other.messages, _messages)&&(identical(other.nextCursor, nextCursor) || other.nextCursor == nextCursor)&&(identical(other.hasNext, hasNext) || other.hasNext == hasNext));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_messages),nextCursor,hasNext);
}

@override
String toString() {
    return 'CommunityChatHistoryResponseModel(messages: $messages, nextCursor: $nextCursor, hasNext: $hasNext)';
}


}

/// @nodoc
abstract mixin class _$CommunityChatHistoryResponseModelCopyWith<$Res> implements $CommunityChatHistoryResponseModelCopyWith<$Res> {
  factory _$CommunityChatHistoryResponseModelCopyWith(_CommunityChatHistoryResponseModel value, $Res Function(_CommunityChatHistoryResponseModel) _then) = __$CommunityChatHistoryResponseModelCopyWithImpl;
@override @useResult
$Res call({
 List<CommunityChatMessageResponseModel> messages, int? nextCursor, bool hasNext
});




}
/// @nodoc
class __$CommunityChatHistoryResponseModelCopyWithImpl<$Res>
    implements _$CommunityChatHistoryResponseModelCopyWith<$Res> {
  __$CommunityChatHistoryResponseModelCopyWithImpl(this._self, this._then);

  final _CommunityChatHistoryResponseModel _self;
  final $Res Function(_CommunityChatHistoryResponseModel) _then;

/// Create a copy of CommunityChatHistoryResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? messages = null,Object? nextCursor = freezed,Object? hasNext = null,}) {
  return _then(_CommunityChatHistoryResponseModel(
messages: null == messages ? _self._messages : messages // ignore: cast_nullable_to_non_nullable
as List<CommunityChatMessageResponseModel>,nextCursor: freezed == nextCursor ? _self.nextCursor : nextCursor // ignore: cast_nullable_to_non_nullable
as int?,hasNext: null == hasNext ? _self.hasNext : hasNext // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$CommunityChatMemberResponseModel {

 int get userId;/// 탈퇴한 유저면 `"알수없음"`이 채워져 온다 (DEC-0041 — 자리를 비우지 않는다).
 String? get nickname; int? get profileIcon; bool get isAuthor;
/// Create a copy of CommunityChatMemberResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommunityChatMemberResponseModelCopyWith<CommunityChatMemberResponseModel> get copyWith => _$CommunityChatMemberResponseModelCopyWithImpl<CommunityChatMemberResponseModel>(this as CommunityChatMemberResponseModel, _$identity);

  /// Serializes this CommunityChatMemberResponseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CommunityChatMemberResponseModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CommunityChatMemberResponseModel&&(identical(other.userId, _this.userId) || other.userId == _this.userId)&&(identical(other.nickname, _this.nickname) || other.nickname == _this.nickname)&&(identical(other.profileIcon, _this.profileIcon) || other.profileIcon == _this.profileIcon)&&(identical(other.isAuthor, _this.isAuthor) || other.isAuthor == _this.isAuthor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CommunityChatMemberResponseModel;
  return Object.hash(runtimeType,_this.userId,_this.nickname,_this.profileIcon,_this.isAuthor);
}

@override
String toString() {
  final _this = this as CommunityChatMemberResponseModel;
  return 'CommunityChatMemberResponseModel(userId: ${_this.userId}, nickname: ${_this.nickname}, profileIcon: ${_this.profileIcon}, isAuthor: ${_this.isAuthor})';
}


}

/// @nodoc
abstract mixin class $CommunityChatMemberResponseModelCopyWith<$Res>  {
  factory $CommunityChatMemberResponseModelCopyWith(CommunityChatMemberResponseModel value, $Res Function(CommunityChatMemberResponseModel) _then) = _$CommunityChatMemberResponseModelCopyWithImpl;
@useResult
$Res call({
 int userId, String? nickname, int? profileIcon, bool isAuthor
});




}
/// @nodoc
class _$CommunityChatMemberResponseModelCopyWithImpl<$Res>
    implements $CommunityChatMemberResponseModelCopyWith<$Res> {
  _$CommunityChatMemberResponseModelCopyWithImpl(this._self, this._then);

  final CommunityChatMemberResponseModel _self;
  final $Res Function(CommunityChatMemberResponseModel) _then;

/// Create a copy of CommunityChatMemberResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? userId = null,Object? nickname = freezed,Object? profileIcon = freezed,Object? isAuthor = null,}) {
  return _then(CommunityChatMemberResponseModel(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,nickname: freezed == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String?,profileIcon: freezed == profileIcon ? _self.profileIcon : profileIcon // ignore: cast_nullable_to_non_nullable
as int?,isAuthor: null == isAuthor ? _self.isAuthor : isAuthor // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [CommunityChatMemberResponseModel].
extension CommunityChatMemberResponseModelPatterns on CommunityChatMemberResponseModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CommunityChatMemberResponseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CommunityChatMemberResponseModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CommunityChatMemberResponseModel value)  $default,){
final _that = this;
switch (_that) {
case _CommunityChatMemberResponseModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CommunityChatMemberResponseModel value)?  $default,){
final _that = this;
switch (_that) {
case _CommunityChatMemberResponseModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int userId,  String? nickname,  int? profileIcon,  bool isAuthor)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CommunityChatMemberResponseModel() when $default != null:
return $default(_that.userId,_that.nickname,_that.profileIcon,_that.isAuthor);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int userId,  String? nickname,  int? profileIcon,  bool isAuthor)  $default,) {final _that = this;
switch (_that) {
case _CommunityChatMemberResponseModel():
return $default(_that.userId,_that.nickname,_that.profileIcon,_that.isAuthor);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int userId,  String? nickname,  int? profileIcon,  bool isAuthor)?  $default,) {final _that = this;
switch (_that) {
case _CommunityChatMemberResponseModel() when $default != null:
return $default(_that.userId,_that.nickname,_that.profileIcon,_that.isAuthor);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CommunityChatMemberResponseModel implements CommunityChatMemberResponseModel {
  const _CommunityChatMemberResponseModel({required this.userId, this.nickname, this.profileIcon, this.isAuthor = false});
  factory _CommunityChatMemberResponseModel.fromJson(Map<String, dynamic> json) => _$CommunityChatMemberResponseModelFromJson(json);

@override final  int userId;
/// 탈퇴한 유저면 `"알수없음"`이 채워져 온다 (DEC-0041 — 자리를 비우지 않는다).
@override final  String? nickname;
@override final  int? profileIcon;
@override@JsonKey() final  bool isAuthor;

/// Create a copy of CommunityChatMemberResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CommunityChatMemberResponseModelCopyWith<_CommunityChatMemberResponseModel> get copyWith => __$CommunityChatMemberResponseModelCopyWithImpl<_CommunityChatMemberResponseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CommunityChatMemberResponseModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CommunityChatMemberResponseModel&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.nickname, nickname) || other.nickname == nickname)&&(identical(other.profileIcon, profileIcon) || other.profileIcon == profileIcon)&&(identical(other.isAuthor, isAuthor) || other.isAuthor == isAuthor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,userId,nickname,profileIcon,isAuthor);
}

@override
String toString() {
    return 'CommunityChatMemberResponseModel(userId: $userId, nickname: $nickname, profileIcon: $profileIcon, isAuthor: $isAuthor)';
}


}

/// @nodoc
abstract mixin class _$CommunityChatMemberResponseModelCopyWith<$Res> implements $CommunityChatMemberResponseModelCopyWith<$Res> {
  factory _$CommunityChatMemberResponseModelCopyWith(_CommunityChatMemberResponseModel value, $Res Function(_CommunityChatMemberResponseModel) _then) = __$CommunityChatMemberResponseModelCopyWithImpl;
@override @useResult
$Res call({
 int userId, String? nickname, int? profileIcon, bool isAuthor
});




}
/// @nodoc
class __$CommunityChatMemberResponseModelCopyWithImpl<$Res>
    implements _$CommunityChatMemberResponseModelCopyWith<$Res> {
  __$CommunityChatMemberResponseModelCopyWithImpl(this._self, this._then);

  final _CommunityChatMemberResponseModel _self;
  final $Res Function(_CommunityChatMemberResponseModel) _then;

/// Create a copy of CommunityChatMemberResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? userId = null,Object? nickname = freezed,Object? profileIcon = freezed,Object? isAuthor = null,}) {
  return _then(_CommunityChatMemberResponseModel(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,nickname: freezed == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String?,profileIcon: freezed == profileIcon ? _self.profileIcon : profileIcon // ignore: cast_nullable_to_non_nullable
as int?,isAuthor: null == isAuthor ? _self.isAuthor : isAuthor // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$CommunityChatMemberListResponseModel {

/// 요청한 사용자 본인의 이 방 푸시 수신 여부 (v2.26.0). 멤버별 값이 아니라
/// 응답 최상위에 하나다 — 사이드바 종 아이콘의 초기 상태.
 bool get notificationEnabled; List<CommunityChatMemberResponseModel> get members;
/// Create a copy of CommunityChatMemberListResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommunityChatMemberListResponseModelCopyWith<CommunityChatMemberListResponseModel> get copyWith => _$CommunityChatMemberListResponseModelCopyWithImpl<CommunityChatMemberListResponseModel>(this as CommunityChatMemberListResponseModel, _$identity);

  /// Serializes this CommunityChatMemberListResponseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CommunityChatMemberListResponseModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CommunityChatMemberListResponseModel&&(identical(other.notificationEnabled, _this.notificationEnabled) || other.notificationEnabled == _this.notificationEnabled)&&const DeepCollectionEquality().equals(other.members, _this.members));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CommunityChatMemberListResponseModel;
  return Object.hash(runtimeType,_this.notificationEnabled,const DeepCollectionEquality().hash(_this.members));
}

@override
String toString() {
  final _this = this as CommunityChatMemberListResponseModel;
  return 'CommunityChatMemberListResponseModel(notificationEnabled: ${_this.notificationEnabled}, members: ${_this.members})';
}


}

/// @nodoc
abstract mixin class $CommunityChatMemberListResponseModelCopyWith<$Res>  {
  factory $CommunityChatMemberListResponseModelCopyWith(CommunityChatMemberListResponseModel value, $Res Function(CommunityChatMemberListResponseModel) _then) = _$CommunityChatMemberListResponseModelCopyWithImpl;
@useResult
$Res call({
 bool notificationEnabled, List<CommunityChatMemberResponseModel> members
});




}
/// @nodoc
class _$CommunityChatMemberListResponseModelCopyWithImpl<$Res>
    implements $CommunityChatMemberListResponseModelCopyWith<$Res> {
  _$CommunityChatMemberListResponseModelCopyWithImpl(this._self, this._then);

  final CommunityChatMemberListResponseModel _self;
  final $Res Function(CommunityChatMemberListResponseModel) _then;

/// Create a copy of CommunityChatMemberListResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? notificationEnabled = null,Object? members = null,}) {
  return _then(CommunityChatMemberListResponseModel(
notificationEnabled: null == notificationEnabled ? _self.notificationEnabled : notificationEnabled // ignore: cast_nullable_to_non_nullable
as bool,members: null == members ? _self.members : members // ignore: cast_nullable_to_non_nullable
as List<CommunityChatMemberResponseModel>,
  ));
}

}


/// Adds pattern-matching-related methods to [CommunityChatMemberListResponseModel].
extension CommunityChatMemberListResponseModelPatterns on CommunityChatMemberListResponseModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CommunityChatMemberListResponseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CommunityChatMemberListResponseModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CommunityChatMemberListResponseModel value)  $default,){
final _that = this;
switch (_that) {
case _CommunityChatMemberListResponseModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CommunityChatMemberListResponseModel value)?  $default,){
final _that = this;
switch (_that) {
case _CommunityChatMemberListResponseModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool notificationEnabled,  List<CommunityChatMemberResponseModel> members)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CommunityChatMemberListResponseModel() when $default != null:
return $default(_that.notificationEnabled,_that.members);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool notificationEnabled,  List<CommunityChatMemberResponseModel> members)  $default,) {final _that = this;
switch (_that) {
case _CommunityChatMemberListResponseModel():
return $default(_that.notificationEnabled,_that.members);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool notificationEnabled,  List<CommunityChatMemberResponseModel> members)?  $default,) {final _that = this;
switch (_that) {
case _CommunityChatMemberListResponseModel() when $default != null:
return $default(_that.notificationEnabled,_that.members);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CommunityChatMemberListResponseModel implements CommunityChatMemberListResponseModel {
  const _CommunityChatMemberListResponseModel({this.notificationEnabled = true,  List<CommunityChatMemberResponseModel> members = const <CommunityChatMemberResponseModel>[]}): _members = members;
  factory _CommunityChatMemberListResponseModel.fromJson(Map<String, dynamic> json) => _$CommunityChatMemberListResponseModelFromJson(json);

/// 요청한 사용자 본인의 이 방 푸시 수신 여부 (v2.26.0). 멤버별 값이 아니라
/// 응답 최상위에 하나다 — 사이드바 종 아이콘의 초기 상태.
@override@JsonKey() final  bool notificationEnabled;
 final  List<CommunityChatMemberResponseModel> _members;
@override@JsonKey() List<CommunityChatMemberResponseModel> get members {
  if (_members is EqualUnmodifiableListView) return _members;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_members);
}


/// Create a copy of CommunityChatMemberListResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CommunityChatMemberListResponseModelCopyWith<_CommunityChatMemberListResponseModel> get copyWith => __$CommunityChatMemberListResponseModelCopyWithImpl<_CommunityChatMemberListResponseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CommunityChatMemberListResponseModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CommunityChatMemberListResponseModel&&(identical(other.notificationEnabled, notificationEnabled) || other.notificationEnabled == notificationEnabled)&&const DeepCollectionEquality().equals(other.members, _members));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,notificationEnabled,const DeepCollectionEquality().hash(_members));
}

@override
String toString() {
    return 'CommunityChatMemberListResponseModel(notificationEnabled: $notificationEnabled, members: $members)';
}


}

/// @nodoc
abstract mixin class _$CommunityChatMemberListResponseModelCopyWith<$Res> implements $CommunityChatMemberListResponseModelCopyWith<$Res> {
  factory _$CommunityChatMemberListResponseModelCopyWith(_CommunityChatMemberListResponseModel value, $Res Function(_CommunityChatMemberListResponseModel) _then) = __$CommunityChatMemberListResponseModelCopyWithImpl;
@override @useResult
$Res call({
 bool notificationEnabled, List<CommunityChatMemberResponseModel> members
});




}
/// @nodoc
class __$CommunityChatMemberListResponseModelCopyWithImpl<$Res>
    implements _$CommunityChatMemberListResponseModelCopyWith<$Res> {
  __$CommunityChatMemberListResponseModelCopyWithImpl(this._self, this._then);

  final _CommunityChatMemberListResponseModel _self;
  final $Res Function(_CommunityChatMemberListResponseModel) _then;

/// Create a copy of CommunityChatMemberListResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? notificationEnabled = null,Object? members = null,}) {
  return _then(_CommunityChatMemberListResponseModel(
notificationEnabled: null == notificationEnabled ? _self.notificationEnabled : notificationEnabled // ignore: cast_nullable_to_non_nullable
as bool,members: null == members ? _self._members : members // ignore: cast_nullable_to_non_nullable
as List<CommunityChatMemberResponseModel>,
  ));
}


}


/// @nodoc
mixin _$CommunityChatReadRequestModel {

 int get lastReadMessageId;
/// Create a copy of CommunityChatReadRequestModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommunityChatReadRequestModelCopyWith<CommunityChatReadRequestModel> get copyWith => _$CommunityChatReadRequestModelCopyWithImpl<CommunityChatReadRequestModel>(this as CommunityChatReadRequestModel, _$identity);

  /// Serializes this CommunityChatReadRequestModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CommunityChatReadRequestModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CommunityChatReadRequestModel&&(identical(other.lastReadMessageId, _this.lastReadMessageId) || other.lastReadMessageId == _this.lastReadMessageId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CommunityChatReadRequestModel;
  return Object.hash(runtimeType,_this.lastReadMessageId);
}

@override
String toString() {
  final _this = this as CommunityChatReadRequestModel;
  return 'CommunityChatReadRequestModel(lastReadMessageId: ${_this.lastReadMessageId})';
}


}

/// @nodoc
abstract mixin class $CommunityChatReadRequestModelCopyWith<$Res>  {
  factory $CommunityChatReadRequestModelCopyWith(CommunityChatReadRequestModel value, $Res Function(CommunityChatReadRequestModel) _then) = _$CommunityChatReadRequestModelCopyWithImpl;
@useResult
$Res call({
 int lastReadMessageId
});




}
/// @nodoc
class _$CommunityChatReadRequestModelCopyWithImpl<$Res>
    implements $CommunityChatReadRequestModelCopyWith<$Res> {
  _$CommunityChatReadRequestModelCopyWithImpl(this._self, this._then);

  final CommunityChatReadRequestModel _self;
  final $Res Function(CommunityChatReadRequestModel) _then;

/// Create a copy of CommunityChatReadRequestModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? lastReadMessageId = null,}) {
  return _then(CommunityChatReadRequestModel(
lastReadMessageId: null == lastReadMessageId ? _self.lastReadMessageId : lastReadMessageId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [CommunityChatReadRequestModel].
extension CommunityChatReadRequestModelPatterns on CommunityChatReadRequestModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CommunityChatReadRequestModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CommunityChatReadRequestModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CommunityChatReadRequestModel value)  $default,){
final _that = this;
switch (_that) {
case _CommunityChatReadRequestModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CommunityChatReadRequestModel value)?  $default,){
final _that = this;
switch (_that) {
case _CommunityChatReadRequestModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int lastReadMessageId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CommunityChatReadRequestModel() when $default != null:
return $default(_that.lastReadMessageId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int lastReadMessageId)  $default,) {final _that = this;
switch (_that) {
case _CommunityChatReadRequestModel():
return $default(_that.lastReadMessageId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int lastReadMessageId)?  $default,) {final _that = this;
switch (_that) {
case _CommunityChatReadRequestModel() when $default != null:
return $default(_that.lastReadMessageId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CommunityChatReadRequestModel implements CommunityChatReadRequestModel {
  const _CommunityChatReadRequestModel({required this.lastReadMessageId});
  factory _CommunityChatReadRequestModel.fromJson(Map<String, dynamic> json) => _$CommunityChatReadRequestModelFromJson(json);

@override final  int lastReadMessageId;

/// Create a copy of CommunityChatReadRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CommunityChatReadRequestModelCopyWith<_CommunityChatReadRequestModel> get copyWith => __$CommunityChatReadRequestModelCopyWithImpl<_CommunityChatReadRequestModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CommunityChatReadRequestModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CommunityChatReadRequestModel&&(identical(other.lastReadMessageId, lastReadMessageId) || other.lastReadMessageId == lastReadMessageId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,lastReadMessageId);
}

@override
String toString() {
    return 'CommunityChatReadRequestModel(lastReadMessageId: $lastReadMessageId)';
}


}

/// @nodoc
abstract mixin class _$CommunityChatReadRequestModelCopyWith<$Res> implements $CommunityChatReadRequestModelCopyWith<$Res> {
  factory _$CommunityChatReadRequestModelCopyWith(_CommunityChatReadRequestModel value, $Res Function(_CommunityChatReadRequestModel) _then) = __$CommunityChatReadRequestModelCopyWithImpl;
@override @useResult
$Res call({
 int lastReadMessageId
});




}
/// @nodoc
class __$CommunityChatReadRequestModelCopyWithImpl<$Res>
    implements _$CommunityChatReadRequestModelCopyWith<$Res> {
  __$CommunityChatReadRequestModelCopyWithImpl(this._self, this._then);

  final _CommunityChatReadRequestModel _self;
  final $Res Function(_CommunityChatReadRequestModel) _then;

/// Create a copy of CommunityChatReadRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? lastReadMessageId = null,}) {
  return _then(_CommunityChatReadRequestModel(
lastReadMessageId: null == lastReadMessageId ? _self.lastReadMessageId : lastReadMessageId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$CommunityChatNotificationRequestModel {

 bool get allowNotification;
/// Create a copy of CommunityChatNotificationRequestModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommunityChatNotificationRequestModelCopyWith<CommunityChatNotificationRequestModel> get copyWith => _$CommunityChatNotificationRequestModelCopyWithImpl<CommunityChatNotificationRequestModel>(this as CommunityChatNotificationRequestModel, _$identity);

  /// Serializes this CommunityChatNotificationRequestModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CommunityChatNotificationRequestModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CommunityChatNotificationRequestModel&&(identical(other.allowNotification, _this.allowNotification) || other.allowNotification == _this.allowNotification));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CommunityChatNotificationRequestModel;
  return Object.hash(runtimeType,_this.allowNotification);
}

@override
String toString() {
  final _this = this as CommunityChatNotificationRequestModel;
  return 'CommunityChatNotificationRequestModel(allowNotification: ${_this.allowNotification})';
}


}

/// @nodoc
abstract mixin class $CommunityChatNotificationRequestModelCopyWith<$Res>  {
  factory $CommunityChatNotificationRequestModelCopyWith(CommunityChatNotificationRequestModel value, $Res Function(CommunityChatNotificationRequestModel) _then) = _$CommunityChatNotificationRequestModelCopyWithImpl;
@useResult
$Res call({
 bool allowNotification
});




}
/// @nodoc
class _$CommunityChatNotificationRequestModelCopyWithImpl<$Res>
    implements $CommunityChatNotificationRequestModelCopyWith<$Res> {
  _$CommunityChatNotificationRequestModelCopyWithImpl(this._self, this._then);

  final CommunityChatNotificationRequestModel _self;
  final $Res Function(CommunityChatNotificationRequestModel) _then;

/// Create a copy of CommunityChatNotificationRequestModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? allowNotification = null,}) {
  return _then(CommunityChatNotificationRequestModel(
allowNotification: null == allowNotification ? _self.allowNotification : allowNotification // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [CommunityChatNotificationRequestModel].
extension CommunityChatNotificationRequestModelPatterns on CommunityChatNotificationRequestModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CommunityChatNotificationRequestModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CommunityChatNotificationRequestModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CommunityChatNotificationRequestModel value)  $default,){
final _that = this;
switch (_that) {
case _CommunityChatNotificationRequestModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CommunityChatNotificationRequestModel value)?  $default,){
final _that = this;
switch (_that) {
case _CommunityChatNotificationRequestModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool allowNotification)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CommunityChatNotificationRequestModel() when $default != null:
return $default(_that.allowNotification);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool allowNotification)  $default,) {final _that = this;
switch (_that) {
case _CommunityChatNotificationRequestModel():
return $default(_that.allowNotification);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool allowNotification)?  $default,) {final _that = this;
switch (_that) {
case _CommunityChatNotificationRequestModel() when $default != null:
return $default(_that.allowNotification);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CommunityChatNotificationRequestModel implements CommunityChatNotificationRequestModel {
  const _CommunityChatNotificationRequestModel({required this.allowNotification});
  factory _CommunityChatNotificationRequestModel.fromJson(Map<String, dynamic> json) => _$CommunityChatNotificationRequestModelFromJson(json);

@override final  bool allowNotification;

/// Create a copy of CommunityChatNotificationRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CommunityChatNotificationRequestModelCopyWith<_CommunityChatNotificationRequestModel> get copyWith => __$CommunityChatNotificationRequestModelCopyWithImpl<_CommunityChatNotificationRequestModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CommunityChatNotificationRequestModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CommunityChatNotificationRequestModel&&(identical(other.allowNotification, allowNotification) || other.allowNotification == allowNotification));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,allowNotification);
}

@override
String toString() {
    return 'CommunityChatNotificationRequestModel(allowNotification: $allowNotification)';
}


}

/// @nodoc
abstract mixin class _$CommunityChatNotificationRequestModelCopyWith<$Res> implements $CommunityChatNotificationRequestModelCopyWith<$Res> {
  factory _$CommunityChatNotificationRequestModelCopyWith(_CommunityChatNotificationRequestModel value, $Res Function(_CommunityChatNotificationRequestModel) _then) = __$CommunityChatNotificationRequestModelCopyWithImpl;
@override @useResult
$Res call({
 bool allowNotification
});




}
/// @nodoc
class __$CommunityChatNotificationRequestModelCopyWithImpl<$Res>
    implements _$CommunityChatNotificationRequestModelCopyWith<$Res> {
  __$CommunityChatNotificationRequestModelCopyWithImpl(this._self, this._then);

  final _CommunityChatNotificationRequestModel _self;
  final $Res Function(_CommunityChatNotificationRequestModel) _then;

/// Create a copy of CommunityChatNotificationRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? allowNotification = null,}) {
  return _then(_CommunityChatNotificationRequestModel(
allowNotification: null == allowNotification ? _self.allowNotification : allowNotification // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$CommunityChatPinResponseModel {

 int? get postId; int? get id; int? get writerId; String? get writerNickname; int? get writerProfileIcon; String? get content; DateTime? get createdAt; DateTime? get updatedAt;
/// Create a copy of CommunityChatPinResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommunityChatPinResponseModelCopyWith<CommunityChatPinResponseModel> get copyWith => _$CommunityChatPinResponseModelCopyWithImpl<CommunityChatPinResponseModel>(this as CommunityChatPinResponseModel, _$identity);

  /// Serializes this CommunityChatPinResponseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CommunityChatPinResponseModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CommunityChatPinResponseModel&&(identical(other.postId, _this.postId) || other.postId == _this.postId)&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.writerId, _this.writerId) || other.writerId == _this.writerId)&&(identical(other.writerNickname, _this.writerNickname) || other.writerNickname == _this.writerNickname)&&(identical(other.writerProfileIcon, _this.writerProfileIcon) || other.writerProfileIcon == _this.writerProfileIcon)&&(identical(other.content, _this.content) || other.content == _this.content)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CommunityChatPinResponseModel;
  return Object.hash(runtimeType,_this.postId,_this.id,_this.writerId,_this.writerNickname,_this.writerProfileIcon,_this.content,_this.createdAt,_this.updatedAt);
}

@override
String toString() {
  final _this = this as CommunityChatPinResponseModel;
  return 'CommunityChatPinResponseModel(postId: ${_this.postId}, id: ${_this.id}, writerId: ${_this.writerId}, writerNickname: ${_this.writerNickname}, writerProfileIcon: ${_this.writerProfileIcon}, content: ${_this.content}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $CommunityChatPinResponseModelCopyWith<$Res>  {
  factory $CommunityChatPinResponseModelCopyWith(CommunityChatPinResponseModel value, $Res Function(CommunityChatPinResponseModel) _then) = _$CommunityChatPinResponseModelCopyWithImpl;
@useResult
$Res call({
 int? postId, int? id, int? writerId, String? writerNickname, int? writerProfileIcon, String? content, DateTime? createdAt, DateTime? updatedAt
});




}
/// @nodoc
class _$CommunityChatPinResponseModelCopyWithImpl<$Res>
    implements $CommunityChatPinResponseModelCopyWith<$Res> {
  _$CommunityChatPinResponseModelCopyWithImpl(this._self, this._then);

  final CommunityChatPinResponseModel _self;
  final $Res Function(CommunityChatPinResponseModel) _then;

/// Create a copy of CommunityChatPinResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? postId = freezed,Object? id = freezed,Object? writerId = freezed,Object? writerNickname = freezed,Object? writerProfileIcon = freezed,Object? content = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(CommunityChatPinResponseModel(
postId: freezed == postId ? _self.postId : postId // ignore: cast_nullable_to_non_nullable
as int?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,writerId: freezed == writerId ? _self.writerId : writerId // ignore: cast_nullable_to_non_nullable
as int?,writerNickname: freezed == writerNickname ? _self.writerNickname : writerNickname // ignore: cast_nullable_to_non_nullable
as String?,writerProfileIcon: freezed == writerProfileIcon ? _self.writerProfileIcon : writerProfileIcon // ignore: cast_nullable_to_non_nullable
as int?,content: freezed == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [CommunityChatPinResponseModel].
extension CommunityChatPinResponseModelPatterns on CommunityChatPinResponseModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CommunityChatPinResponseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CommunityChatPinResponseModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CommunityChatPinResponseModel value)  $default,){
final _that = this;
switch (_that) {
case _CommunityChatPinResponseModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CommunityChatPinResponseModel value)?  $default,){
final _that = this;
switch (_that) {
case _CommunityChatPinResponseModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? postId,  int? id,  int? writerId,  String? writerNickname,  int? writerProfileIcon,  String? content,  DateTime? createdAt,  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CommunityChatPinResponseModel() when $default != null:
return $default(_that.postId,_that.id,_that.writerId,_that.writerNickname,_that.writerProfileIcon,_that.content,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? postId,  int? id,  int? writerId,  String? writerNickname,  int? writerProfileIcon,  String? content,  DateTime? createdAt,  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _CommunityChatPinResponseModel():
return $default(_that.postId,_that.id,_that.writerId,_that.writerNickname,_that.writerProfileIcon,_that.content,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? postId,  int? id,  int? writerId,  String? writerNickname,  int? writerProfileIcon,  String? content,  DateTime? createdAt,  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _CommunityChatPinResponseModel() when $default != null:
return $default(_that.postId,_that.id,_that.writerId,_that.writerNickname,_that.writerProfileIcon,_that.content,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CommunityChatPinResponseModel implements CommunityChatPinResponseModel {
  const _CommunityChatPinResponseModel({this.postId, this.id, this.writerId, this.writerNickname, this.writerProfileIcon, this.content, this.createdAt, this.updatedAt});
  factory _CommunityChatPinResponseModel.fromJson(Map<String, dynamic> json) => _$CommunityChatPinResponseModelFromJson(json);

@override final  int? postId;
@override final  int? id;
@override final  int? writerId;
@override final  String? writerNickname;
@override final  int? writerProfileIcon;
@override final  String? content;
@override final  DateTime? createdAt;
@override final  DateTime? updatedAt;

/// Create a copy of CommunityChatPinResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CommunityChatPinResponseModelCopyWith<_CommunityChatPinResponseModel> get copyWith => __$CommunityChatPinResponseModelCopyWithImpl<_CommunityChatPinResponseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CommunityChatPinResponseModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CommunityChatPinResponseModel&&(identical(other.postId, postId) || other.postId == postId)&&(identical(other.id, id) || other.id == id)&&(identical(other.writerId, writerId) || other.writerId == writerId)&&(identical(other.writerNickname, writerNickname) || other.writerNickname == writerNickname)&&(identical(other.writerProfileIcon, writerProfileIcon) || other.writerProfileIcon == writerProfileIcon)&&(identical(other.content, content) || other.content == content)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,postId,id,writerId,writerNickname,writerProfileIcon,content,createdAt,updatedAt);
}

@override
String toString() {
    return 'CommunityChatPinResponseModel(postId: $postId, id: $id, writerId: $writerId, writerNickname: $writerNickname, writerProfileIcon: $writerProfileIcon, content: $content, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$CommunityChatPinResponseModelCopyWith<$Res> implements $CommunityChatPinResponseModelCopyWith<$Res> {
  factory _$CommunityChatPinResponseModelCopyWith(_CommunityChatPinResponseModel value, $Res Function(_CommunityChatPinResponseModel) _then) = __$CommunityChatPinResponseModelCopyWithImpl;
@override @useResult
$Res call({
 int? postId, int? id, int? writerId, String? writerNickname, int? writerProfileIcon, String? content, DateTime? createdAt, DateTime? updatedAt
});




}
/// @nodoc
class __$CommunityChatPinResponseModelCopyWithImpl<$Res>
    implements _$CommunityChatPinResponseModelCopyWith<$Res> {
  __$CommunityChatPinResponseModelCopyWithImpl(this._self, this._then);

  final _CommunityChatPinResponseModel _self;
  final $Res Function(_CommunityChatPinResponseModel) _then;

/// Create a copy of CommunityChatPinResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? postId = freezed,Object? id = freezed,Object? writerId = freezed,Object? writerNickname = freezed,Object? writerProfileIcon = freezed,Object? content = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_CommunityChatPinResponseModel(
postId: freezed == postId ? _self.postId : postId // ignore: cast_nullable_to_non_nullable
as int?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,writerId: freezed == writerId ? _self.writerId : writerId // ignore: cast_nullable_to_non_nullable
as int?,writerNickname: freezed == writerNickname ? _self.writerNickname : writerNickname // ignore: cast_nullable_to_non_nullable
as String?,writerProfileIcon: freezed == writerProfileIcon ? _self.writerProfileIcon : writerProfileIcon // ignore: cast_nullable_to_non_nullable
as int?,content: freezed == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$CommunityChatPinRequestModel {

 String get content;
/// Create a copy of CommunityChatPinRequestModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommunityChatPinRequestModelCopyWith<CommunityChatPinRequestModel> get copyWith => _$CommunityChatPinRequestModelCopyWithImpl<CommunityChatPinRequestModel>(this as CommunityChatPinRequestModel, _$identity);

  /// Serializes this CommunityChatPinRequestModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CommunityChatPinRequestModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CommunityChatPinRequestModel&&(identical(other.content, _this.content) || other.content == _this.content));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CommunityChatPinRequestModel;
  return Object.hash(runtimeType,_this.content);
}

@override
String toString() {
  final _this = this as CommunityChatPinRequestModel;
  return 'CommunityChatPinRequestModel(content: ${_this.content})';
}


}

/// @nodoc
abstract mixin class $CommunityChatPinRequestModelCopyWith<$Res>  {
  factory $CommunityChatPinRequestModelCopyWith(CommunityChatPinRequestModel value, $Res Function(CommunityChatPinRequestModel) _then) = _$CommunityChatPinRequestModelCopyWithImpl;
@useResult
$Res call({
 String content
});




}
/// @nodoc
class _$CommunityChatPinRequestModelCopyWithImpl<$Res>
    implements $CommunityChatPinRequestModelCopyWith<$Res> {
  _$CommunityChatPinRequestModelCopyWithImpl(this._self, this._then);

  final CommunityChatPinRequestModel _self;
  final $Res Function(CommunityChatPinRequestModel) _then;

/// Create a copy of CommunityChatPinRequestModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? content = null,}) {
  return _then(CommunityChatPinRequestModel(
content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [CommunityChatPinRequestModel].
extension CommunityChatPinRequestModelPatterns on CommunityChatPinRequestModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CommunityChatPinRequestModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CommunityChatPinRequestModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CommunityChatPinRequestModel value)  $default,){
final _that = this;
switch (_that) {
case _CommunityChatPinRequestModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CommunityChatPinRequestModel value)?  $default,){
final _that = this;
switch (_that) {
case _CommunityChatPinRequestModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String content)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CommunityChatPinRequestModel() when $default != null:
return $default(_that.content);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String content)  $default,) {final _that = this;
switch (_that) {
case _CommunityChatPinRequestModel():
return $default(_that.content);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String content)?  $default,) {final _that = this;
switch (_that) {
case _CommunityChatPinRequestModel() when $default != null:
return $default(_that.content);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CommunityChatPinRequestModel implements CommunityChatPinRequestModel {
  const _CommunityChatPinRequestModel({required this.content});
  factory _CommunityChatPinRequestModel.fromJson(Map<String, dynamic> json) => _$CommunityChatPinRequestModelFromJson(json);

@override final  String content;

/// Create a copy of CommunityChatPinRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CommunityChatPinRequestModelCopyWith<_CommunityChatPinRequestModel> get copyWith => __$CommunityChatPinRequestModelCopyWithImpl<_CommunityChatPinRequestModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CommunityChatPinRequestModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CommunityChatPinRequestModel&&(identical(other.content, content) || other.content == content));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,content);
}

@override
String toString() {
    return 'CommunityChatPinRequestModel(content: $content)';
}


}

/// @nodoc
abstract mixin class _$CommunityChatPinRequestModelCopyWith<$Res> implements $CommunityChatPinRequestModelCopyWith<$Res> {
  factory _$CommunityChatPinRequestModelCopyWith(_CommunityChatPinRequestModel value, $Res Function(_CommunityChatPinRequestModel) _then) = __$CommunityChatPinRequestModelCopyWithImpl;
@override @useResult
$Res call({
 String content
});




}
/// @nodoc
class __$CommunityChatPinRequestModelCopyWithImpl<$Res>
    implements _$CommunityChatPinRequestModelCopyWith<$Res> {
  __$CommunityChatPinRequestModelCopyWithImpl(this._self, this._then);

  final _CommunityChatPinRequestModel _self;
  final $Res Function(_CommunityChatPinRequestModel) _then;

/// Create a copy of CommunityChatPinRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? content = null,}) {
  return _then(_CommunityChatPinRequestModel(
content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
