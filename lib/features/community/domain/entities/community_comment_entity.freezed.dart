// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'community_comment_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CommunityCommentEntity {

 int get id;/// 부모 댓글 id. 1depth 댓글이면 null.
 int? get parentId; int? get writerId; String? get writerNickname; int? get writerProfileIconId; String? get content;/// 삭제되어 자리만 남은 댓글인지.
 bool get deleted;/// 내 댓글에 답글이 달릴 때 알림을 받을지. 남의 댓글에서는 의미가 없다 —
/// 화면은 내 1depth 댓글의 메뉴에서만 이 값을 쓴다.
 bool get replyNotificationsEnabled; DateTime get createdAt; List<CommunityCommentEntity> get replies;
/// Create a copy of CommunityCommentEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommunityCommentEntityCopyWith<CommunityCommentEntity> get copyWith => _$CommunityCommentEntityCopyWithImpl<CommunityCommentEntity>(this as CommunityCommentEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CommunityCommentEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CommunityCommentEntity&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.parentId, _this.parentId) || other.parentId == _this.parentId)&&(identical(other.writerId, _this.writerId) || other.writerId == _this.writerId)&&(identical(other.writerNickname, _this.writerNickname) || other.writerNickname == _this.writerNickname)&&(identical(other.writerProfileIconId, _this.writerProfileIconId) || other.writerProfileIconId == _this.writerProfileIconId)&&(identical(other.content, _this.content) || other.content == _this.content)&&(identical(other.deleted, _this.deleted) || other.deleted == _this.deleted)&&(identical(other.replyNotificationsEnabled, _this.replyNotificationsEnabled) || other.replyNotificationsEnabled == _this.replyNotificationsEnabled)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&const DeepCollectionEquality().equals(other.replies, _this.replies));
}


@override
int get hashCode {
  final _this = this as CommunityCommentEntity;
  return Object.hash(runtimeType,_this.id,_this.parentId,_this.writerId,_this.writerNickname,_this.writerProfileIconId,_this.content,_this.deleted,_this.replyNotificationsEnabled,_this.createdAt,const DeepCollectionEquality().hash(_this.replies));
}

@override
String toString() {
  final _this = this as CommunityCommentEntity;
  return 'CommunityCommentEntity(id: ${_this.id}, parentId: ${_this.parentId}, writerId: ${_this.writerId}, writerNickname: ${_this.writerNickname}, writerProfileIconId: ${_this.writerProfileIconId}, content: ${_this.content}, deleted: ${_this.deleted}, replyNotificationsEnabled: ${_this.replyNotificationsEnabled}, createdAt: ${_this.createdAt}, replies: ${_this.replies})';
}


}

/// @nodoc
abstract mixin class $CommunityCommentEntityCopyWith<$Res>  {
  factory $CommunityCommentEntityCopyWith(CommunityCommentEntity value, $Res Function(CommunityCommentEntity) _then) = _$CommunityCommentEntityCopyWithImpl;
@useResult
$Res call({
 int id, int? parentId, int? writerId, String? writerNickname, int? writerProfileIconId, String? content, bool deleted, bool replyNotificationsEnabled, DateTime createdAt, List<CommunityCommentEntity> replies
});




}
/// @nodoc
class _$CommunityCommentEntityCopyWithImpl<$Res>
    implements $CommunityCommentEntityCopyWith<$Res> {
  _$CommunityCommentEntityCopyWithImpl(this._self, this._then);

  final CommunityCommentEntity _self;
  final $Res Function(CommunityCommentEntity) _then;

/// Create a copy of CommunityCommentEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? parentId = freezed,Object? writerId = freezed,Object? writerNickname = freezed,Object? writerProfileIconId = freezed,Object? content = freezed,Object? deleted = null,Object? replyNotificationsEnabled = null,Object? createdAt = null,Object? replies = null,}) {
  return _then(CommunityCommentEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,parentId: freezed == parentId ? _self.parentId : parentId // ignore: cast_nullable_to_non_nullable
as int?,writerId: freezed == writerId ? _self.writerId : writerId // ignore: cast_nullable_to_non_nullable
as int?,writerNickname: freezed == writerNickname ? _self.writerNickname : writerNickname // ignore: cast_nullable_to_non_nullable
as String?,writerProfileIconId: freezed == writerProfileIconId ? _self.writerProfileIconId : writerProfileIconId // ignore: cast_nullable_to_non_nullable
as int?,content: freezed == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String?,deleted: null == deleted ? _self.deleted : deleted // ignore: cast_nullable_to_non_nullable
as bool,replyNotificationsEnabled: null == replyNotificationsEnabled ? _self.replyNotificationsEnabled : replyNotificationsEnabled // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,replies: null == replies ? _self.replies : replies // ignore: cast_nullable_to_non_nullable
as List<CommunityCommentEntity>,
  ));
}

}


