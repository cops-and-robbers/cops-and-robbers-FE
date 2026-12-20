// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'community_post_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CommunityPostNotificationSetting {

 bool get commentNotificationsEnabled; bool get replyNotificationsEnabled;
/// Create a copy of CommunityPostNotificationSetting
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommunityPostNotificationSettingCopyWith<CommunityPostNotificationSetting> get copyWith => _$CommunityPostNotificationSettingCopyWithImpl<CommunityPostNotificationSetting>(this as CommunityPostNotificationSetting, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CommunityPostNotificationSetting;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CommunityPostNotificationSetting&&(identical(other.commentNotificationsEnabled, _this.commentNotificationsEnabled) || other.commentNotificationsEnabled == _this.commentNotificationsEnabled)&&(identical(other.replyNotificationsEnabled, _this.replyNotificationsEnabled) || other.replyNotificationsEnabled == _this.replyNotificationsEnabled));
}


@override
int get hashCode {
  final _this = this as CommunityPostNotificationSetting;
  return Object.hash(runtimeType,_this.commentNotificationsEnabled,_this.replyNotificationsEnabled);
}

@override
String toString() {
  final _this = this as CommunityPostNotificationSetting;
  return 'CommunityPostNotificationSetting(commentNotificationsEnabled: ${_this.commentNotificationsEnabled}, replyNotificationsEnabled: ${_this.replyNotificationsEnabled})';
}


}

/// @nodoc
abstract mixin class $CommunityPostNotificationSettingCopyWith<$Res>  {
  factory $CommunityPostNotificationSettingCopyWith(CommunityPostNotificationSetting value, $Res Function(CommunityPostNotificationSetting) _then) = _$CommunityPostNotificationSettingCopyWithImpl;
@useResult
$Res call({
 bool commentNotificationsEnabled, bool replyNotificationsEnabled
});




}
/// @nodoc
class _$CommunityPostNotificationSettingCopyWithImpl<$Res>
    implements $CommunityPostNotificationSettingCopyWith<$Res> {
  _$CommunityPostNotificationSettingCopyWithImpl(this._self, this._then);

  final CommunityPostNotificationSetting _self;
  final $Res Function(CommunityPostNotificationSetting) _then;

/// Create a copy of CommunityPostNotificationSetting
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? commentNotificationsEnabled = null,Object? replyNotificationsEnabled = null,}) {
  return _then(CommunityPostNotificationSetting(
commentNotificationsEnabled: null == commentNotificationsEnabled ? _self.commentNotificationsEnabled : commentNotificationsEnabled // ignore: cast_nullable_to_non_nullable
as bool,replyNotificationsEnabled: null == replyNotificationsEnabled ? _self.replyNotificationsEnabled : replyNotificationsEnabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [CommunityPostNotificationSetting].
extension CommunityPostNotificationSettingPatterns on CommunityPostNotificationSetting {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CommunityPostNotificationSetting value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CommunityPostNotificationSetting() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CommunityPostNotificationSetting value)  $default,){
final _that = this;
switch (_that) {
case _CommunityPostNotificationSetting():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CommunityPostNotificationSetting value)?  $default,){
final _that = this;
switch (_that) {
case _CommunityPostNotificationSetting() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool commentNotificationsEnabled,  bool replyNotificationsEnabled)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CommunityPostNotificationSetting() when $default != null:
return $default(_that.commentNotificationsEnabled,_that.replyNotificationsEnabled);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool commentNotificationsEnabled,  bool replyNotificationsEnabled)  $default,) {final _that = this;
switch (_that) {
case _CommunityPostNotificationSetting():
return $default(_that.commentNotificationsEnabled,_that.replyNotificationsEnabled);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool commentNotificationsEnabled,  bool replyNotificationsEnabled)?  $default,) {final _that = this;
switch (_that) {
case _CommunityPostNotificationSetting() when $default != null:
return $default(_that.commentNotificationsEnabled,_that.replyNotificationsEnabled);case _:
  return null;

}
}

}

/// @nodoc


class _CommunityPostNotificationSetting extends CommunityPostNotificationSetting {
  const _CommunityPostNotificationSetting({required this.commentNotificationsEnabled, required this.replyNotificationsEnabled}): super._();
  

@override final  bool commentNotificationsEnabled;
@override final  bool replyNotificationsEnabled;

/// Create a copy of CommunityPostNotificationSetting
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CommunityPostNotificationSettingCopyWith<_CommunityPostNotificationSetting> get copyWith => __$CommunityPostNotificationSettingCopyWithImpl<_CommunityPostNotificationSetting>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CommunityPostNotificationSetting&&(identical(other.commentNotificationsEnabled, commentNotificationsEnabled) || other.commentNotificationsEnabled == commentNotificationsEnabled)&&(identical(other.replyNotificationsEnabled, replyNotificationsEnabled) || other.replyNotificationsEnabled == replyNotificationsEnabled));
}


