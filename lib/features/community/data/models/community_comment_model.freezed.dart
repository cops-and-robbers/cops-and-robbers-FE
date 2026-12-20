// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'community_comment_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CommunityCommentResponseModel {

 int get id;/// 부모 댓글 id. 1depth 댓글이면 null.
 int? get parentId; int? get writerId; String? get writerNickname; int? get writerProfileIcon; String? get content;/// 삭제 여부. true면 답글이 남아 자리만 지킨 댓글이다.
 bool get deleted; DateTime get createdAt; DateTime? get updatedAt;/// 이 댓글에 달리는 답글 알림 수신 여부 (BE #182, v2.26.0). 내가 쓴 댓글에만
/// 의미가 있다. 계약에 required가 없어 서버 기본값과 같은 true로 채운다.
 bool get replyNotificationsEnabled;/// 답글 목록. 댓글은 2depth 고정이라 답글의 이 값은 항상 비어 있다.
 List<CommunityCommentResponseModel> get replies;
/// Create a copy of CommunityCommentResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommunityCommentResponseModelCopyWith<CommunityCommentResponseModel> get copyWith => _$CommunityCommentResponseModelCopyWithImpl<CommunityCommentResponseModel>(this as CommunityCommentResponseModel, _$identity);

  /// Serializes this CommunityCommentResponseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CommunityCommentResponseModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CommunityCommentResponseModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.parentId, _this.parentId) || other.parentId == _this.parentId)&&(identical(other.writerId, _this.writerId) || other.writerId == _this.writerId)&&(identical(other.writerNickname, _this.writerNickname) || other.writerNickname == _this.writerNickname)&&(identical(other.writerProfileIcon, _this.writerProfileIcon) || other.writerProfileIcon == _this.writerProfileIcon)&&(identical(other.content, _this.content) || other.content == _this.content)&&(identical(other.deleted, _this.deleted) || other.deleted == _this.deleted)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.replyNotificationsEnabled, _this.replyNotificationsEnabled) || other.replyNotificationsEnabled == _this.replyNotificationsEnabled)&&const DeepCollectionEquality().equals(other.replies, _this.replies));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CommunityCommentResponseModel;
  return Object.hash(runtimeType,_this.id,_this.parentId,_this.writerId,_this.writerNickname,_this.writerProfileIcon,_this.content,_this.deleted,_this.createdAt,_this.updatedAt,_this.replyNotificationsEnabled,const DeepCollectionEquality().hash(_this.replies));
}

@override
String toString() {
  final _this = this as CommunityCommentResponseModel;
  return 'CommunityCommentResponseModel(id: ${_this.id}, parentId: ${_this.parentId}, writerId: ${_this.writerId}, writerNickname: ${_this.writerNickname}, writerProfileIcon: ${_this.writerProfileIcon}, content: ${_this.content}, deleted: ${_this.deleted}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, replyNotificationsEnabled: ${_this.replyNotificationsEnabled}, replies: ${_this.replies})';
}


}