/// Adds pattern-matching-related methods to [CommunityCommentEntity].
extension CommunityCommentEntityPatterns on CommunityCommentEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CommunityCommentEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CommunityCommentEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CommunityCommentEntity value)  $default,){
final _that = this;
switch (_that) {
case _CommunityCommentEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CommunityCommentEntity value)?  $default,){
final _that = this;
switch (_that) {
case _CommunityCommentEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int? parentId,  int? writerId,  String? writerNickname,  int? writerProfileIconId,  String? content,  bool deleted,  bool replyNotificationsEnabled,  DateTime createdAt,  List<CommunityCommentEntity> replies)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CommunityCommentEntity() when $default != null:
return $default(_that.id,_that.parentId,_that.writerId,_that.writerNickname,_that.writerProfileIconId,_that.content,_that.deleted,_that.replyNotificationsEnabled,_that.createdAt,_that.replies);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int? parentId,  int? writerId,  String? writerNickname,  int? writerProfileIconId,  String? content,  bool deleted,  bool replyNotificationsEnabled,  DateTime createdAt,  List<CommunityCommentEntity> replies)  $default,) {final _that = this;
switch (_that) {
case _CommunityCommentEntity():
return $default(_that.id,_that.parentId,_that.writerId,_that.writerNickname,_that.writerProfileIconId,_that.content,_that.deleted,_that.replyNotificationsEnabled,_that.createdAt,_that.replies);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int? parentId,  int? writerId,  String? writerNickname,  int? writerProfileIconId,  String? content,  bool deleted,  bool replyNotificationsEnabled,  DateTime createdAt,  List<CommunityCommentEntity> replies)?  $default,) {final _that = this;
switch (_that) {
case _CommunityCommentEntity() when $default != null:
return $default(_that.id,_that.parentId,_that.writerId,_that.writerNickname,_that.writerProfileIconId,_that.content,_that.deleted,_that.replyNotificationsEnabled,_that.createdAt,_that.replies);case _:
  return null;

}
}

}

/// @nodoc


class _CommunityCommentEntity implements CommunityCommentEntity {
  const _CommunityCommentEntity({required this.id, this.parentId, this.writerId, this.writerNickname, this.writerProfileIconId, this.content, this.deleted = false, this.replyNotificationsEnabled = true, required this.createdAt,  List<CommunityCommentEntity> replies = const []}): _replies = replies;
  

@override final  int id;
/// 부모 댓글 id. 1depth 댓글이면 null.
@override final  int? parentId;
@override final  int? writerId;
@override final  String? writerNickname;
@override final  int? writerProfileIconId;
@override final  String? content;
/// 삭제되어 자리만 남은 댓글인지.
@override@JsonKey() final  bool deleted;
/// 내 댓글에 답글이 달릴 때 알림을 받을지. 남의 댓글에서는 의미가 없다 —
/// 화면은 내 1depth 댓글의 메뉴에서만 이 값을 쓴다.
@override@JsonKey() final  bool replyNotificationsEnabled;
@override final  DateTime createdAt;
 final  List<CommunityCommentEntity> _replies;
@override@JsonKey() List<CommunityCommentEntity> get replies {
  if (_replies is EqualUnmodifiableListView) return _replies;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_replies);
}


