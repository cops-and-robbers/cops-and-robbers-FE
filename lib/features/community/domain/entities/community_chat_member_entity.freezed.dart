// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'community_chat_member_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CommunityChatMemberEntity {

 int get userId; String get nickname;/// 프로필 아이콘 번호. 탈퇴한 멤버는 서버가 기본값을 채워 준다 (DEC-0041).
 int? get profileIcon; bool get isAuthor;
/// Create a copy of CommunityChatMemberEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommunityChatMemberEntityCopyWith<CommunityChatMemberEntity> get copyWith => _$CommunityChatMemberEntityCopyWithImpl<CommunityChatMemberEntity>(this as CommunityChatMemberEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CommunityChatMemberEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CommunityChatMemberEntity&&(identical(other.userId, _this.userId) || other.userId == _this.userId)&&(identical(other.nickname, _this.nickname) || other.nickname == _this.nickname)&&(identical(other.profileIcon, _this.profileIcon) || other.profileIcon == _this.profileIcon)&&(identical(other.isAuthor, _this.isAuthor) || other.isAuthor == _this.isAuthor));
}


@override
int get hashCode {
  final _this = this as CommunityChatMemberEntity;
  return Object.hash(runtimeType,_this.userId,_this.nickname,_this.profileIcon,_this.isAuthor);
}

@override
String toString() {
  final _this = this as CommunityChatMemberEntity;
  return 'CommunityChatMemberEntity(userId: ${_this.userId}, nickname: ${_this.nickname}, profileIcon: ${_this.profileIcon}, isAuthor: ${_this.isAuthor})';
}


}

/// @nodoc
abstract mixin class $CommunityChatMemberEntityCopyWith<$Res>  {
  factory $CommunityChatMemberEntityCopyWith(CommunityChatMemberEntity value, $Res Function(CommunityChatMemberEntity) _then) = _$CommunityChatMemberEntityCopyWithImpl;
@useResult
$Res call({
 int userId, String nickname, int? profileIcon, bool isAuthor
});




}
/// @nodoc
class _$CommunityChatMemberEntityCopyWithImpl<$Res>
    implements $CommunityChatMemberEntityCopyWith<$Res> {
  _$CommunityChatMemberEntityCopyWithImpl(this._self, this._then);

  final CommunityChatMemberEntity _self;
  final $Res Function(CommunityChatMemberEntity) _then;

/// Create a copy of CommunityChatMemberEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? userId = null,Object? nickname = null,Object? profileIcon = freezed,Object? isAuthor = null,}) {
  return _then(CommunityChatMemberEntity(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,nickname: null == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String,profileIcon: freezed == profileIcon ? _self.profileIcon : profileIcon // ignore: cast_nullable_to_non_nullable
as int?,isAuthor: null == isAuthor ? _self.isAuthor : isAuthor // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [CommunityChatMemberEntity].
extension CommunityChatMemberEntityPatterns on CommunityChatMemberEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CommunityChatMemberEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CommunityChatMemberEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CommunityChatMemberEntity value)  $default,){
final _that = this;
switch (_that) {
case _CommunityChatMemberEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CommunityChatMemberEntity value)?  $default,){
final _that = this;
switch (_that) {
case _CommunityChatMemberEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int userId,  String nickname,  int? profileIcon,  bool isAuthor)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CommunityChatMemberEntity() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int userId,  String nickname,  int? profileIcon,  bool isAuthor)  $default,) {final _that = this;
switch (_that) {
case _CommunityChatMemberEntity():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int userId,  String nickname,  int? profileIcon,  bool isAuthor)?  $default,) {final _that = this;
switch (_that) {
case _CommunityChatMemberEntity() when $default != null:
return $default(_that.userId,_that.nickname,_that.profileIcon,_that.isAuthor);case _:
  return null;

}
}

}

/// @nodoc


