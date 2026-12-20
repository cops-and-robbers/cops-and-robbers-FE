// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_result_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AuthResultEntity {

/// 사용자 ID
 int get userId;/// 닉네임 (서버에서 자동 생성)
 String get nickname;/// 신규 회원 여부
///
/// true일 경우 닉네임 설정 페이지로 이동해야 합니다.
 bool get isNewUser;/// 필수 약관 미동의 여부
///
/// true일 경우 약관 동의 페이지로 라우팅해야 합니다.
/// 동의 완료 후 [AuthNotifier.markAgreementCompleted]로 false로 변경됩니다.
 bool get requiresAgreement;
/// Create a copy of AuthResultEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuthResultEntityCopyWith<AuthResultEntity> get copyWith => _$AuthResultEntityCopyWithImpl<AuthResultEntity>(this as AuthResultEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AuthResultEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthResultEntity&&(identical(other.userId, _this.userId) || other.userId == _this.userId)&&(identical(other.nickname, _this.nickname) || other.nickname == _this.nickname)&&(identical(other.isNewUser, _this.isNewUser) || other.isNewUser == _this.isNewUser)&&(identical(other.requiresAgreement, _this.requiresAgreement) || other.requiresAgreement == _this.requiresAgreement));
}


@override
int get hashCode {
  final _this = this as AuthResultEntity;
  return Object.hash(runtimeType,_this.userId,_this.nickname,_this.isNewUser,_this.requiresAgreement);
}

@override
String toString() {
  final _this = this as AuthResultEntity;
  return 'AuthResultEntity(userId: ${_this.userId}, nickname: ${_this.nickname}, isNewUser: ${_this.isNewUser}, requiresAgreement: ${_this.requiresAgreement})';
}


}

/// @nodoc
abstract mixin class $AuthResultEntityCopyWith<$Res>  {
  factory $AuthResultEntityCopyWith(AuthResultEntity value, $Res Function(AuthResultEntity) _then) = _$AuthResultEntityCopyWithImpl;
@useResult
$Res call({
 int userId, String nickname, bool isNewUser, bool requiresAgreement
});




}
/// @nodoc
class _$AuthResultEntityCopyWithImpl<$Res>
    implements $AuthResultEntityCopyWith<$Res> {
  _$AuthResultEntityCopyWithImpl(this._self, this._then);

  final AuthResultEntity _self;
  final $Res Function(AuthResultEntity) _then;

/// Create a copy of AuthResultEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? userId = null,Object? nickname = null,Object? isNewUser = null,Object? requiresAgreement = null,}) {
  return _then(AuthResultEntity(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,nickname: null == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String,isNewUser: null == isNewUser ? _self.isNewUser : isNewUser // ignore: cast_nullable_to_non_nullable
as bool,requiresAgreement: null == requiresAgreement ? _self.requiresAgreement : requiresAgreement // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [AuthResultEntity].
extension AuthResultEntityPatterns on AuthResultEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AuthResultEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AuthResultEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AuthResultEntity value)  $default,){
final _that = this;
switch (_that) {
case _AuthResultEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AuthResultEntity value)?  $default,){
final _that = this;
switch (_that) {
case _AuthResultEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int userId,  String nickname,  bool isNewUser,  bool requiresAgreement)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AuthResultEntity() when $default != null:
return $default(_that.userId,_that.nickname,_that.isNewUser,_that.requiresAgreement);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int userId,  String nickname,  bool isNewUser,  bool requiresAgreement)  $default,) {final _that = this;
switch (_that) {
case _AuthResultEntity():
return $default(_that.userId,_that.nickname,_that.isNewUser,_that.requiresAgreement);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int userId,  String nickname,  bool isNewUser,  bool requiresAgreement)?  $default,) {final _that = this;
switch (_that) {
case _AuthResultEntity() when $default != null:
return $default(_that.userId,_that.nickname,_that.isNewUser,_that.requiresAgreement);case _:
  return null;

}
}

}

/// @nodoc


class _AuthResultEntity implements AuthResultEntity {
  const _AuthResultEntity({required this.userId, required this.nickname, required this.isNewUser, required this.requiresAgreement});
  

/// 사용자 ID
@override final  int userId;
/// 닉네임 (서버에서 자동 생성)
@override final  String nickname;
/// 신규 회원 여부
///
/// true일 경우 닉네임 설정 페이지로 이동해야 합니다.
@override final  bool isNewUser;
/// 필수 약관 미동의 여부
///
/// true일 경우 약관 동의 페이지로 라우팅해야 합니다.
/// 동의 완료 후 [AuthNotifier.markAgreementCompleted]로 false로 변경됩니다.
@override final  bool requiresAgreement;

/// Create a copy of AuthResultEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuthResultEntityCopyWith<_AuthResultEntity> get copyWith => __$AuthResultEntityCopyWithImpl<_AuthResultEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuthResultEntity&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.nickname, nickname) || other.nickname == nickname)&&(identical(other.isNewUser, isNewUser) || other.isNewUser == isNewUser)&&(identical(other.requiresAgreement, requiresAgreement) || other.requiresAgreement == requiresAgreement));
}


@override
int get hashCode {
    return Object.hash(runtimeType,userId,nickname,isNewUser,requiresAgreement);
}

@override
String toString() {
    return 'AuthResultEntity(userId: $userId, nickname: $nickname, isNewUser: $isNewUser, requiresAgreement: $requiresAgreement)';
}


}

/// @nodoc
abstract mixin class _$AuthResultEntityCopyWith<$Res> implements $AuthResultEntityCopyWith<$Res> {
  factory _$AuthResultEntityCopyWith(_AuthResultEntity value, $Res Function(_AuthResultEntity) _then) = __$AuthResultEntityCopyWithImpl;
@override @useResult
$Res call({
 int userId, String nickname, bool isNewUser, bool requiresAgreement
});




}
/// @nodoc
class __$AuthResultEntityCopyWithImpl<$Res>
    implements _$AuthResultEntityCopyWith<$Res> {
  __$AuthResultEntityCopyWithImpl(this._self, this._then);

  final _AuthResultEntity _self;
  final $Res Function(_AuthResultEntity) _then;

/// Create a copy of AuthResultEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? userId = null,Object? nickname = null,Object? isNewUser = null,Object? requiresAgreement = null,}) {
  return _then(_AuthResultEntity(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,nickname: null == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String,isNewUser: null == isNewUser ? _self.isNewUser : isNewUser // ignore: cast_nullable_to_non_nullable
as bool,requiresAgreement: null == requiresAgreement ? _self.requiresAgreement : requiresAgreement // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