/// @nodoc
abstract mixin class $CommunityCommentResponseModelCopyWith<$Res>  {
  factory $CommunityCommentResponseModelCopyWith(CommunityCommentResponseModel value, $Res Function(CommunityCommentResponseModel) _then) = _$CommunityCommentResponseModelCopyWithImpl;
@useResult
$Res call({
 int id, int? parentId, int? writerId, String? writerNickname, int? writerProfileIcon, String? content, bool deleted, DateTime createdAt, DateTime? updatedAt, bool replyNotificationsEnabled, List<CommunityCommentResponseModel> replies
});




}
/// @nodoc
class _$CommunityCommentResponseModelCopyWithImpl<$Res>
    implements $CommunityCommentResponseModelCopyWith<$Res> {
  _$CommunityCommentResponseModelCopyWithImpl(this._self, this._then);

  final CommunityCommentResponseModel _self;
  final $Res Function(CommunityCommentResponseModel) _then;

/// Create a copy of CommunityCommentResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? parentId = freezed,Object? writerId = freezed,Object? writerNickname = freezed,Object? writerProfileIcon = freezed,Object? content = freezed,Object? deleted = null,Object? createdAt = null,Object? updatedAt = freezed,Object? replyNotificationsEnabled = null,Object? replies = null,}) {
  return _then(CommunityCommentResponseModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,parentId: freezed == parentId ? _self.parentId : parentId // ignore: cast_nullable_to_non_nullable
as int?,writerId: freezed == writerId ? _self.writerId : writerId // ignore: cast_nullable_to_non_nullable
as int?,writerNickname: freezed == writerNickname ? _self.writerNickname : writerNickname // ignore: cast_nullable_to_non_nullable
as String?,writerProfileIcon: freezed == writerProfileIcon ? _self.writerProfileIcon : writerProfileIcon // ignore: cast_nullable_to_non_nullable
as int?,content: freezed == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String?,deleted: null == deleted ? _self.deleted : deleted // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,replyNotificationsEnabled: null == replyNotificationsEnabled ? _self.replyNotificationsEnabled : replyNotificationsEnabled // ignore: cast_nullable_to_non_nullable
as bool,replies: null == replies ? _self.replies : replies // ignore: cast_nullable_to_non_nullable
as List<CommunityCommentResponseModel>,
  ));
}

}