@override
int get hashCode {
    return Object.hash(runtimeType,commentNotificationsEnabled,replyNotificationsEnabled);
}

@override
String toString() {
    return 'CommunityPostNotificationSetting(commentNotificationsEnabled: $commentNotificationsEnabled, replyNotificationsEnabled: $replyNotificationsEnabled)';
}


}

/// @nodoc
abstract mixin class _$CommunityPostNotificationSettingCopyWith<$Res> implements $CommunityPostNotificationSettingCopyWith<$Res> {
  factory _$CommunityPostNotificationSettingCopyWith(_CommunityPostNotificationSetting value, $Res Function(_CommunityPostNotificationSetting) _then) = __$CommunityPostNotificationSettingCopyWithImpl;
@override @useResult
$Res call({
 bool commentNotificationsEnabled, bool replyNotificationsEnabled
});




}
/// @nodoc
class __$CommunityPostNotificationSettingCopyWithImpl<$Res>
    implements _$CommunityPostNotificationSettingCopyWith<$Res> {
  __$CommunityPostNotificationSettingCopyWithImpl(this._self, this._then);

  final _CommunityPostNotificationSetting _self;
  final $Res Function(_CommunityPostNotificationSetting) _then;

/// Create a copy of CommunityPostNotificationSetting
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? commentNotificationsEnabled = null,Object? replyNotificationsEnabled = null,}) {
  return _then(_CommunityPostNotificationSetting(
commentNotificationsEnabled: null == commentNotificationsEnabled ? _self.commentNotificationsEnabled : commentNotificationsEnabled // ignore: cast_nullable_to_non_nullable
as bool,replyNotificationsEnabled: null == replyNotificationsEnabled ? _self.replyNotificationsEnabled : replyNotificationsEnabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$CommunityPostEntity {

 int get id; int get writerId; String get title; String get content; DateTime get meetingAt; double get latitude; double get longitude; int get maxParticipants; CommunityPostStatus get status; DateTime get createdAt;/// 작성자가 입력한 만나는 곳 — `어린이대공원 정문`.
///
/// [region]과 병기한다(DEC-0015): 좌표로는 건물명을 신뢰할 수준으로 얻을 수
/// 없어 장소명은 작성자에게 받고, 서버 주소는 그 옆에 보조로 붙인다.
/// 둘 다 null이면 화면이 장소 행 자체를 그리지 않는다 — 좌표는 사용자에게
/// 무의미하다.
 String? get placeName;/// 서버가 좌표를 역지오코딩한 동 단위 지역 — `서울특별시 광진구 군자동`.
/// 역지오코딩이 실패하면 null이다.
 String? get region;/// 번지까지 붙은 지번 주소 — `서울특별시 광진구 화양동 164-2`.
///
/// 화면에 그리지 않고 복사에만 쓴다([locationLabel] 참고).
/// 역지오코딩이 실패한 글은 null이다.
 String? get address;/// 현재 참여 인원. 백엔드 추가 예정. null이면 정원만 표시한다 —
/// "0/10명"은 아무도 안 모인 것으로 오독된다.
 int? get currentParticipants;/// 좋아요 수와 내가 눌렀는지. 비로그인이면 [isLiked]가 항상 false다.
 int get likeCount; bool get isLiked;/// 스크랩 수와 내가 스크랩했는지.
 int get scrapCount; bool get isScrapped;/// 내가 이 글의 채팅방 멤버인가. BE 이슈로 요청한 필드 — 서버가 아직 안 주면
/// false이고, 그때는 항상 join을 보내 409면 입장한다.
 bool get chatJoined;/// 이 글에서 내가 받을 알림 설정. **단건 조회에서만** 채워진다 — 목록 경유
/// 카드·비로그인 단건은 null이고, 그때 메뉴는 토글 항목을 그리지 않는다.
 CommunityPostNotificationSetting? get notificationSetting;
/// Create a copy of CommunityPostEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommunityPostEntityCopyWith<CommunityPostEntity> get copyWith => _$CommunityPostEntityCopyWithImpl<CommunityPostEntity>(this as CommunityPostEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CommunityPostEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CommunityPostEntity&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.writerId, _this.writerId) || other.writerId == _this.writerId)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.content, _this.content) || other.content == _this.content)&&(identical(other.meetingAt, _this.meetingAt) || other.meetingAt == _this.meetingAt)&&(identical(other.latitude, _this.latitude) || other.latitude == _this.latitude)&&(identical(other.longitude, _this.longitude) || other.longitude == _this.longitude)&&(identical(other.maxParticipants, _this.maxParticipants) || other.maxParticipants == _this.maxParticipants)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.placeName, _this.placeName) || other.placeName == _this.placeName)&&(identical(other.region, _this.region) || other.region == _this.region)&&(identical(other.address, _this.address) || other.address == _this.address)&&(identical(other.currentParticipants, _this.currentParticipants) || other.currentParticipants == _this.currentParticipants)&&(identical(other.likeCount, _this.likeCount) || other.likeCount == _this.likeCount)&&(identical(other.isLiked, _this.isLiked) || other.isLiked == _this.isLiked)&&(identical(other.scrapCount, _this.scrapCount) || other.scrapCount == _this.scrapCount)&&(identical(other.isScrapped, _this.isScrapped) || other.isScrapped == _this.isScrapped)&&(identical(other.chatJoined, _this.chatJoined) || other.chatJoined == _this.chatJoined)&&(identical(other.notificationSetting, _this.notificationSetting) || other.notificationSetting == _this.notificationSetting));
}


@override
int get hashCode {
  final _this = this as CommunityPostEntity;
  return Object.hashAll([runtimeType,_this.id,_this.writerId,_this.title,_this.content,_this.meetingAt,_this.latitude,_this.longitude,_this.maxParticipants,_this.status,_this.createdAt,_this.placeName,_this.region,_this.address,_this.currentParticipants,_this.likeCount,_this.isLiked,_this.scrapCount,_this.isScrapped,_this.chatJoined,_this.notificationSetting]);
}

@override
String toString() {
  final _this = this as CommunityPostEntity;
  return 'CommunityPostEntity(id: ${_this.id}, writerId: ${_this.writerId}, title: ${_this.title}, content: ${_this.content}, meetingAt: ${_this.meetingAt}, latitude: ${_this.latitude}, longitude: ${_this.longitude}, maxParticipants: ${_this.maxParticipants}, status: ${_this.status}, createdAt: ${_this.createdAt}, placeName: ${_this.placeName}, region: ${_this.region}, address: ${_this.address}, currentParticipants: ${_this.currentParticipants}, likeCount: ${_this.likeCount}, isLiked: ${_this.isLiked}, scrapCount: ${_this.scrapCount}, isScrapped: ${_this.isScrapped}, chatJoined: ${_this.chatJoined}, notificationSetting: ${_this.notificationSetting})';
}


}

/// @nodoc
abstract mixin class $CommunityPostEntityCopyWith<$Res>  {
  factory $CommunityPostEntityCopyWith(CommunityPostEntity value, $Res Function(CommunityPostEntity) _then) = _$CommunityPostEntityCopyWithImpl;
@useResult
$Res call({
 int id, int writerId, String title, String content, DateTime meetingAt, double latitude, double longitude, int maxParticipants, CommunityPostStatus status, DateTime createdAt, String? placeName, String? region, String? address, int? currentParticipants, int likeCount, bool isLiked, int scrapCount, bool isScrapped, bool chatJoined, CommunityPostNotificationSetting? notificationSetting
});


$CommunityPostNotificationSettingCopyWith<$Res>? get notificationSetting;

}
/// @nodoc
class _$CommunityPostEntityCopyWithImpl<$Res>
    implements $CommunityPostEntityCopyWith<$Res> {
  _$CommunityPostEntityCopyWithImpl(this._self, this._then);

  final CommunityPostEntity _self;
  final $Res Function(CommunityPostEntity) _then;

/// Create a copy of CommunityPostEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? writerId = null,Object? title = null,Object? content = null,Object? meetingAt = null,Object? latitude = null,Object? longitude = null,Object? maxParticipants = null,Object? status = null,Object? createdAt = null,Object? placeName = freezed,Object? region = freezed,Object? address = freezed,Object? currentParticipants = freezed,Object? likeCount = null,Object? isLiked = null,Object? scrapCount = null,Object? isScrapped = null,Object? chatJoined = null,Object? notificationSetting = freezed,}) {
  return _then(CommunityPostEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,writerId: null == writerId ? _self.writerId : writerId // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,meetingAt: null == meetingAt ? _self.meetingAt : meetingAt // ignore: cast_nullable_to_non_nullable
as DateTime,latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,maxParticipants: null == maxParticipants ? _self.maxParticipants : maxParticipants // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CommunityPostStatus,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,placeName: freezed == placeName ? _self.placeName : placeName // ignore: cast_nullable_to_non_nullable
as String?,region: freezed == region ? _self.region : region // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,currentParticipants: freezed == currentParticipants ? _self.currentParticipants : currentParticipants // ignore: cast_nullable_to_non_nullable
as int?,likeCount: null == likeCount ? _self.likeCount : likeCount // ignore: cast_nullable_to_non_nullable
as int,isLiked: null == isLiked ? _self.isLiked : isLiked // ignore: cast_nullable_to_non_nullable
as bool,scrapCount: null == scrapCount ? _self.scrapCount : scrapCount // ignore: cast_nullable_to_non_nullable
as int,isScrapped: null == isScrapped ? _self.isScrapped : isScrapped // ignore: cast_nullable_to_non_nullable
as bool,chatJoined: null == chatJoined ? _self.chatJoined : chatJoined // ignore: cast_nullable_to_non_nullable
as bool,notificationSetting: freezed == notificationSetting ? _self.notificationSetting : notificationSetting // ignore: cast_nullable_to_non_nullable
as CommunityPostNotificationSetting?,
  ));
}
/// Create a copy of CommunityPostEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CommunityPostNotificationSettingCopyWith<$Res>? get notificationSetting {
    if (_self.notificationSetting == null) {
    return null;
  }

  return $CommunityPostNotificationSettingCopyWith<$Res>(_self.notificationSetting!, (value) {
    return _then(_self.copyWith(notificationSetting: value));
  });
}
}


