// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'community_notification_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CommunityNotificationEntity {

 int get id; CommunityNotificationType get type; int get communityPostId; String get postTitle; String get content; bool get read; DateTime get createdAt;
/// Create a copy of CommunityNotificationEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommunityNotificationEntityCopyWith<CommunityNotificationEntity> get copyWith => _$CommunityNotificationEntityCopyWithImpl<CommunityNotificationEntity>(this as CommunityNotificationEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CommunityNotificationEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CommunityNotificationEntity&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.communityPostId, _this.communityPostId) || other.communityPostId == _this.communityPostId)&&(identical(other.postTitle, _this.postTitle) || other.postTitle == _this.postTitle)&&(identical(other.content, _this.content) || other.content == _this.content)&&(identical(other.read, _this.read) || other.read == _this.read)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}


@override
int get hashCode {
  final _this = this as CommunityNotificationEntity;
  return Object.hash(runtimeType,_this.id,_this.type,_this.communityPostId,_this.postTitle,_this.content,_this.read,_this.createdAt);
}

@override
String toString() {
  final _this = this as CommunityNotificationEntity;
  return 'CommunityNotificationEntity(id: ${_this.id}, type: ${_this.type}, communityPostId: ${_this.communityPostId}, postTitle: ${_this.postTitle}, content: ${_this.content}, read: ${_this.read}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $CommunityNotificationEntityCopyWith<$Res>  {
  factory $CommunityNotificationEntityCopyWith(CommunityNotificationEntity value, $Res Function(CommunityNotificationEntity) _then) = _$CommunityNotificationEntityCopyWithImpl;
@useResult
$Res call({
 int id, CommunityNotificationType type, int communityPostId, String postTitle, String content, bool read, DateTime createdAt
});




}
/// @nodoc
class _$CommunityNotificationEntityCopyWithImpl<$Res>
    implements $CommunityNotificationEntityCopyWith<$Res> {
  _$CommunityNotificationEntityCopyWithImpl(this._self, this._then);

  final CommunityNotificationEntity _self;
  final $Res Function(CommunityNotificationEntity) _then;

/// Create a copy of CommunityNotificationEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? type = null,Object? communityPostId = null,Object? postTitle = null,Object? content = null,Object? read = null,Object? createdAt = null,}) {
  return _then(CommunityNotificationEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as CommunityNotificationType,communityPostId: null == communityPostId ? _self.communityPostId : communityPostId // ignore: cast_nullable_to_non_nullable
as int,postTitle: null == postTitle ? _self.postTitle : postTitle // ignore: cast_nullable_to_non_nullable
as String,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,read: null == read ? _self.read : read // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [CommunityNotificationEntity].
extension CommunityNotificationEntityPatterns on CommunityNotificationEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CommunityNotificationEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CommunityNotificationEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CommunityNotificationEntity value)  $default,){
final _that = this;
switch (_that) {
case _CommunityNotificationEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CommunityNotificationEntity value)?  $default,){
final _that = this;
switch (_that) {
case _CommunityNotificationEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  CommunityNotificationType type,  int communityPostId,  String postTitle,  String content,  bool read,  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CommunityNotificationEntity() when $default != null:
return $default(_that.id,_that.type,_that.communityPostId,_that.postTitle,_that.content,_that.read,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  CommunityNotificationType type,  int communityPostId,  String postTitle,  String content,  bool read,  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _CommunityNotificationEntity():
return $default(_that.id,_that.type,_that.communityPostId,_that.postTitle,_that.content,_that.read,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  CommunityNotificationType type,  int communityPostId,  String postTitle,  String content,  bool read,  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _CommunityNotificationEntity() when $default != null:
return $default(_that.id,_that.type,_that.communityPostId,_that.postTitle,_that.content,_that.read,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc


class _CommunityNotificationEntity implements CommunityNotificationEntity {
  const _CommunityNotificationEntity({required this.id, required this.type, required this.communityPostId, required this.postTitle, required this.content, required this.read, required this.createdAt});
  

@override final  int id;
@override final  CommunityNotificationType type;
@override final  int communityPostId;
@override final  String postTitle;
@override final  String content;
@override final  bool read;
@override final  DateTime createdAt;

/// Create a copy of CommunityNotificationEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CommunityNotificationEntityCopyWith<_CommunityNotificationEntity> get copyWith => __$CommunityNotificationEntityCopyWithImpl<_CommunityNotificationEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CommunityNotificationEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.communityPostId, communityPostId) || other.communityPostId == communityPostId)&&(identical(other.postTitle, postTitle) || other.postTitle == postTitle)&&(identical(other.content, content) || other.content == content)&&(identical(other.read, read) || other.read == read)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,type,communityPostId,postTitle,content,read,createdAt);
}

@override
String toString() {
    return 'CommunityNotificationEntity(id: $id, type: $type, communityPostId: $communityPostId, postTitle: $postTitle, content: $content, read: $read, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$CommunityNotificationEntityCopyWith<$Res> implements $CommunityNotificationEntityCopyWith<$Res> {
  factory _$CommunityNotificationEntityCopyWith(_CommunityNotificationEntity value, $Res Function(_CommunityNotificationEntity) _then) = __$CommunityNotificationEntityCopyWithImpl;
@override @useResult
$Res call({
 int id, CommunityNotificationType type, int communityPostId, String postTitle, String content, bool read, DateTime createdAt
});




}
/// @nodoc
class __$CommunityNotificationEntityCopyWithImpl<$Res>
    implements _$CommunityNotificationEntityCopyWith<$Res> {
  __$CommunityNotificationEntityCopyWithImpl(this._self, this._then);

  final _CommunityNotificationEntity _self;
  final $Res Function(_CommunityNotificationEntity) _then;

/// Create a copy of CommunityNotificationEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? type = null,Object? communityPostId = null,Object? postTitle = null,Object? content = null,Object? read = null,Object? createdAt = null,}) {
  return _then(_CommunityNotificationEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as CommunityNotificationType,communityPostId: null == communityPostId ? _self.communityPostId : communityPostId // ignore: cast_nullable_to_non_nullable
as int,postTitle: null == postTitle ? _self.postTitle : postTitle // ignore: cast_nullable_to_non_nullable
as String,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,read: null == read ? _self.read : read // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

/// @nodoc
mixin _$CommunityNotificationPageEntity {

 List<CommunityNotificationEntity> get items; int? get nextCursor; bool get hasNext;
/// Create a copy of CommunityNotificationPageEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommunityNotificationPageEntityCopyWith<CommunityNotificationPageEntity> get copyWith => _$CommunityNotificationPageEntityCopyWithImpl<CommunityNotificationPageEntity>(this as CommunityNotificationPageEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CommunityNotificationPageEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CommunityNotificationPageEntity&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.nextCursor, _this.nextCursor) || other.nextCursor == _this.nextCursor)&&(identical(other.hasNext, _this.hasNext) || other.hasNext == _this.hasNext));
}


@override
int get hashCode {
  final _this = this as CommunityNotificationPageEntity;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.items),_this.nextCursor,_this.hasNext);
}

@override
String toString() {
  final _this = this as CommunityNotificationPageEntity;
  return 'CommunityNotificationPageEntity(items: ${_this.items}, nextCursor: ${_this.nextCursor}, hasNext: ${_this.hasNext})';
}


}

/// @nodoc
abstract mixin class $CommunityNotificationPageEntityCopyWith<$Res>  {
  factory $CommunityNotificationPageEntityCopyWith(CommunityNotificationPageEntity value, $Res Function(CommunityNotificationPageEntity) _then) = _$CommunityNotificationPageEntityCopyWithImpl;
@useResult
$Res call({
 List<CommunityNotificationEntity> items, int? nextCursor, bool hasNext
});




}
/// @nodoc
class _$CommunityNotificationPageEntityCopyWithImpl<$Res>
    implements $CommunityNotificationPageEntityCopyWith<$Res> {
  _$CommunityNotificationPageEntityCopyWithImpl(this._self, this._then);

  final CommunityNotificationPageEntity _self;
  final $Res Function(CommunityNotificationPageEntity) _then;

/// Create a copy of CommunityNotificationPageEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? nextCursor = freezed,Object? hasNext = null,}) {
  return _then(CommunityNotificationPageEntity(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<CommunityNotificationEntity>,nextCursor: freezed == nextCursor ? _self.nextCursor : nextCursor // ignore: cast_nullable_to_non_nullable
as int?,hasNext: null == hasNext ? _self.hasNext : hasNext // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [CommunityNotificationPageEntity].
extension CommunityNotificationPageEntityPatterns on CommunityNotificationPageEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CommunityNotificationPageEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CommunityNotificationPageEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CommunityNotificationPageEntity value)  $default,){
final _that = this;
switch (_that) {
case _CommunityNotificationPageEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CommunityNotificationPageEntity value)?  $default,){
final _that = this;
switch (_that) {
case _CommunityNotificationPageEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<CommunityNotificationEntity> items,  int? nextCursor,  bool hasNext)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CommunityNotificationPageEntity() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<CommunityNotificationEntity> items,  int? nextCursor,  bool hasNext)  $default,) {final _that = this;
switch (_that) {
case _CommunityNotificationPageEntity():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<CommunityNotificationEntity> items,  int? nextCursor,  bool hasNext)?  $default,) {final _that = this;
switch (_that) {
case _CommunityNotificationPageEntity() when $default != null:
return $default(_that.items,_that.nextCursor,_that.hasNext);case _:
  return null;

}
}

}

/// @nodoc


class _CommunityNotificationPageEntity implements CommunityNotificationPageEntity {
  const _CommunityNotificationPageEntity({required  List<CommunityNotificationEntity> items, required this.nextCursor, required this.hasNext}): _items = items;
  

 final  List<CommunityNotificationEntity> _items;
@override List<CommunityNotificationEntity> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override final  int? nextCursor;
@override final  bool hasNext;

/// Create a copy of CommunityNotificationPageEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CommunityNotificationPageEntityCopyWith<_CommunityNotificationPageEntity> get copyWith => __$CommunityNotificationPageEntityCopyWithImpl<_CommunityNotificationPageEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CommunityNotificationPageEntity&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.nextCursor, nextCursor) || other.nextCursor == nextCursor)&&(identical(other.hasNext, hasNext) || other.hasNext == hasNext));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),nextCursor,hasNext);
}

@override
String toString() {
    return 'CommunityNotificationPageEntity(items: $items, nextCursor: $nextCursor, hasNext: $hasNext)';
}


}

/// @nodoc
abstract mixin class _$CommunityNotificationPageEntityCopyWith<$Res> implements $CommunityNotificationPageEntityCopyWith<$Res> {
  factory _$CommunityNotificationPageEntityCopyWith(_CommunityNotificationPageEntity value, $Res Function(_CommunityNotificationPageEntity) _then) = __$CommunityNotificationPageEntityCopyWithImpl;
@override @useResult
$Res call({
 List<CommunityNotificationEntity> items, int? nextCursor, bool hasNext
});




}
/// @nodoc
class __$CommunityNotificationPageEntityCopyWithImpl<$Res>
    implements _$CommunityNotificationPageEntityCopyWith<$Res> {
  __$CommunityNotificationPageEntityCopyWithImpl(this._self, this._then);

  final _CommunityNotificationPageEntity _self;
  final $Res Function(_CommunityNotificationPageEntity) _then;

/// Create a copy of CommunityNotificationPageEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? nextCursor = freezed,Object? hasNext = null,}) {
  return _then(_CommunityNotificationPageEntity(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<CommunityNotificationEntity>,nextCursor: freezed == nextCursor ? _self.nextCursor : nextCursor // ignore: cast_nullable_to_non_nullable
as int?,hasNext: null == hasNext ? _self.hasNext : hasNext // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