/// Adds pattern-matching-related methods to [CommunityCommentResponseModel].
extension CommunityCommentResponseModelPatterns on CommunityCommentResponseModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CommunityCommentResponseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CommunityCommentResponseModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CommunityCommentResponseModel value)  $default,){
final _that = this;
switch (_that) {
case _CommunityCommentResponseModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CommunityCommentResponseModel value)?  $default,){
final _that = this;
switch (_that) {
case _CommunityCommentResponseModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int? parentId,  int? writerId,  String? writerNickname,  int? writerProfileIcon,  String? content,  bool deleted,  DateTime createdAt,  DateTime? updatedAt,  bool replyNotificationsEnabled,  List<CommunityCommentResponseModel> replies)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CommunityCommentResponseModel() when $default != null:
return $default(_that.id,_that.parentId,_that.writerId,_that.writerNickname,_that.writerProfileIcon,_that.content,_that.deleted,_that.createdAt,_that.updatedAt,_that.replyNotificationsEnabled,_that.replies);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int? parentId,  int? writerId,  String? writerNickname,  int? writerProfileIcon,  String? content,  bool deleted,  DateTime createdAt,  DateTime? updatedAt,  bool replyNotificationsEnabled,  List<CommunityCommentResponseModel> replies)  $default,) {final _that = this;
switch (_that) {
case _CommunityCommentResponseModel():
return $default(_that.id,_that.parentId,_that.writerId,_that.writerNickname,_that.writerProfileIcon,_that.content,_that.deleted,_that.createdAt,_that.updatedAt,_that.replyNotificationsEnabled,_that.replies);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int? parentId,  int? writerId,  String? writerNickname,  int? writerProfileIcon,  String? content,  bool deleted,  DateTime createdAt,  DateTime? updatedAt,  bool replyNotificationsEnabled,  List<CommunityCommentResponseModel> replies)?  $default,) {final _that = this;
switch (_that) {
case _CommunityCommentResponseModel() when $default != null:
return $default(_that.id,_that.parentId,_that.writerId,_that.writerNickname,_that.writerProfileIcon,_that.content,_that.deleted,_that.createdAt,_that.updatedAt,_that.replyNotificationsEnabled,_that.replies);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CommunityCommentResponseModel implements CommunityCommentResponseModel {
  const _CommunityCommentResponseModel({required this.id, this.parentId, this.writerId, this.writerNickname, this.writerProfileIcon, this.content, this.deleted = false, required this.createdAt, this.updatedAt, this.replyNotificationsEnabled = true,  List<CommunityCommentResponseModel> replies = const <CommunityCommentResponseModel>[]}): _replies = replies;
  factory _CommunityCommentResponseModel.fromJson(Map<String, dynamic> json) => _$CommunityCommentResponseModelFromJson(json);

@override final  int id;
/// 부모 댓글 id. 1depth 댓글이면 null.
@override final  int? parentId;
@override final  int? writerId;
@override final  String? writerNickname;
@override final  int? writerProfileIcon;
@override final  String? content;
/// 삭제 여부. true면 답글이 남아 자리만 지킨 댓글이다.
@override@JsonKey() final  bool deleted;
@override final  DateTime createdAt;
@override final  DateTime? updatedAt;
/// 이 댓글에 달리는 답글 알림 수신 여부 (BE #182, v2.26.0). 내가 쓴 댓글에만
/// 의미가 있다. 계약에 required가 없어 서버 기본값과 같은 true로 채운다.
@override@JsonKey() final  bool replyNotificationsEnabled;
/// 답글 목록. 댓글은 2depth 고정이라 답글의 이 값은 항상 비어 있다.
 final  List<CommunityCommentResponseModel> _replies;
/// 답글 목록. 댓글은 2depth 고정이라 답글의 이 값은 항상 비어 있다.
@override@JsonKey() List<CommunityCommentResponseModel> get replies {
  if (_replies is EqualUnmodifiableListView) return _replies;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_replies);
}


/// Create a copy of CommunityCommentResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CommunityCommentResponseModelCopyWith<_CommunityCommentResponseModel> get copyWith => __$CommunityCommentResponseModelCopyWithImpl<_CommunityCommentResponseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CommunityCommentResponseModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CommunityCommentResponseModel&&(identical(other.id, id) || other.id == id)&&(identical(other.parentId, parentId) || other.parentId == parentId)&&(identical(other.writerId, writerId) || other.writerId == writerId)&&(identical(other.writerNickname, writerNickname) || other.writerNickname == writerNickname)&&(identical(other.writerProfileIcon, writerProfileIcon) || other.writerProfileIcon == writerProfileIcon)&&(identical(other.content, content) || other.content == content)&&(identical(other.deleted, deleted) || other.deleted == deleted)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.replyNotificationsEnabled, replyNotificationsEnabled) || other.replyNotificationsEnabled == replyNotificationsEnabled)&&const DeepCollectionEquality().equals(other.replies, _replies));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,parentId,writerId,writerNickname,writerProfileIcon,content,deleted,createdAt,updatedAt,replyNotificationsEnabled,const DeepCollectionEquality().hash(_replies));
}

@override
String toString() {
    return 'CommunityCommentResponseModel(id: $id, parentId: $parentId, writerId: $writerId, writerNickname: $writerNickname, writerProfileIcon: $writerProfileIcon, content: $content, deleted: $deleted, createdAt: $createdAt, updatedAt: $updatedAt, replyNotificationsEnabled: $replyNotificationsEnabled, replies: $replies)';
}


}

