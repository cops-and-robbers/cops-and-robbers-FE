// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_profile_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$UserProfileEntity {

/// 사용자 ID
 int get userId;/// 닉네임
 String get nickname;/// 소셜 로그인 플랫폼 (GOOGLE, KAKAO, APPLE 등)
 String get socialPlatform;/// 게임 푸시 알림 허용 여부
 bool get allowGamePush;/// 마케팅 푸시 알림 허용 여부
 bool get allowMarketingPush;/// 커뮤니티 푸시 알림 허용 여부. 마이페이지 스위치는 전용 GET을 보므로
/// 화면이 이 값을 직접 읽지는 않는다 — 서버가 주는 값을 버리지 않으려고 둔다.
 bool get allowCommunityPush;/// 프로필 아이콘 번호 (`assets/profiles/<번호>.svg` 와 1:1)
 int get profileIcon;
/// Create a copy of UserProfileEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserProfileEntityCopyWith<UserProfileEntity> get copyWith => _$UserProfileEntityCopyWithImpl<UserProfileEntity>(this as UserProfileEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as UserProfileEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserProfileEntity&&(identical(other.userId, _this.userId) || other.userId == _this.userId)&&(identical(other.nickname, _this.nickname) || other.nickname == _this.nickname)&&(identical(other.socialPlatform, _this.socialPlatform) || other.socialPlatform == _this.socialPlatform)&&(identical(other.allowGamePush, _this.allowGamePush) || other.allowGamePush == _this.allowGamePush)&&(identical(other.allowMarketingPush, _this.allowMarketingPush) || other.allowMarketingPush == _this.allowMarketingPush)&&(identical(other.allowCommunityPush, _this.allowCommunityPush) || other.allowCommunityPush == _this.allowCommunityPush)&&(identical(other.profileIcon, _this.profileIcon) || other.profileIcon == _this.profileIcon));
}


@override
int get hashCode {
  final _this = this as UserProfileEntity;
  return Object.hash(runtimeType,_this.userId,_this.nickname,_this.socialPlatform,_this.allowGamePush,_this.allowMarketingPush,_this.allowCommunityPush,_this.profileIcon);
}

@override
String toString() {
  final _this = this as UserProfileEntity;
  return 'UserProfileEntity(userId: ${_this.userId}, nickname: ${_this.nickname}, socialPlatform: ${_this.socialPlatform}, allowGamePush: ${_this.allowGamePush}, allowMarketingPush: ${_this.allowMarketingPush}, allowCommunityPush: ${_this.allowCommunityPush}, profileIcon: ${_this.profileIcon})';
}


}

/// @nodoc
abstract mixin class $UserProfileEntityCopyWith<$Res>  {
  factory $UserProfileEntityCopyWith(UserProfileEntity value, $Res Function(UserProfileEntity) _then) = _$UserProfileEntityCopyWithImpl;
@useResult
$Res call({
 int userId, String nickname, String socialPlatform, bool allowGamePush, bool allowMarketingPush, bool allowCommunityPush, int profileIcon
});




}
/// @nodoc
class _$UserProfileEntityCopyWithImpl<$Res>
    implements $UserProfileEntityCopyWith<$Res> {
  _$UserProfileEntityCopyWithImpl(this._self, this._then);

  final UserProfileEntity _self;
  final $Res Function(UserProfileEntity) _then;

/// Create a copy of UserProfileEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? userId = null,Object? nickname = null,Object? socialPlatform = null,Object? allowGamePush = null,Object? allowMarketingPush = null,Object? allowCommunityPush = null,Object? profileIcon = null,}) {
  return _then(UserProfileEntity(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,nickname: null == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String,socialPlatform: null == socialPlatform ? _self.socialPlatform : socialPlatform // ignore: cast_nullable_to_non_nullable
as String,allowGamePush: null == allowGamePush ? _self.allowGamePush : allowGamePush // ignore: cast_nullable_to_non_nullable
as bool,allowMarketingPush: null == allowMarketingPush ? _self.allowMarketingPush : allowMarketingPush // ignore: cast_nullable_to_non_nullable
as bool,allowCommunityPush: null == allowCommunityPush ? _self.allowCommunityPush : allowCommunityPush // ignore: cast_nullable_to_non_nullable
as bool,profileIcon: null == profileIcon ? _self.profileIcon : profileIcon // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [UserProfileEntity].
extension UserProfileEntityPatterns on UserProfileEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserProfileEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserProfileEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserProfileEntity value)  $default,){
final _that = this;
switch (_that) {
case _UserProfileEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserProfileEntity value)?  $default,){
final _that = this;
switch (_that) {
case _UserProfileEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int userId,  String nickname,  String socialPlatform,  bool allowGamePush,  bool allowMarketingPush,  bool allowCommunityPush,  int profileIcon)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserProfileEntity() when $default != null:
return $default(_that.userId,_that.nickname,_that.socialPlatform,_that.allowGamePush,_that.allowMarketingPush,_that.allowCommunityPush,_that.profileIcon);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int userId,  String nickname,  String socialPlatform,  bool allowGamePush,  bool allowMarketingPush,  bool allowCommunityPush,  int profileIcon)  $default,) {final _that = this;
switch (_that) {
case _UserProfileEntity():
return $default(_that.userId,_that.nickname,_that.socialPlatform,_that.allowGamePush,_that.allowMarketingPush,_that.allowCommunityPush,_that.profileIcon);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int userId,  String nickname,  String socialPlatform,  bool allowGamePush,  bool allowMarketingPush,  bool allowCommunityPush,  int profileIcon)?  $default,) {final _that = this;
switch (_that) {
case _UserProfileEntity() when $default != null:
return $default(_that.userId,_that.nickname,_that.socialPlatform,_that.allowGamePush,_that.allowMarketingPush,_that.allowCommunityPush,_that.profileIcon);case _:
  return null;

}
}

}