/// Adds pattern-matching-related methods to [CommunityPostEntity].
extension CommunityPostEntityPatterns on CommunityPostEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CommunityPostEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CommunityPostEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CommunityPostEntity value)  $default,){
final _that = this;
switch (_that) {
case _CommunityPostEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CommunityPostEntity value)?  $default,){
final _that = this;
switch (_that) {
case _CommunityPostEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int writerId,  String title,  String content,  DateTime meetingAt,  double latitude,  double longitude,  int maxParticipants,  CommunityPostStatus status,  DateTime createdAt,  String? placeName,  String? region,  String? address,  int? currentParticipants,  int likeCount,  bool isLiked,  int scrapCount,  bool isScrapped,  bool chatJoined,  CommunityPostNotificationSetting? notificationSetting)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CommunityPostEntity() when $default != null:
return $default(_that.id,_that.writerId,_that.title,_that.content,_that.meetingAt,_that.latitude,_that.longitude,_that.maxParticipants,_that.status,_that.createdAt,_that.placeName,_that.region,_that.address,_that.currentParticipants,_that.likeCount,_that.isLiked,_that.scrapCount,_that.isScrapped,_that.chatJoined,_that.notificationSetting);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int writerId,  String title,  String content,  DateTime meetingAt,  double latitude,  double longitude,  int maxParticipants,  CommunityPostStatus status,  DateTime createdAt,  String? placeName,  String? region,  String? address,  int? currentParticipants,  int likeCount,  bool isLiked,  int scrapCount,  bool isScrapped,  bool chatJoined,  CommunityPostNotificationSetting? notificationSetting)  $default,) {final _that = this;
switch (_that) {
case _CommunityPostEntity():
return $default(_that.id,_that.writerId,_that.title,_that.content,_that.meetingAt,_that.latitude,_that.longitude,_that.maxParticipants,_that.status,_that.createdAt,_that.placeName,_that.region,_that.address,_that.currentParticipants,_that.likeCount,_that.isLiked,_that.scrapCount,_that.isScrapped,_that.chatJoined,_that.notificationSetting);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int writerId,  String title,  String content,  DateTime meetingAt,  double latitude,  double longitude,  int maxParticipants,  CommunityPostStatus status,  DateTime createdAt,  String? placeName,  String? region,  String? address,  int? currentParticipants,  int likeCount,  bool isLiked,  int scrapCount,  bool isScrapped,  bool chatJoined,  CommunityPostNotificationSetting? notificationSetting)?  $default,) {final _that = this;
switch (_that) {
case _CommunityPostEntity() when $default != null:
return $default(_that.id,_that.writerId,_that.title,_that.content,_that.meetingAt,_that.latitude,_that.longitude,_that.maxParticipants,_that.status,_that.createdAt,_that.placeName,_that.region,_that.address,_that.currentParticipants,_that.likeCount,_that.isLiked,_that.scrapCount,_that.isScrapped,_that.chatJoined,_that.notificationSetting);case _:
  return null;

}
}

}