/// @nodoc
abstract mixin class _$CommunityCommentResponseModelCopyWith<$Res> implements $CommunityCommentResponseModelCopyWith<$Res> {
  factory _$CommunityCommentResponseModelCopyWith(_CommunityCommentResponseModel value, $Res Function(_CommunityCommentResponseModel) _then) = __$CommunityCommentResponseModelCopyWithImpl;
@override @useResult
$Res call({
 int id, int? parentId, int? writerId, String? writerNickname, int? writerProfileIcon, String? content, bool deleted, DateTime createdAt, DateTime? updatedAt, bool replyNotificationsEnabled, List<CommunityCommentResponseModel> replies
});




}
/// @nodoc
class __$CommunityCommentResponseModelCopyWithImpl<$Res>
    implements _$CommunityCommentResponseModelCopyWith<$Res> {
  __$CommunityCommentResponseModelCopyWithImpl(this._self, this._then);

  final _CommunityCommentResponseModel _self;
  final $Res Function(_CommunityCommentResponseModel) _then;

/// Create a copy of CommunityCommentResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? parentId = freezed,Object? writerId = freezed,Object? writerNickname = freezed,Object? writerProfileIcon = freezed,Object? content = freezed,Object? deleted = null,Object? createdAt = null,Object? updatedAt = freezed,Object? replyNotificationsEnabled = null,Object? replies = null,}) {
  return _then(_CommunityCommentResponseModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,parentId: freezed == parentId ? _self.parentId : parentId // ignore: cast_nullable_to_non_nullable
as int?,writerId: freezed == writerId ? _self.writerId : writerId // ignore: cast_nullable_to_non_nullable
as int?,writerNickname: freezed == writerNickname ? _self.writerNickname : writerNickname // ignore: cast_nullable_to_non_nullable
as String?,writerProfileIcon: freezed == writerProfileIcon ? _self.writerProfileIcon : writerProfileIcon // ignore: cast_nullable_to_non_nullable
as int?,content: freezed == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String?,deleted: null == deleted ? _self.deleted : deleted // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,replyNotificationsEnabled: null == replyNotificationsEnabled ? _self.replyNotificationsEnabled : replyNotificationsEnabled // ignore: cast_nullable_to_non_nullable
as bool,replies: null == replies ? _self._replies : replies // ignore: cast_nullable_to_non_nullable
as List<CommunityCommentResponseModel>,
  ));
}


}


/// @nodoc
mixin _$CommunityCommentListResponseModel {

/// 1depth 댓글 목록 (오래된 순). 각 댓글의 답글은 `replies`에 모두 담긴다.
 List<CommunityCommentResponseModel> get content;/// 다음 페이지 커서. 마지막 페이지면 null.
 int? get nextCursor; bool get hasNext;
/// Create a copy of CommunityCommentListResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommunityCommentListResponseModelCopyWith<CommunityCommentListResponseModel> get copyWith => _$CommunityCommentListResponseModelCopyWithImpl<CommunityCommentListResponseModel>(this as CommunityCommentListResponseModel, _$identity);

  /// Serializes this CommunityCommentListResponseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CommunityCommentListResponseModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CommunityCommentListResponseModel&&const DeepCollectionEquality().equals(other.content, _this.content)&&(identical(other.nextCursor, _this.nextCursor) || other.nextCursor == _this.nextCursor)&&(identical(other.hasNext, _this.hasNext) || other.hasNext == _this.hasNext));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CommunityCommentListResponseModel;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.content),_this.nextCursor,_this.hasNext);
}

@override
String toString() {
  final _this = this as CommunityCommentListResponseModel;
  return 'CommunityCommentListResponseModel(content: ${_this.content}, nextCursor: ${_this.nextCursor}, hasNext: ${_this.hasNext})';
}


}