class _CommunityChatMemberEntity implements CommunityChatMemberEntity {
  const _CommunityChatMemberEntity({required this.userId, required this.nickname, this.profileIcon, required this.isAuthor});
  

@override final  int userId;
@override final  String nickname;
/// 프로필 아이콘 번호. 탈퇴한 멤버는 서버가 기본값을 채워 준다 (DEC-0041).
@override final  int? profileIcon;
@override final  bool isAuthor;

/// Create a copy of CommunityChatMemberEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CommunityChatMemberEntityCopyWith<_CommunityChatMemberEntity> get copyWith => __$CommunityChatMemberEntityCopyWithImpl<_CommunityChatMemberEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CommunityChatMemberEntity&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.nickname, nickname) || other.nickname == nickname)&&(identical(other.profileIcon, profileIcon) || other.profileIcon == profileIcon)&&(identical(other.isAuthor, isAuthor) || other.isAuthor == isAuthor));
}


@override
int get hashCode {
    return Object.hash(runtimeType,userId,nickname,profileIcon,isAuthor);
}

@override
String toString() {
    return 'CommunityChatMemberEntity(userId: $userId, nickname: $nickname, profileIcon: $profileIcon, isAuthor: $isAuthor)';
}


}

/// @nodoc
abstract mixin class _$CommunityChatMemberEntityCopyWith<$Res> implements $CommunityChatMemberEntityCopyWith<$Res> {
  factory _$CommunityChatMemberEntityCopyWith(_CommunityChatMemberEntity value, $Res Function(_CommunityChatMemberEntity) _then) = __$CommunityChatMemberEntityCopyWithImpl;
@override @useResult
$Res call({
 int userId, String nickname, int? profileIcon, bool isAuthor
});




}
/// @nodoc
class __$CommunityChatMemberEntityCopyWithImpl<$Res>
    implements _$CommunityChatMemberEntityCopyWith<$Res> {
  __$CommunityChatMemberEntityCopyWithImpl(this._self, this._then);

  final _CommunityChatMemberEntity _self;
  final $Res Function(_CommunityChatMemberEntity) _then;

/// Create a copy of CommunityChatMemberEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? userId = null,Object? nickname = null,Object? profileIcon = freezed,Object? isAuthor = null,}) {
  return _then(_CommunityChatMemberEntity(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,nickname: null == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String,profileIcon: freezed == profileIcon ? _self.profileIcon : profileIcon // ignore: cast_nullable_to_non_nullable
as int?,isAuthor: null == isAuthor ? _self.isAuthor : isAuthor // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$CommunityChatMembersEntity {

 bool get notificationEnabled; List<CommunityChatMemberEntity> get members;
/// Create a copy of CommunityChatMembersEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommunityChatMembersEntityCopyWith<CommunityChatMembersEntity> get copyWith => _$CommunityChatMembersEntityCopyWithImpl<CommunityChatMembersEntity>(this as CommunityChatMembersEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CommunityChatMembersEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CommunityChatMembersEntity&&(identical(other.notificationEnabled, _this.notificationEnabled) || other.notificationEnabled == _this.notificationEnabled)&&const DeepCollectionEquality().equals(other.members, _this.members));
}


@override
int get hashCode {
  final _this = this as CommunityChatMembersEntity;
  return Object.hash(runtimeType,_this.notificationEnabled,const DeepCollectionEquality().hash(_this.members));
}

@override
String toString() {
  final _this = this as CommunityChatMembersEntity;
  return 'CommunityChatMembersEntity(notificationEnabled: ${_this.notificationEnabled}, members: ${_this.members})';
}


}

/// @nodoc
abstract mixin class $CommunityChatMembersEntityCopyWith<$Res>  {
  factory $CommunityChatMembersEntityCopyWith(CommunityChatMembersEntity value, $Res Function(CommunityChatMembersEntity) _then) = _$CommunityChatMembersEntityCopyWithImpl;
@useResult
$Res call({
 bool notificationEnabled, List<CommunityChatMemberEntity> members
});




}
/// @nodoc
class _$CommunityChatMembersEntityCopyWithImpl<$Res>
    implements $CommunityChatMembersEntityCopyWith<$Res> {
  _$CommunityChatMembersEntityCopyWithImpl(this._self, this._then);

  final CommunityChatMembersEntity _self;
  final $Res Function(CommunityChatMembersEntity) _then;

/// Create a copy of CommunityChatMembersEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? notificationEnabled = null,Object? members = null,}) {
  return _then(CommunityChatMembersEntity(
notificationEnabled: null == notificationEnabled ? _self.notificationEnabled : notificationEnabled // ignore: cast_nullable_to_non_nullable
as bool,members: null == members ? _self.members : members // ignore: cast_nullable_to_non_nullable
as List<CommunityChatMemberEntity>,
  ));
}

}