/// @nodoc


class _CommunityPostEntity extends CommunityPostEntity {
  const _CommunityPostEntity({required this.id, required this.writerId, required this.title, required this.content, required this.meetingAt, required this.latitude, required this.longitude, required this.maxParticipants, required this.status, required this.createdAt, this.placeName, this.region, this.address, this.currentParticipants, required this.likeCount, required this.isLiked, required this.scrapCount, required this.isScrapped, this.chatJoined = false, this.notificationSetting}): super._();
  

@override final  int id;
@override final  int writerId;
@override final  String title;
@override final  String content;
@override final  DateTime meetingAt;
@override final  double latitude;
@override final  double longitude;
@override final  int maxParticipants;
@override final  CommunityPostStatus status;
@override final  DateTime createdAt;
/// 작성자가 입력한 만나는 곳 — `어린이대공원 정문`.
///
/// [region]과 병기한다(DEC-0015): 좌표로는 건물명을 신뢰할 수준으로 얻을 수
/// 없어 장소명은 작성자에게 받고, 서버 주소는 그 옆에 보조로 붙인다.
/// 둘 다 null이면 화면이 장소 행 자체를 그리지 않는다 — 좌표는 사용자에게
/// 무의미하다.
@override final  String? placeName;
/// 서버가 좌표를 역지오코딩한 동 단위 지역 — `서울특별시 광진구 군자동`.
/// 역지오코딩이 실패하면 null이다.
@override final  String? region;
/// 번지까지 붙은 지번 주소 — `서울특별시 광진구 화양동 164-2`.
///
/// 화면에 그리지 않고 복사에만 쓴다([locationLabel] 참고).
/// 역지오코딩이 실패한 글은 null이다.
@override final  String? address;
/// 현재 참여 인원. 백엔드 추가 예정. null이면 정원만 표시한다 —
/// "0/10명"은 아무도 안 모인 것으로 오독된다.
@override final  int? currentParticipants;
/// 좋아요 수와 내가 눌렀는지. 비로그인이면 [isLiked]가 항상 false다.
@override final  int likeCount;
@override final  bool isLiked;
/// 스크랩 수와 내가 스크랩했는지.
@override final  int scrapCount;
@override final  bool isScrapped;
/// 내가 이 글의 채팅방 멤버인가. BE 이슈로 요청한 필드 — 서버가 아직 안 주면
/// false이고, 그때는 항상 join을 보내 409면 입장한다.
@override@JsonKey() final  bool chatJoined;
/// 이 글에서 내가 받을 알림 설정. **단건 조회에서만** 채워진다 — 목록 경유
/// 카드·비로그인 단건은 null이고, 그때 메뉴는 토글 항목을 그리지 않는다.
@override final  CommunityPostNotificationSetting? notificationSetting;

/// Create a copy of CommunityPostEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CommunityPostEntityCopyWith<_CommunityPostEntity> get copyWith => __$CommunityPostEntityCopyWithImpl<_CommunityPostEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CommunityPostEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.writerId, writerId) || other.writerId == writerId)&&(identical(other.title, title) || other.title == title)&&(identical(other.content, content) || other.content == content)&&(identical(other.meetingAt, meetingAt) || other.meetingAt == meetingAt)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.maxParticipants, maxParticipants) || other.maxParticipants == maxParticipants)&&(identical(other.status, status) || other.status == status)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.placeName, placeName) || other.placeName == placeName)&&(identical(other.region, region) || other.region == region)&&(identical(other.address, address) || other.address == address)&&(identical(other.currentParticipants, currentParticipants) || other.currentParticipants == currentParticipants)&&(identical(other.likeCount, likeCount) || other.likeCount == likeCount)&&(identical(other.isLiked, isLiked) || other.isLiked == isLiked)&&(identical(other.scrapCount, scrapCount) || other.scrapCount == scrapCount)&&(identical(other.isScrapped, isScrapped) || other.isScrapped == isScrapped)&&(identical(other.chatJoined, chatJoined) || other.chatJoined == chatJoined)&&(identical(other.notificationSetting, notificationSetting) || other.notificationSetting == notificationSetting));
}