/// @nodoc
abstract mixin class $CommunityCommentListResponseModelCopyWith<$Res>  {
  factory $CommunityCommentListResponseModelCopyWith(CommunityCommentListResponseModel value, $Res Function(CommunityCommentListResponseModel) _then) = _$CommunityCommentListResponseModelCopyWithImpl;
@useResult
$Res call({
 List<CommunityCommentResponseModel> content, int? nextCursor, bool hasNext
});




}
/// @nodoc
class _$CommunityCommentListResponseModelCopyWithImpl<$Res>
    implements $CommunityCommentListResponseModelCopyWith<$Res> {
  _$CommunityCommentListResponseModelCopyWithImpl(this._self, this._then);

  final CommunityCommentListResponseModel _self;
  final $Res Function(CommunityCommentListResponseModel) _then;

/// Create a copy of CommunityCommentListResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? content = null,Object? nextCursor = freezed,Object? hasNext = null,}) {
  return _then(CommunityCommentListResponseModel(
content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as List<CommunityCommentResponseModel>,nextCursor: freezed == nextCursor ? _self.nextCursor : nextCursor // ignore: cast_nullable_to_non_nullable
as int?,hasNext: null == hasNext ? _self.hasNext : hasNext // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [CommunityCommentListResponseModel].
extension CommunityCommentListResponseModelPatterns on CommunityCommentListResponseModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CommunityCommentListResponseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CommunityCommentListResponseModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CommunityCommentListResponseModel value)  $default,){
final _that = this;
switch (_that) {
case _CommunityCommentListResponseModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CommunityCommentListResponseModel value)?  $default,){
final _that = this;
switch (_that) {
case _CommunityCommentListResponseModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<CommunityCommentResponseModel> content,  int? nextCursor,  bool hasNext)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CommunityCommentListResponseModel() when $default != null:
return $default(_that.content,_that.nextCursor,_that.hasNext);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<CommunityCommentResponseModel> content,  int? nextCursor,  bool hasNext)  $default,) {final _that = this;
switch (_that) {
case _CommunityCommentListResponseModel():
return $default(_that.content,_that.nextCursor,_that.hasNext);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<CommunityCommentResponseModel> content,  int? nextCursor,  bool hasNext)?  $default,) {final _that = this;
switch (_that) {
case _CommunityCommentListResponseModel() when $default != null:
return $default(_that.content,_that.nextCursor,_that.hasNext);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CommunityCommentListResponseModel implements CommunityCommentListResponseModel {
  const _CommunityCommentListResponseModel({ List<CommunityCommentResponseModel> content = const <CommunityCommentResponseModel>[], this.nextCursor, this.hasNext = false}): _content = content;
  factory _CommunityCommentListResponseModel.fromJson(Map<String, dynamic> json) => _$CommunityCommentListResponseModelFromJson(json);

/// 1depth 댓글 목록 (오래된 순). 각 댓글의 답글은 `replies`에 모두 담긴다.
 final  List<CommunityCommentResponseModel> _content;
/// 1depth 댓글 목록 (오래된 순). 각 댓글의 답글은 `replies`에 모두 담긴다.
@override@JsonKey() List<CommunityCommentResponseModel> get content {
  if (_content is EqualUnmodifiableListView) return _content;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_content);
}

/// 다음 페이지 커서. 마지막 페이지면 null.
@override final  int? nextCursor;
@override@JsonKey() final  bool hasNext;

/// Create a copy of CommunityCommentListResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CommunityCommentListResponseModelCopyWith<_CommunityCommentListResponseModel> get copyWith => __$CommunityCommentListResponseModelCopyWithImpl<_CommunityCommentListResponseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CommunityCommentListResponseModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CommunityCommentListResponseModel&&const DeepCollectionEquality().equals(other.content, _content)&&(identical(other.nextCursor, nextCursor) || other.nextCursor == nextCursor)&&(identical(other.hasNext, hasNext) || other.hasNext == hasNext));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_content),nextCursor,hasNext);
}

@override
String toString() {
    return 'CommunityCommentListResponseModel(content: $content, nextCursor: $nextCursor, hasNext: $hasNext)';
}


}