/// Create a copy of CommunityCommentEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CommunityCommentEntityCopyWith<_CommunityCommentEntity> get copyWith => __$CommunityCommentEntityCopyWithImpl<_CommunityCommentEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CommunityCommentEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.parentId, parentId) || other.parentId == parentId)&&(identical(other.writerId, writerId) || other.writerId == writerId)&&(identical(other.writerNickname, writerNickname) || other.writerNickname == writerNickname)&&(identical(other.writerProfileIconId, writerProfileIconId) || other.writerProfileIconId == writerProfileIconId)&&(identical(other.content, content) || other.content == content)&&(identical(other.deleted, deleted) || other.deleted == deleted)&&(identical(other.replyNotificationsEnabled, replyNotificationsEnabled) || other.replyNotificationsEnabled == replyNotificationsEnabled)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&const DeepCollectionEquality().equals(other.replies, _replies));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,parentId,writerId,writerNickname,writerProfileIconId,content,deleted,replyNotificationsEnabled,createdAt,const DeepCollectionEquality().hash(_replies));
}

@override
String toString() {
    return 'CommunityCommentEntity(id: $id, parentId: $parentId, writerId: $writerId, writerNickname: $writerNickname, writerProfileIconId: $writerProfileIconId, content: $content, deleted: $deleted, replyNotificationsEnabled: $replyNotificationsEnabled, createdAt: $createdAt, replies: $replies)';
}


}

/// @nodoc
abstract mixin class _$CommunityCommentEntityCopyWith<$Res> implements $CommunityCommentEntityCopyWith<$Res> {
  factory _$CommunityCommentEntityCopyWith(_CommunityCommentEntity value, $Res Function(_CommunityCommentEntity) _then) = __$CommunityCommentEntityCopyWithImpl;
@override @useResult
$Res call({
 int id, int? parentId, int? writerId, String? writerNickname, int? writerProfileIconId, String? content, bool deleted, bool replyNotificationsEnabled, DateTime createdAt, List<CommunityCommentEntity> replies
});




}
/// @nodoc
class __$CommunityCommentEntityCopyWithImpl<$Res>
    implements _$CommunityCommentEntityCopyWith<$Res> {
  __$CommunityCommentEntityCopyWithImpl(this._self, this._then);

  final _CommunityCommentEntity _self;
  final $Res Function(_CommunityCommentEntity) _then;

/// Create a copy of CommunityCommentEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? parentId = freezed,Object? writerId = freezed,Object? writerNickname = freezed,Object? writerProfileIconId = freezed,Object? content = freezed,Object? deleted = null,Object? replyNotificationsEnabled = null,Object? createdAt = null,Object? replies = null,}) {
  return _then(_CommunityCommentEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,parentId: freezed == parentId ? _self.parentId : parentId // ignore: cast_nullable_to_non_nullable
as int?,writerId: freezed == writerId ? _self.writerId : writerId // ignore: cast_nullable_to_non_nullable
as int?,writerNickname: freezed == writerNickname ? _self.writerNickname : writerNickname // ignore: cast_nullable_to_non_nullable
as String?,writerProfileIconId: freezed == writerProfileIconId ? _self.writerProfileIconId : writerProfileIconId // ignore: cast_nullable_to_non_nullable
as int?,content: freezed == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String?,deleted: null == deleted ? _self.deleted : deleted // ignore: cast_nullable_to_non_nullable
as bool,replyNotificationsEnabled: null == replyNotificationsEnabled ? _self.replyNotificationsEnabled : replyNotificationsEnabled // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,replies: null == replies ? _self._replies : replies // ignore: cast_nullable_to_non_nullable
as List<CommunityCommentEntity>,
  ));
}


}

// dart format on