@override
int get hashCode {
    return Object.hashAll([runtimeType,id,writerId,title,content,meetingAt,latitude,longitude,maxParticipants,status,createdAt,placeName,region,address,currentParticipants,likeCount,isLiked,scrapCount,isScrapped,chatJoined,notificationSetting]);
}

@override
String toString() {
    return 'CommunityPostEntity(id: $id, writerId: $writerId, title: $title, content: $content, meetingAt: $meetingAt, latitude: $latitude, longitude: $longitude, maxParticipants: $maxParticipants, status: $status, createdAt: $createdAt, placeName: $placeName, region: $region, address: $address, currentParticipants: $currentParticipants, likeCount: $likeCount, isLiked: $isLiked, scrapCount: $scrapCount, isScrapped: $isScrapped, chatJoined: $chatJoined, notificationSetting: $notificationSetting)';
}


}

/// @nodoc
abstract mixin class _$CommunityPostEntityCopyWith<$Res> implements $CommunityPostEntityCopyWith<$Res> {
  factory _$CommunityPostEntityCopyWith(_CommunityPostEntity value, $Res Function(_CommunityPostEntity) _then) = __$CommunityPostEntityCopyWithImpl;
@override @useResult
$Res call({
 int id, int writerId, String title, String content, DateTime meetingAt, double latitude, double longitude, int maxParticipants, CommunityPostStatus status, DateTime createdAt, String? placeName, String? region, String? address, int? currentParticipants, int likeCount, bool isLiked, int scrapCount, bool isScrapped, bool chatJoined, CommunityPostNotificationSetting? notificationSetting
});


@override $CommunityPostNotificationSettingCopyWith<$Res>? get notificationSetting;

}
/// @nodoc
class __$CommunityPostEntityCopyWithImpl<$Res>
    implements _$CommunityPostEntityCopyWith<$Res> {
  __$CommunityPostEntityCopyWithImpl(this._self, this._then);

  final _CommunityPostEntity _self;
  final $Res Function(_CommunityPostEntity) _then;

/// Create a copy of CommunityPostEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? writerId = null,Object? title = null,Object? content = null,Object? meetingAt = null,Object? latitude = null,Object? longitude = null,Object? maxParticipants = null,Object? status = null,Object? createdAt = null,Object? placeName = freezed,Object? region = freezed,Object? address = freezed,Object? currentParticipants = freezed,Object? likeCount = null,Object? isLiked = null,Object? scrapCount = null,Object? isScrapped = null,Object? chatJoined = null,Object? notificationSetting = freezed,}) {
  return _then(_CommunityPostEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,writerId: null == writerId ? _self.writerId : writerId // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,meetingAt: null == meetingAt ? _self.meetingAt : meetingAt // ignore: cast_nullable_to_non_nullable
as DateTime,latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,maxParticipants: null == maxParticipants ? _self.maxParticipants : maxParticipants // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CommunityPostStatus,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,placeName: freezed == placeName ? _self.placeName : placeName // ignore: cast_nullable_to_non_nullable
as String?,region: freezed == region ? _self.region : region // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,currentParticipants: freezed == currentParticipants ? _self.currentParticipants : currentParticipants // ignore: cast_nullable_to_non_nullable
as int?,likeCount: null == likeCount ? _self.likeCount : likeCount // ignore: cast_nullable_to_non_nullable
as int,isLiked: null == isLiked ? _self.isLiked : isLiked // ignore: cast_nullable_to_non_nullable
as bool,scrapCount: null == scrapCount ? _self.scrapCount : scrapCount // ignore: cast_nullable_to_non_nullable
as int,isScrapped: null == isScrapped ? _self.isScrapped : isScrapped // ignore: cast_nullable_to_non_nullable
as bool,chatJoined: null == chatJoined ? _self.chatJoined : chatJoined // ignore: cast_nullable_to_non_nullable
as bool,notificationSetting: freezed == notificationSetting ? _self.notificationSetting : notificationSetting // ignore: cast_nullable_to_non_nullable
as CommunityPostNotificationSetting?,
  ));
}