/// Adds pattern-matching-related methods to [CommunityChatMembersEntity].
extension CommunityChatMembersEntityPatterns on CommunityChatMembersEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CommunityChatMembersEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CommunityChatMembersEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CommunityChatMembersEntity value)  $default,){
final _that = this;
switch (_that) {
case _CommunityChatMembersEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CommunityChatMembersEntity value)?  $default,){
final _that = this;
switch (_that) {
case _CommunityChatMembersEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool notificationEnabled,  List<CommunityChatMemberEntity> members)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CommunityChatMembersEntity() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool notificationEnabled,  List<CommunityChatMemberEntity> members)  $default,) {final _that = this;
switch (_that) {
case _CommunityChatMembersEntity():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool notificationEnabled,  List<CommunityChatMemberEntity> members)?  $default,) {final _that = this;
switch (_that) {
case _CommunityChatMembersEntity() when $default != null:
return $default(_that.notificationEnabled,_that.members);case _:
  return null;

}
}

}

/// @nodoc


class _CommunityChatMembersEntity implements CommunityChatMembersEntity {
  const _CommunityChatMembersEntity({this.notificationEnabled = true, required  List<CommunityChatMemberEntity> members}): _members = members;
  

@override@JsonKey() final  bool notificationEnabled;
 final  List<CommunityChatMemberEntity> _members;
@override List<CommunityChatMemberEntity> get members {
  if (_members is EqualUnmodifiableListView) return _members;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_members);
}


/// Create a copy of CommunityChatMembersEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CommunityChatMembersEntityCopyWith<_CommunityChatMembersEntity> get copyWith => __$CommunityChatMembersEntityCopyWithImpl<_CommunityChatMembersEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CommunityChatMembersEntity&&(identical(other.notificationEnabled, notificationEnabled) || other.notificationEnabled == notificationEnabled)&&const DeepCollectionEquality().equals(other.members, _members));
}


@override
int get hashCode {
    return Object.hash(runtimeType,notificationEnabled,const DeepCollectionEquality().hash(_members));
}

@override
String toString() {
    return 'CommunityChatMembersEntity(notificationEnabled: $notificationEnabled, members: $members)';
}


}

/// @nodoc
abstract mixin class _$CommunityChatMembersEntityCopyWith<$Res> implements $CommunityChatMembersEntityCopyWith<$Res> {
  factory _$CommunityChatMembersEntityCopyWith(_CommunityChatMembersEntity value, $Res Function(_CommunityChatMembersEntity) _then) = __$CommunityChatMembersEntityCopyWithImpl;
@override @useResult
$Res call({
 bool notificationEnabled, List<CommunityChatMemberEntity> members
});




}
/// @nodoc
class __$CommunityChatMembersEntityCopyWithImpl<$Res>
    implements _$CommunityChatMembersEntityCopyWith<$Res> {
  __$CommunityChatMembersEntityCopyWithImpl(this._self, this._then);

  final _CommunityChatMembersEntity _self;
  final $Res Function(_CommunityChatMembersEntity) _then;

/// Create a copy of CommunityChatMembersEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? notificationEnabled = null,Object? members = null,}) {
  return _then(_CommunityChatMembersEntity(
notificationEnabled: null == notificationEnabled ? _self.notificationEnabled : notificationEnabled // ignore: cast_nullable_to_non_nullable
as bool,members: null == members ? _self._members : members // ignore: cast_nullable_to_non_nullable
as List<CommunityChatMemberEntity>,
  ));
}


}

// dart format on
