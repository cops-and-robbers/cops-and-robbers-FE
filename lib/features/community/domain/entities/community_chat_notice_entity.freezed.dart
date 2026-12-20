// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'community_chat_notice_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CommunityChatNoticeEntity {

 int get id; int get writerId;/// 등록 시점이 아니라 **조회 시점의 현재 닉네임**이다(멤버 목록과 같은 규칙).
 String get writerNickname; int? get writerProfileIcon; String get content; DateTime get createdAt; DateTime get updatedAt;
/// Create a copy of CommunityChatNoticeEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommunityChatNoticeEntityCopyWith<CommunityChatNoticeEntity> get copyWith => _$CommunityChatNoticeEntityCopyWithImpl<CommunityChatNoticeEntity>(this as CommunityChatNoticeEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CommunityChatNoticeEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CommunityChatNoticeEntity&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.writerId, _this.writerId) || other.writerId == _this.writerId)&&(identical(other.writerNickname, _this.writerNickname) || other.writerNickname == _this.writerNickname)&&(identical(other.writerProfileIcon, _this.writerProfileIcon) || other.writerProfileIcon == _this.writerProfileIcon)&&(identical(other.content, _this.content) || other.content == _this.content)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}


@override
int get hashCode {
  final _this = this as CommunityChatNoticeEntity;
  return Object.hash(runtimeType,_this.id,_this.writerId,_this.writerNickname,_this.writerProfileIcon,_this.content,_this.createdAt,_this.updatedAt);
}

@override
String toString() {
  final _this = this as CommunityChatNoticeEntity;
  return 'CommunityChatNoticeEntity(id: ${_this.id}, writerId: ${_this.writerId}, writerNickname: ${_this.writerNickname}, writerProfileIcon: ${_this.writerProfileIcon}, content: ${_this.content}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $CommunityChatNoticeEntityCopyWith<$Res>  {
  factory $CommunityChatNoticeEntityCopyWith(CommunityChatNoticeEntity value, $Res Function(CommunityChatNoticeEntity) _then) = _$CommunityChatNoticeEntityCopyWithImpl;
@useResult
$Res call({
 int id, int writerId, String writerNickname, int? writerProfileIcon, String content, DateTime createdAt, DateTime updatedAt
});




}
/// @nodoc
class _$CommunityChatNoticeEntityCopyWithImpl<$Res>
    implements $CommunityChatNoticeEntityCopyWith<$Res> {
  _$CommunityChatNoticeEntityCopyWithImpl(this._self, this._then);

  final CommunityChatNoticeEntity _self;
  final $Res Function(CommunityChatNoticeEntity) _then;

/// Create a copy of CommunityChatNoticeEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? writerId = null,Object? writerNickname = null,Object? writerProfileIcon = freezed,Object? content = null,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(CommunityChatNoticeEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,writerId: null == writerId ? _self.writerId : writerId // ignore: cast_nullable_to_non_nullable
as int,writerNickname: null == writerNickname ? _self.writerNickname : writerNickname // ignore: cast_nullable_to_non_nullable
as String,writerProfileIcon: freezed == writerProfileIcon ? _self.writerProfileIcon : writerProfileIcon // ignore: cast_nullable_to_non_nullable
as int?,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [CommunityChatNoticeEntity].
extension CommunityChatNoticeEntityPatterns on CommunityChatNoticeEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CommunityChatNoticeEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CommunityChatNoticeEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CommunityChatNoticeEntity value)  $default,){
final _that = this;
switch (_that) {
case _CommunityChatNoticeEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CommunityChatNoticeEntity value)?  $default,){
final _that = this;
switch (_that) {
case _CommunityChatNoticeEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int writerId,  String writerNickname,  int? writerProfileIcon,  String content,  DateTime createdAt,  DateTime updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CommunityChatNoticeEntity() when $default != null:
return $default(_that.id,_that.writerId,_that.writerNickname,_that.writerProfileIcon,_that.content,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int writerId,  String writerNickname,  int? writerProfileIcon,  String content,  DateTime createdAt,  DateTime updatedAt)  $default,) {final _that = this;
switch (_that) {
case _CommunityChatNoticeEntity():
return $default(_that.id,_that.writerId,_that.writerNickname,_that.writerProfileIcon,_that.content,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int writerId,  String writerNickname,  int? writerProfileIcon,  String content,  DateTime createdAt,  DateTime updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _CommunityChatNoticeEntity() when $default != null:
return $default(_that.id,_that.writerId,_that.writerNickname,_that.writerProfileIcon,_that.content,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc


class _CommunityChatNoticeEntity implements CommunityChatNoticeEntity {
  const _CommunityChatNoticeEntity({required this.id, required this.writerId, required this.writerNickname, required this.writerProfileIcon, required this.content, required this.createdAt, required this.updatedAt});
  

@override final  int id;
@override final  int writerId;
/// 등록 시점이 아니라 **조회 시점의 현재 닉네임**이다(멤버 목록과 같은 규칙).
@override final  String writerNickname;
@override final  int? writerProfileIcon;
@override final  String content;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;

/// Create a copy of CommunityChatNoticeEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CommunityChatNoticeEntityCopyWith<_CommunityChatNoticeEntity> get copyWith => __$CommunityChatNoticeEntityCopyWithImpl<_CommunityChatNoticeEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CommunityChatNoticeEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.writerId, writerId) || other.writerId == writerId)&&(identical(other.writerNickname, writerNickname) || other.writerNickname == writerNickname)&&(identical(other.writerProfileIcon, writerProfileIcon) || other.writerProfileIcon == writerProfileIcon)&&(identical(other.content, content) || other.content == content)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,writerId,writerNickname,writerProfileIcon,content,createdAt,updatedAt);
}

@override
String toString() {
    return 'CommunityChatNoticeEntity(id: $id, writerId: $writerId, writerNickname: $writerNickname, writerProfileIcon: $writerProfileIcon, content: $content, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$CommunityChatNoticeEntityCopyWith<$Res> implements $CommunityChatNoticeEntityCopyWith<$Res> {
  factory _$CommunityChatNoticeEntityCopyWith(_CommunityChatNoticeEntity value, $Res Function(_CommunityChatNoticeEntity) _then) = __$CommunityChatNoticeEntityCopyWithImpl;
@override @useResult
$Res call({
 int id, int writerId, String writerNickname, int? writerProfileIcon, String content, DateTime createdAt, DateTime updatedAt
});




}
/// @nodoc
class __$CommunityChatNoticeEntityCopyWithImpl<$Res>
    implements _$CommunityChatNoticeEntityCopyWith<$Res> {
  __$CommunityChatNoticeEntityCopyWithImpl(this._self, this._then);

  final _CommunityChatNoticeEntity _self;
  final $Res Function(_CommunityChatNoticeEntity) _then;

/// Create a copy of CommunityChatNoticeEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? writerId = null,Object? writerNickname = null,Object? writerProfileIcon = freezed,Object? content = null,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(_CommunityChatNoticeEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,writerId: null == writerId ? _self.writerId : writerId // ignore: cast_nullable_to_non_nullable
as int,writerNickname: null == writerNickname ? _self.writerNickname : writerNickname // ignore: cast_nullable_to_non_nullable
as String,writerProfileIcon: freezed == writerProfileIcon ? _self.writerProfileIcon : writerProfileIcon // ignore: cast_nullable_to_non_nullable
as int?,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