/// Create a copy of CommunityPostEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CommunityPostNotificationSettingCopyWith<$Res>? get notificationSetting {
    if (_self.notificationSetting == null) {
    return null;
  }

  return $CommunityPostNotificationSettingCopyWith<$Res>(_self.notificationSetting!, (value) {
    return _then(_self.copyWith(notificationSetting: value));
  });
}
}

/// @nodoc
mixin _$CommunityPostPageEntity {

 List<CommunityPostEntity> get items; String? get nextCursor; bool get hasNext;
/// Create a copy of CommunityPostPageEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommunityPostPageEntityCopyWith<CommunityPostPageEntity> get copyWith => _$CommunityPostPageEntityCopyWithImpl<CommunityPostPageEntity>(this as CommunityPostPageEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CommunityPostPageEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CommunityPostPageEntity&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.nextCursor, _this.nextCursor) || other.nextCursor == _this.nextCursor)&&(identical(other.hasNext, _this.hasNext) || other.hasNext == _this.hasNext));
}


@override
int get hashCode {
  final _this = this as CommunityPostPageEntity;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.items),_this.nextCursor,_this.hasNext);
}

@override
String toString() {
  final _this = this as CommunityPostPageEntity;
  return 'CommunityPostPageEntity(items: ${_this.items}, nextCursor: ${_this.nextCursor}, hasNext: ${_this.hasNext})';
}


}