/// @nodoc
abstract mixin class _$CommunityCommentListResponseModelCopyWith<$Res> implements $CommunityCommentListResponseModelCopyWith<$Res> {
  factory _$CommunityCommentListResponseModelCopyWith(_CommunityCommentListResponseModel value, $Res Function(_CommunityCommentListResponseModel) _then) = __$CommunityCommentListResponseModelCopyWithImpl;
@override @useResult
$Res call({
 List<CommunityCommentResponseModel> content, int? nextCursor, bool hasNext
});




}
/// @nodoc
class __$CommunityCommentListResponseModelCopyWithImpl<$Res>
    implements _$CommunityCommentListResponseModelCopyWith<$Res> {
  __$CommunityCommentListResponseModelCopyWithImpl(this._self, this._then);

  final _CommunityCommentListResponseModel _self;
  final $Res Function(_CommunityCommentListResponseModel) _then;

/// Create a copy of CommunityCommentListResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? content = null,Object? nextCursor = freezed,Object? hasNext = null,}) {
  return _then(_CommunityCommentListResponseModel(
content: null == content ? _self._content : content // ignore: cast_nullable_to_non_nullable
as List<CommunityCommentResponseModel>,nextCursor: freezed == nextCursor ? _self.nextCursor : nextCursor // ignore: cast_nullable_to_non_nullable
as int?,hasNext: null == hasNext ? _self.hasNext : hasNext // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$CommunityCommentCreateRequestModel {

 int? get parentId; String get content;
/// Create a copy of CommunityCommentCreateRequestModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommunityCommentCreateRequestModelCopyWith<CommunityCommentCreateRequestModel> get copyWith => _$CommunityCommentCreateRequestModelCopyWithImpl<CommunityCommentCreateRequestModel>(this as CommunityCommentCreateRequestModel, _$identity);

  /// Serializes this CommunityCommentCreateRequestModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CommunityCommentCreateRequestModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CommunityCommentCreateRequestModel&&(identical(other.parentId, _this.parentId) || other.parentId == _this.parentId)&&(identical(other.content, _this.content) || other.content == _this.content));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CommunityCommentCreateRequestModel;
  return Object.hash(runtimeType,_this.parentId,_this.content);
}

@override
String toString() {
  final _this = this as CommunityCommentCreateRequestModel;
  return 'CommunityCommentCreateRequestModel(parentId: ${_this.parentId}, content: ${_this.content})';
}


}

/// @nodoc
abstract mixin class $CommunityCommentCreateRequestModelCopyWith<$Res>  {
  factory $CommunityCommentCreateRequestModelCopyWith(CommunityCommentCreateRequestModel value, $Res Function(CommunityCommentCreateRequestModel) _then) = _$CommunityCommentCreateRequestModelCopyWithImpl;
@useResult
$Res call({
 int? parentId, String content
});




}
/// @nodoc
class _$CommunityCommentCreateRequestModelCopyWithImpl<$Res>
    implements $CommunityCommentCreateRequestModelCopyWith<$Res> {
  _$CommunityCommentCreateRequestModelCopyWithImpl(this._self, this._then);

  final CommunityCommentCreateRequestModel _self;
  final $Res Function(CommunityCommentCreateRequestModel) _then;

/// Create a copy of CommunityCommentCreateRequestModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? parentId = freezed,Object? content = null,}) {
  return _then(CommunityCommentCreateRequestModel(
parentId: freezed == parentId ? _self.parentId : parentId // ignore: cast_nullable_to_non_nullable
as int?,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [CommunityCommentCreateRequestModel].
extension CommunityCommentCreateRequestModelPatterns on CommunityCommentCreateRequestModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CommunityCommentCreateRequestModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CommunityCommentCreateRequestModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CommunityCommentCreateRequestModel value)  $default,){
final _that = this;
switch (_that) {
case _CommunityCommentCreateRequestModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CommunityCommentCreateRequestModel value)?  $default,){
final _that = this;
switch (_that) {
case _CommunityCommentCreateRequestModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? parentId,  String content)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CommunityCommentCreateRequestModel() when $default != null:
return $default(_that.parentId,_that.content);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? parentId,  String content)  $default,) {final _that = this;
switch (_that) {
case _CommunityCommentCreateRequestModel():
return $default(_that.parentId,_that.content);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? parentId,  String content)?  $default,) {final _that = this;
switch (_that) {
case _CommunityCommentCreateRequestModel() when $default != null:
return $default(_that.parentId,_that.content);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CommunityCommentCreateRequestModel implements CommunityCommentCreateRequestModel {
  const _CommunityCommentCreateRequestModel({this.parentId, required this.content});
  factory _CommunityCommentCreateRequestModel.fromJson(Map<String, dynamic> json) => _$CommunityCommentCreateRequestModelFromJson(json);

@override final  int? parentId;
@override final  String content;

/// Create a copy of CommunityCommentCreateRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CommunityCommentCreateRequestModelCopyWith<_CommunityCommentCreateRequestModel> get copyWith => __$CommunityCommentCreateRequestModelCopyWithImpl<_CommunityCommentCreateRequestModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CommunityCommentCreateRequestModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CommunityCommentCreateRequestModel&&(identical(other.parentId, parentId) || other.parentId == parentId)&&(identical(other.content, content) || other.content == content));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,parentId,content);
}

@override
String toString() {
    return 'CommunityCommentCreateRequestModel(parentId: $parentId, content: $content)';
}


}

/// @nodoc
abstract mixin class _$CommunityCommentCreateRequestModelCopyWith<$Res> implements $CommunityCommentCreateRequestModelCopyWith<$Res> {
  factory _$CommunityCommentCreateRequestModelCopyWith(_CommunityCommentCreateRequestModel value, $Res Function(_CommunityCommentCreateRequestModel) _then) = __$CommunityCommentCreateRequestModelCopyWithImpl;
@override @useResult
$Res call({
 int? parentId, String content
});




}
/// @nodoc
class __$CommunityCommentCreateRequestModelCopyWithImpl<$Res>
    implements _$CommunityCommentCreateRequestModelCopyWith<$Res> {
  __$CommunityCommentCreateRequestModelCopyWithImpl(this._self, this._then);

  final _CommunityCommentCreateRequestModel _self;
  final $Res Function(_CommunityCommentCreateRequestModel) _then;

/// Create a copy of CommunityCommentCreateRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? parentId = freezed,Object? content = null,}) {
  return _then(_CommunityCommentCreateRequestModel(
parentId: freezed == parentId ? _self.parentId : parentId // ignore: cast_nullable_to_non_nullable
as int?,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$CommunityCommentNotificationRequestModel {

 bool get replyNotificationsEnabled;
/// Create a copy of CommunityCommentNotificationRequestModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommunityCommentNotificationRequestModelCopyWith<CommunityCommentNotificationRequestModel> get copyWith => _$CommunityCommentNotificationRequestModelCopyWithImpl<CommunityCommentNotificationRequestModel>(this as CommunityCommentNotificationRequestModel, _$identity);

  /// Serializes this CommunityCommentNotificationRequestModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CommunityCommentNotificationRequestModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CommunityCommentNotificationRequestModel&&(identical(other.replyNotificationsEnabled, _this.replyNotificationsEnabled) || other.replyNotificationsEnabled == _this.replyNotificationsEnabled));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CommunityCommentNotificationRequestModel;
  return Object.hash(runtimeType,_this.replyNotificationsEnabled);
}

@override
String toString() {
  final _this = this as CommunityCommentNotificationRequestModel;
  return 'CommunityCommentNotificationRequestModel(replyNotificationsEnabled: ${_this.replyNotificationsEnabled})';
}


}

/// @nodoc
abstract mixin class $CommunityCommentNotificationRequestModelCopyWith<$Res>  {
  factory $CommunityCommentNotificationRequestModelCopyWith(CommunityCommentNotificationRequestModel value, $Res Function(CommunityCommentNotificationRequestModel) _then) = _$CommunityCommentNotificationRequestModelCopyWithImpl;
@useResult
$Res call({
 bool replyNotificationsEnabled
});




}
/// @nodoc
class _$CommunityCommentNotificationRequestModelCopyWithImpl<$Res>
    implements $CommunityCommentNotificationRequestModelCopyWith<$Res> {
  _$CommunityCommentNotificationRequestModelCopyWithImpl(this._self, this._then);

  final CommunityCommentNotificationRequestModel _self;
  final $Res Function(CommunityCommentNotificationRequestModel) _then;

/// Create a copy of CommunityCommentNotificationRequestModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? replyNotificationsEnabled = null,}) {
  return _then(CommunityCommentNotificationRequestModel(
replyNotificationsEnabled: null == replyNotificationsEnabled ? _self.replyNotificationsEnabled : replyNotificationsEnabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [CommunityCommentNotificationRequestModel].
extension CommunityCommentNotificationRequestModelPatterns on CommunityCommentNotificationRequestModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CommunityCommentNotificationRequestModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CommunityCommentNotificationRequestModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CommunityCommentNotificationRequestModel value)  $default,){
final _that = this;
switch (_that) {
case _CommunityCommentNotificationRequestModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CommunityCommentNotificationRequestModel value)?  $default,){
final _that = this;
switch (_that) {
case _CommunityCommentNotificationRequestModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool replyNotificationsEnabled)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CommunityCommentNotificationRequestModel() when $default != null:
return $default(_that.replyNotificationsEnabled);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool replyNotificationsEnabled)  $default,) {final _that = this;
switch (_that) {
case _CommunityCommentNotificationRequestModel():
return $default(_that.replyNotificationsEnabled);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool replyNotificationsEnabled)?  $default,) {final _that = this;
switch (_that) {
case _CommunityCommentNotificationRequestModel() when $default != null:
return $default(_that.replyNotificationsEnabled);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CommunityCommentNotificationRequestModel implements CommunityCommentNotificationRequestModel {
  const _CommunityCommentNotificationRequestModel({required this.replyNotificationsEnabled});
  factory _CommunityCommentNotificationRequestModel.fromJson(Map<String, dynamic> json) => _$CommunityCommentNotificationRequestModelFromJson(json);

@override final  bool replyNotificationsEnabled;

/// Create a copy of CommunityCommentNotificationRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CommunityCommentNotificationRequestModelCopyWith<_CommunityCommentNotificationRequestModel> get copyWith => __$CommunityCommentNotificationRequestModelCopyWithImpl<_CommunityCommentNotificationRequestModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CommunityCommentNotificationRequestModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CommunityCommentNotificationRequestModel&&(identical(other.replyNotificationsEnabled, replyNotificationsEnabled) || other.replyNotificationsEnabled == replyNotificationsEnabled));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,replyNotificationsEnabled);
}

@override
String toString() {
    return 'CommunityCommentNotificationRequestModel(replyNotificationsEnabled: $replyNotificationsEnabled)';
}


}

/// @nodoc
abstract mixin class _$CommunityCommentNotificationRequestModelCopyWith<$Res> implements $CommunityCommentNotificationRequestModelCopyWith<$Res> {
  factory _$CommunityCommentNotificationRequestModelCopyWith(_CommunityCommentNotificationRequestModel value, $Res Function(_CommunityCommentNotificationRequestModel) _then) = __$CommunityCommentNotificationRequestModelCopyWithImpl;
@override @useResult
$Res call({
 bool replyNotificationsEnabled
});




}
/// @nodoc
class __$CommunityCommentNotificationRequestModelCopyWithImpl<$Res>
    implements _$CommunityCommentNotificationRequestModelCopyWith<$Res> {
  __$CommunityCommentNotificationRequestModelCopyWithImpl(this._self, this._then);

  final _CommunityCommentNotificationRequestModel _self;
  final $Res Function(_CommunityCommentNotificationRequestModel) _then;

/// Create a copy of CommunityCommentNotificationRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? replyNotificationsEnabled = null,}) {
  return _then(_CommunityCommentNotificationRequestModel(
replyNotificationsEnabled: null == replyNotificationsEnabled ? _self.replyNotificationsEnabled : replyNotificationsEnabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