/// @nodoc


class _UserProfileEntity implements UserProfileEntity {
  const _UserProfileEntity({required this.userId, required this.nickname, required this.socialPlatform, required this.allowGamePush, required this.allowMarketingPush, this.allowCommunityPush = true, required this.profileIcon});
  

/// 사용자 ID
@override final  int userId;
/// 닉네임
@override final  String nickname;
/// 소셜 로그인 플랫폼 (GOOGLE, KAKAO, APPLE 등)
@override final  String socialPlatform;
/// 게임 푸시 알림 허용 여부
@override final  bool allowGamePush;
/// 마케팅 푸시 알림 허용 여부
@override final  bool allowMarketingPush;
/// 커뮤니티 푸시 알림 허용 여부. 마이페이지 스위치는 전용 GET을 보므로
/// 화면이 이 값을 직접 읽지는 않는다 — 서버가 주는 값을 버리지 않으려고 둔다.
@override@JsonKey() final  bool allowCommunityPush;
/// 프로필 아이콘 번호 (`assets/profiles/<번호>.svg` 와 1:1)
@override final  int profileIcon;

/// Create a copy of UserProfileEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserProfileEntityCopyWith<_UserProfileEntity> get copyWith => __$UserProfileEntityCopyWithImpl<_UserProfileEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserProfileEntity&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.nickname, nickname) || other.nickname == nickname)&&(identical(other.socialPlatform, socialPlatform) || other.socialPlatform == socialPlatform)&&(identical(other.allowGamePush, allowGamePush) || other.allowGamePush == allowGamePush)&&(identical(other.allowMarketingPush, allowMarketingPush) || other.allowMarketingPush == allowMarketingPush)&&(identical(other.allowCommunityPush, allowCommunityPush) || other.allowCommunityPush == allowCommunityPush)&&(identical(other.profileIcon, profileIcon) || other.profileIcon == profileIcon));
}


@override
int get hashCode {
    return Object.hash(runtimeType,userId,nickname,socialPlatform,allowGamePush,allowMarketingPush,allowCommunityPush,profileIcon);
}

@override
String toString() {
    return 'UserProfileEntity(userId: $userId, nickname: $nickname, socialPlatform: $socialPlatform, allowGamePush: $allowGamePush, allowMarketingPush: $allowMarketingPush, allowCommunityPush: $allowCommunityPush, profileIcon: $profileIcon)';
}


}

/// @nodoc
abstract mixin class _$UserProfileEntityCopyWith<$Res> implements $UserProfileEntityCopyWith<$Res> {
  factory _$UserProfileEntityCopyWith(_UserProfileEntity value, $Res Function(_UserProfileEntity) _then) = __$UserProfileEntityCopyWithImpl;
@override @useResult
$Res call({
 int userId, String nickname, String socialPlatform, bool allowGamePush, bool allowMarketingPush, bool allowCommunityPush, int profileIcon
});




}
/// @nodoc
class __$UserProfileEntityCopyWithImpl<$Res>
    implements _$UserProfileEntityCopyWith<$Res> {
  __$UserProfileEntityCopyWithImpl(this._self, this._then);

  final _UserProfileEntity _self;
  final $Res Function(_UserProfileEntity) _then;

/// Create a copy of UserProfileEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? userId = null,Object? nickname = null,Object? socialPlatform = null,Object? allowGamePush = null,Object? allowMarketingPush = null,Object? allowCommunityPush = null,Object? profileIcon = null,}) {
  return _then(_UserProfileEntity(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,nickname: null == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String,socialPlatform: null == socialPlatform ? _self.socialPlatform : socialPlatform // ignore: cast_nullable_to_non_nullable
as String,allowGamePush: null == allowGamePush ? _self.allowGamePush : allowGamePush // ignore: cast_nullable_to_non_nullable
as bool,allowMarketingPush: null == allowMarketingPush ? _self.allowMarketingPush : allowMarketingPush // ignore: cast_nullable_to_non_nullable
as bool,allowCommunityPush: null == allowCommunityPush ? _self.allowCommunityPush : allowCommunityPush // ignore: cast_nullable_to_non_nullable
as bool,profileIcon: null == profileIcon ? _self.profileIcon : profileIcon // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