/// @nodoc
abstract mixin class $CommunityPostPageEntityCopyWith<$Res>  {
  factory $CommunityPostPageEntityCopyWith(CommunityPostPageEntity value, $Res Function(CommunityPostPageEntity) _then) = _$CommunityPostPageEntityCopyWithImpl;
@useResult
$Res call({
 List<CommunityPostEntity> items, String? nextCursor, bool hasNext
});




}
/// @nodoc
class _$CommunityPostPageEntityCopyWithImpl<$Res>
    implements $CommunityPostPageEntityCopyWith<$Res> {
  _$CommunityPostPageEntityCopyWithImpl(this._self, this._then);

  final CommunityPostPageEntity _self;
  final $Res Function(CommunityPostPageEntity) _then;

/// Create a copy of CommunityPostPageEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? nextCursor = freezed,Object? hasNext = null,}) {
  return _then(CommunityPostPageEntity(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<CommunityPostEntity>,nextCursor: freezed == nextCursor ? _self.nextCursor : nextCursor // ignore: cast_nullable_to_non_nullable
as String?,hasNext: null == hasNext ? _self.hasNext : hasNext // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [CommunityPostPageEntity].
extension CommunityPostPageEntityPatterns on CommunityPostPageEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CommunityPostPageEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CommunityPostPageEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CommunityPostPageEntity value)  $default,){
final _that = this;
switch (_that) {
case _CommunityPostPageEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CommunityPostPageEntity value)?  $default,){
final _that = this;
switch (_that) {
case _CommunityPostPageEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<CommunityPostEntity> items,  String? nextCursor,  bool hasNext)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CommunityPostPageEntity() when $default != null:
return $default(_that.items,_that.nextCursor,_that.hasNext);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<CommunityPostEntity> items,  String? nextCursor,  bool hasNext)  $default,) {final _that = this;
switch (_that) {
case _CommunityPostPageEntity():
return $default(_that.items,_that.nextCursor,_that.hasNext);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<CommunityPostEntity> items,  String? nextCursor,  bool hasNext)?  $default,) {final _that = this;
switch (_that) {
case _CommunityPostPageEntity() when $default != null:
return $default(_that.items,_that.nextCursor,_that.hasNext);case _:
  return null;

}
}

}

/// @nodoc


class _CommunityPostPageEntity implements CommunityPostPageEntity {
  const _CommunityPostPageEntity({required  List<CommunityPostEntity> items, required this.nextCursor, required this.hasNext}): _items = items;
  

 final  List<CommunityPostEntity> _items;
@override List<CommunityPostEntity> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override final  String? nextCursor;
@override final  bool hasNext;

/// Create a copy of CommunityPostPageEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CommunityPostPageEntityCopyWith<_CommunityPostPageEntity> get copyWith => __$CommunityPostPageEntityCopyWithImpl<_CommunityPostPageEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CommunityPostPageEntity&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.nextCursor, nextCursor) || other.nextCursor == nextCursor)&&(identical(other.hasNext, hasNext) || other.hasNext == hasNext));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),nextCursor,hasNext);
}

@override
String toString() {
    return 'CommunityPostPageEntity(items: $items, nextCursor: $nextCursor, hasNext: $hasNext)';
}


}

/// @nodoc
abstract mixin class _$CommunityPostPageEntityCopyWith<$Res> implements $CommunityPostPageEntityCopyWith<$Res> {
  factory _$CommunityPostPageEntityCopyWith(_CommunityPostPageEntity value, $Res Function(_CommunityPostPageEntity) _then) = __$CommunityPostPageEntityCopyWithImpl;
@override @useResult
$Res call({
 List<CommunityPostEntity> items, String? nextCursor, bool hasNext
});




}
/// @nodoc
class __$CommunityPostPageEntityCopyWithImpl<$Res>
    implements _$CommunityPostPageEntityCopyWith<$Res> {
  __$CommunityPostPageEntityCopyWithImpl(this._self, this._then);

  final _CommunityPostPageEntity _self;
  final $Res Function(_CommunityPostPageEntity) _then;

/// Create a copy of CommunityPostPageEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? nextCursor = freezed,Object? hasNext = null,}) {
  return _then(_CommunityPostPageEntity(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<CommunityPostEntity>,nextCursor: freezed == nextCursor ? _self.nextCursor : nextCursor // ignore: cast_nullable_to_non_nullable
as String?,hasNext: null == hasNext ? _self.hasNext : hasNext // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$CommunityScrapPageEntity {

 List<CommunityPostEntity> get items; int? get nextCursor; bool get hasNext;
/// Create a copy of CommunityScrapPageEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommunityScrapPageEntityCopyWith<CommunityScrapPageEntity> get copyWith => _$CommunityScrapPageEntityCopyWithImpl<CommunityScrapPageEntity>(this as CommunityScrapPageEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CommunityScrapPageEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CommunityScrapPageEntity&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.nextCursor, _this.nextCursor) || other.nextCursor == _this.nextCursor)&&(identical(other.hasNext, _this.hasNext) || other.hasNext == _this.hasNext));
}


@override
int get hashCode {
  final _this = this as CommunityScrapPageEntity;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.items),_this.nextCursor,_this.hasNext);
}

@override
String toString() {
  final _this = this as CommunityScrapPageEntity;
  return 'CommunityScrapPageEntity(items: ${_this.items}, nextCursor: ${_this.nextCursor}, hasNext: ${_this.hasNext})';
}


}

/// @nodoc
abstract mixin class $CommunityScrapPageEntityCopyWith<$Res>  {
  factory $CommunityScrapPageEntityCopyWith(CommunityScrapPageEntity value, $Res Function(CommunityScrapPageEntity) _then) = _$CommunityScrapPageEntityCopyWithImpl;
@useResult
$Res call({
 List<CommunityPostEntity> items, int? nextCursor, bool hasNext
});




}
/// @nodoc
class _$CommunityScrapPageEntityCopyWithImpl<$Res>
    implements $CommunityScrapPageEntityCopyWith<$Res> {
  _$CommunityScrapPageEntityCopyWithImpl(this._self, this._then);

  final CommunityScrapPageEntity _self;
  final $Res Function(CommunityScrapPageEntity) _then;

/// Create a copy of CommunityScrapPageEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? nextCursor = freezed,Object? hasNext = null,}) {
  return _then(CommunityScrapPageEntity(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<CommunityPostEntity>,nextCursor: freezed == nextCursor ? _self.nextCursor : nextCursor // ignore: cast_nullable_to_non_nullable
as int?,hasNext: null == hasNext ? _self.hasNext : hasNext // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [CommunityScrapPageEntity].
extension CommunityScrapPageEntityPatterns on CommunityScrapPageEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CommunityScrapPageEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CommunityScrapPageEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CommunityScrapPageEntity value)  $default,){
final _that = this;
switch (_that) {
case _CommunityScrapPageEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CommunityScrapPageEntity value)?  $default,){
final _that = this;
switch (_that) {
case _CommunityScrapPageEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<CommunityPostEntity> items,  int? nextCursor,  bool hasNext)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CommunityScrapPageEntity() when $default != null:
return $default(_that.items,_that.nextCursor,_that.hasNext);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<CommunityPostEntity> items,  int? nextCursor,  bool hasNext)  $default,) {final _that = this;
switch (_that) {
case _CommunityScrapPageEntity():
return $default(_that.items,_that.nextCursor,_that.hasNext);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<CommunityPostEntity> items,  int? nextCursor,  bool hasNext)?  $default,) {final _that = this;
switch (_that) {
case _CommunityScrapPageEntity() when $default != null:
return $default(_that.items,_that.nextCursor,_that.hasNext);case _:
  return null;

}
}

}

/// @nodoc


class _CommunityScrapPageEntity implements CommunityScrapPageEntity {
  const _CommunityScrapPageEntity({required  List<CommunityPostEntity> items, required this.nextCursor, required this.hasNext}): _items = items;
  

 final  List<CommunityPostEntity> _items;
@override List<CommunityPostEntity> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override final  int? nextCursor;
@override final  bool hasNext;

/// Create a copy of CommunityScrapPageEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CommunityScrapPageEntityCopyWith<_CommunityScrapPageEntity> get copyWith => __$CommunityScrapPageEntityCopyWithImpl<_CommunityScrapPageEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CommunityScrapPageEntity&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.nextCursor, nextCursor) || other.nextCursor == nextCursor)&&(identical(other.hasNext, hasNext) || other.hasNext == hasNext));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),nextCursor,hasNext);
}

@override
String toString() {
    return 'CommunityScrapPageEntity(items: $items, nextCursor: $nextCursor, hasNext: $hasNext)';
}


}

/// @nodoc
abstract mixin class _$CommunityScrapPageEntityCopyWith<$Res> implements $CommunityScrapPageEntityCopyWith<$Res> {
  factory _$CommunityScrapPageEntityCopyWith(_CommunityScrapPageEntity value, $Res Function(_CommunityScrapPageEntity) _then) = __$CommunityScrapPageEntityCopyWithImpl;
@override @useResult
$Res call({
 List<CommunityPostEntity> items, int? nextCursor, bool hasNext
});




}
/// @nodoc
class __$CommunityScrapPageEntityCopyWithImpl<$Res>
    implements _$CommunityScrapPageEntityCopyWith<$Res> {
  __$CommunityScrapPageEntityCopyWithImpl(this._self, this._then);

  final _CommunityScrapPageEntity _self;
  final $Res Function(_CommunityScrapPageEntity) _then;

/// Create a copy of CommunityScrapPageEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? nextCursor = freezed,Object? hasNext = null,}) {
  return _then(_CommunityScrapPageEntity(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<CommunityPostEntity>,nextCursor: freezed == nextCursor ? _self.nextCursor : nextCursor // ignore: cast_nullable_to_non_nullable
as int?,hasNext: null == hasNext ? _self.hasNext : hasNext // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
