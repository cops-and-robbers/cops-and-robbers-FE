// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'community_notification_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CommunityNotificationResponseModel {

 int get id; String get type; int get communityPostId; String get postTitle; String get content; bool get read; DateTime get createdAt;
/// Create a copy of CommunityNotificationResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommunityNotificationResponseModelCopyWith<CommunityNotificationResponseModel> get copyWith => _$CommunityNotificationResponseModelCopyWithImpl<CommunityNotificationResponseModel>(this as CommunityNotificationResponseModel, _$identity);

  /// Serializes this CommunityNotificationResponseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CommunityNotificationResponseModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CommunityNotificationResponseModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.communityPostId, _this.communityPostId) || other.communityPostId == _this.communityPostId)&&(identical(other.postTitle, _this.postTitle) || other.postTitle == _this.postTitle)&&(identical(other.content, _this.content) || other.content == _this.content)&&(identical(other.read, _this.read) || other.read == _this.read)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CommunityNotificationResponseModel;
  return Object.hash(runtimeType,_this.id,_this.type,_this.communityPostId,_this.postTitle,_this.content,_this.read,_this.createdAt);
}

@override
String toString() {
  final _this = this as CommunityNotificationResponseModel;
  return 'CommunityNotificationResponseModel(id: ${_this.id}, type: ${_this.type}, communityPostId: ${_this.communityPostId}, postTitle: ${_this.postTitle}, content: ${_this.content}, read: ${_this.read}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $CommunityNotificationResponseModelCopyWith<$Res>  {
  factory $CommunityNotificationResponseModelCopyWith(CommunityNotificationResponseModel value, $Res Function(CommunityNotificationResponseModel) _then) = _$CommunityNotificationResponseModelCopyWithImpl;
@useResult
$Res call({
 int id, String type, int communityPostId, String postTitle, String content, bool read, DateTime createdAt
});




}
/// @nodoc
class _$CommunityNotificationResponseModelCopyWithImpl<$Res>
    implements $CommunityNotificationResponseModelCopyWith<$Res> {
  _$CommunityNotificationResponseModelCopyWithImpl(this._self, this._then);

  final CommunityNotificationResponseModel _self;
  final $Res Function(CommunityNotificationResponseModel) _then;

/// Create a copy of CommunityNotificationResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? type = null,Object? communityPostId = null,Object? postTitle = null,Object? content = null,Object? read = null,Object? createdAt = null,}) {
  return _then(CommunityNotificationResponseModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,communityPostId: null == communityPostId ? _self.communityPostId : communityPostId // ignore: cast_nullable_to_non_nullable
as int,postTitle: null == postTitle ? _self.postTitle : postTitle // ignore: cast_nullable_to_non_nullable
as String,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,read: null == read ? _self.read : read // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [CommunityNotificationResponseModel].
extension CommunityNotificationResponseModelPatterns on CommunityNotificationResponseModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CommunityNotificationResponseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CommunityNotificationResponseModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CommunityNotificationResponseModel value)  $default,){
final _that = this;
switch (_that) {
case _CommunityNotificationResponseModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CommunityNotificationResponseModel value)?  $default,){
final _that = this;
switch (_that) {
case _CommunityNotificationResponseModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String type,  int communityPostId,  String postTitle,  String content,  bool read,  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CommunityNotificationResponseModel() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String type,  int communityPostId,  String postTitle,  String content,  bool read,  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _CommunityNotificationResponseModel():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String type,  int communityPostId,  String postTitle,  String content,  bool read,  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _CommunityNotificationResponseModel() when $default != null:
return $default(_that.id,_that.type,_that.communityPostId,_that.postTitle,_that.content,_that.read,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CommunityNotificationResponseModel implements CommunityNotificationResponseModel {
  const _CommunityNotificationResponseModel({required this.id, required this.type, required this.communityPostId, required this.postTitle, required this.content, required this.read, required this.createdAt});
  factory _CommunityNotificationResponseModel.fromJson(Map<String, dynamic> json) => _$CommunityNotificationResponseModelFromJson(json);

@override final  int id;
@override final  String type;
@override final  int communityPostId;
@override final  String postTitle;
@override final  String content;
@override final  bool read;
@override final  DateTime createdAt;

/// Create a copy of CommunityNotificationResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CommunityNotificationResponseModelCopyWith<_CommunityNotificationResponseModel> get copyWith => __$CommunityNotificationResponseModelCopyWithImpl<_CommunityNotificationResponseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CommunityNotificationResponseModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CommunityNotificationResponseModel&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.communityPostId, communityPostId) || other.communityPostId == communityPostId)&&(identical(other.postTitle, postTitle) || other.postTitle == postTitle)&&(identical(other.content, content) || other.content == content)&&(identical(other.read, read) || other.read == read)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,type,communityPostId,postTitle,content,read,createdAt);
}

@override
String toString() {
    return 'CommunityNotificationResponseModel(id: $id, type: $type, communityPostId: $communityPostId, postTitle: $postTitle, content: $content, read: $read, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$CommunityNotificationResponseModelCopyWith<$Res> implements $CommunityNotificationResponseModelCopyWith<$Res> {
  factory _$CommunityNotificationResponseModelCopyWith(_CommunityNotificationResponseModel value, $Res Function(_CommunityNotificationResponseModel) _then) = __$CommunityNotificationResponseModelCopyWithImpl;
@override @useResult
$Res call({
 int id, String type, int communityPostId, String postTitle, String content, bool read, DateTime createdAt
});




}
/// @nodoc
class __$CommunityNotificationResponseModelCopyWithImpl<$Res>
    implements _$CommunityNotificationResponseModelCopyWith<$Res> {
  __$CommunityNotificationResponseModelCopyWithImpl(this._self, this._then);

  final _CommunityNotificationResponseModel _self;
  final $Res Function(_CommunityNotificationResponseModel) _then;

/// Create a copy of CommunityNotificationResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? type = null,Object? communityPostId = null,Object? postTitle = null,Object? content = null,Object? read = null,Object? createdAt = null,}) {
  return _then(_CommunityNotificationResponseModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,communityPostId: null == communityPostId ? _self.communityPostId : communityPostId // ignore: cast_nullable_to_non_nullable
as int,postTitle: null == postTitle ? _self.postTitle : postTitle // ignore: cast_nullable_to_non_nullable
as String,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,read: null == read ? _self.read : read // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}


/// @nodoc
mixin _$CommunityNotificationListResponseModel {

 List<CommunityNotificationResponseModel> get content; bool get hasNext; int? get nextCursor;
/// Create a copy of CommunityNotificationListResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommunityNotificationListResponseModelCopyWith<CommunityNotificationListResponseModel> get copyWith => _$CommunityNotificationListResponseModelCopyWithImpl<CommunityNotificationListResponseModel>(this as CommunityNotificationListResponseModel, _$identity);

  /// Serializes this CommunityNotificationListResponseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CommunityNotificationListResponseModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CommunityNotificationListResponseModel&&const DeepCollectionEquality().equals(other.content, _this.content)&&(identical(other.hasNext, _this.hasNext) || other.hasNext == _this.hasNext)&&(identical(other.nextCursor, _this.nextCursor) || other.nextCursor == _this.nextCursor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CommunityNotificationListResponseModel;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.content),_this.hasNext,_this.nextCursor);
}

@override
String toString() {
  final _this = this as CommunityNotificationListResponseModel;
  return 'CommunityNotificationListResponseModel(content: ${_this.content}, hasNext: ${_this.hasNext}, nextCursor: ${_this.nextCursor})';
}


}

/// @nodoc
abstract mixin class $CommunityNotificationListResponseModelCopyWith<$Res>  {
  factory $CommunityNotificationListResponseModelCopyWith(CommunityNotificationListResponseModel value, $Res Function(CommunityNotificationListResponseModel) _then) = _$CommunityNotificationListResponseModelCopyWithImpl;
@useResult
$Res call({
 List<CommunityNotificationResponseModel> content, bool hasNext, int? nextCursor
});




}
/// @nodoc
class _$CommunityNotificationListResponseModelCopyWithImpl<$Res>
    implements $CommunityNotificationListResponseModelCopyWith<$Res> {
  _$CommunityNotificationListResponseModelCopyWithImpl(this._self, this._then);

  final CommunityNotificationListResponseModel _self;
  final $Res Function(CommunityNotificationListResponseModel) _then;

/// Create a copy of CommunityNotificationListResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? content = null,Object? hasNext = null,Object? nextCursor = freezed,}) {
  return _then(CommunityNotificationListResponseModel(
content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as List<CommunityNotificationResponseModel>,hasNext: null == hasNext ? _self.hasNext : hasNext // ignore: cast_nullable_to_non_nullable
as bool,nextCursor: freezed == nextCursor ? _self.nextCursor : nextCursor // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [CommunityNotificationListResponseModel].
extension CommunityNotificationListResponseModelPatterns on CommunityNotificationListResponseModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CommunityNotificationListResponseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CommunityNotificationListResponseModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CommunityNotificationListResponseModel value)  $default,){
final _that = this;
switch (_that) {
case _CommunityNotificationListResponseModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CommunityNotificationListResponseModel value)?  $default,){
final _that = this;
switch (_that) {
case _CommunityNotificationListResponseModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<CommunityNotificationResponseModel> content,  bool hasNext,  int? nextCursor)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CommunityNotificationListResponseModel() when $default != null:
return $default(_that.content,_that.hasNext,_that.nextCursor);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<CommunityNotificationResponseModel> content,  bool hasNext,  int? nextCursor)  $default,) {final _that = this;
switch (_that) {
case _CommunityNotificationListResponseModel():
return $default(_that.content,_that.hasNext,_that.nextCursor);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<CommunityNotificationResponseModel> content,  bool hasNext,  int? nextCursor)?  $default,) {final _that = this;
switch (_that) {
case _CommunityNotificationListResponseModel() when $default != null:
return $default(_that.content,_that.hasNext,_that.nextCursor);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CommunityNotificationListResponseModel implements CommunityNotificationListResponseModel {
  const _CommunityNotificationListResponseModel({required  List<CommunityNotificationResponseModel> content, required this.hasNext, this.nextCursor}): _content = content;
  factory _CommunityNotificationListResponseModel.fromJson(Map<String, dynamic> json) => _$CommunityNotificationListResponseModelFromJson(json);

 final  List<CommunityNotificationResponseModel> _content;
@override List<CommunityNotificationResponseModel> get content {
  if (_content is EqualUnmodifiableListView) return _content;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_content);
}

@override final  bool hasNext;
@override final  int? nextCursor;

/// Create a copy of CommunityNotificationListResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CommunityNotificationListResponseModelCopyWith<_CommunityNotificationListResponseModel> get copyWith => __$CommunityNotificationListResponseModelCopyWithImpl<_CommunityNotificationListResponseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CommunityNotificationListResponseModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CommunityNotificationListResponseModel&&const DeepCollectionEquality().equals(other.content, _content)&&(identical(other.hasNext, hasNext) || other.hasNext == hasNext)&&(identical(other.nextCursor, nextCursor) || other.nextCursor == nextCursor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_content),hasNext,nextCursor);
}

@override
String toString() {
    return 'CommunityNotificationListResponseModel(content: $content, hasNext: $hasNext, nextCursor: $nextCursor)';
}


}

/// @nodoc
abstract mixin class _$CommunityNotificationListResponseModelCopyWith<$Res> implements $CommunityNotificationListResponseModelCopyWith<$Res> {
  factory _$CommunityNotificationListResponseModelCopyWith(_CommunityNotificationListResponseModel value, $Res Function(_CommunityNotificationListResponseModel) _then) = __$CommunityNotificationListResponseModelCopyWithImpl;
@override @useResult
$Res call({
 List<CommunityNotificationResponseModel> content, bool hasNext, int? nextCursor
});




}
/// @nodoc
class __$CommunityNotificationListResponseModelCopyWithImpl<$Res>
    implements _$CommunityNotificationListResponseModelCopyWith<$Res> {
  __$CommunityNotificationListResponseModelCopyWithImpl(this._self, this._then);

  final _CommunityNotificationListResponseModel _self;
  final $Res Function(_CommunityNotificationListResponseModel) _then;

/// Create a copy of CommunityNotificationListResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? content = null,Object? hasNext = null,Object? nextCursor = freezed,}) {
  return _then(_CommunityNotificationListResponseModel(
content: null == content ? _self._content : content // ignore: cast_nullable_to_non_nullable
as List<CommunityNotificationResponseModel>,hasNext: null == hasNext ? _self.hasNext : hasNext // ignore: cast_nullable_to_non_nullable
as bool,nextCursor: freezed == nextCursor ? _self.nextCursor : nextCursor // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$CommunityNotificationUnreadCountResponseModel {

 int get unreadCount;
/// Create a copy of CommunityNotificationUnreadCountResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommunityNotificationUnreadCountResponseModelCopyWith<CommunityNotificationUnreadCountResponseModel> get copyWith => _$CommunityNotificationUnreadCountResponseModelCopyWithImpl<CommunityNotificationUnreadCountResponseModel>(this as CommunityNotificationUnreadCountResponseModel, _$identity);

  /// Serializes this CommunityNotificationUnreadCountResponseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CommunityNotificationUnreadCountResponseModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CommunityNotificationUnreadCountResponseModel&&(identical(other.unreadCount, _this.unreadCount) || other.unreadCount == _this.unreadCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CommunityNotificationUnreadCountResponseModel;
  return Object.hash(runtimeType,_this.unreadCount);
}

@override
String toString() {
  final _this = this as CommunityNotificationUnreadCountResponseModel;
  return 'CommunityNotificationUnreadCountResponseModel(unreadCount: ${_this.unreadCount})';
}


}

/// @nodoc
abstract mixin class $CommunityNotificationUnreadCountResponseModelCopyWith<$Res>  {
  factory $CommunityNotificationUnreadCountResponseModelCopyWith(CommunityNotificationUnreadCountResponseModel value, $Res Function(CommunityNotificationUnreadCountResponseModel) _then) = _$CommunityNotificationUnreadCountResponseModelCopyWithImpl;
@useResult
$Res call({
 int unreadCount
});




}
/// @nodoc
class _$CommunityNotificationUnreadCountResponseModelCopyWithImpl<$Res>
    implements $CommunityNotificationUnreadCountResponseModelCopyWith<$Res> {
  _$CommunityNotificationUnreadCountResponseModelCopyWithImpl(this._self, this._then);

  final CommunityNotificationUnreadCountResponseModel _self;
  final $Res Function(CommunityNotificationUnreadCountResponseModel) _then;

/// Create a copy of CommunityNotificationUnreadCountResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? unreadCount = null,}) {
  return _then(CommunityNotificationUnreadCountResponseModel(
unreadCount: null == unreadCount ? _self.unreadCount : unreadCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [CommunityNotificationUnreadCountResponseModel].
extension CommunityNotificationUnreadCountResponseModelPatterns on CommunityNotificationUnreadCountResponseModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CommunityNotificationUnreadCountResponseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CommunityNotificationUnreadCountResponseModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CommunityNotificationUnreadCountResponseModel value)  $default,){
final _that = this;
switch (_that) {
case _CommunityNotificationUnreadCountResponseModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CommunityNotificationUnreadCountResponseModel value)?  $default,){
final _that = this;
switch (_that) {
case _CommunityNotificationUnreadCountResponseModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int unreadCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CommunityNotificationUnreadCountResponseModel() when $default != null:
return $default(_that.unreadCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int unreadCount)  $default,) {final _that = this;
switch (_that) {
case _CommunityNotificationUnreadCountResponseModel():
return $default(_that.unreadCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int unreadCount)?  $default,) {final _that = this;
switch (_that) {
case _CommunityNotificationUnreadCountResponseModel() when $default != null:
return $default(_that.unreadCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CommunityNotificationUnreadCountResponseModel implements CommunityNotificationUnreadCountResponseModel {
  const _CommunityNotificationUnreadCountResponseModel({required this.unreadCount});
  factory _CommunityNotificationUnreadCountResponseModel.fromJson(Map<String, dynamic> json) => _$CommunityNotificationUnreadCountResponseModelFromJson(json);

@override final  int unreadCount;

/// Create a copy of CommunityNotificationUnreadCountResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CommunityNotificationUnreadCountResponseModelCopyWith<_CommunityNotificationUnreadCountResponseModel> get copyWith => __$CommunityNotificationUnreadCountResponseModelCopyWithImpl<_CommunityNotificationUnreadCountResponseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CommunityNotificationUnreadCountResponseModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CommunityNotificationUnreadCountResponseModel&&(identical(other.unreadCount, unreadCount) || other.unreadCount == unreadCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,unreadCount);
}

@override
String toString() {
    return 'CommunityNotificationUnreadCountResponseModel(unreadCount: $unreadCount)';
}


}

/// @nodoc
abstract mixin class _$CommunityNotificationUnreadCountResponseModelCopyWith<$Res> implements $CommunityNotificationUnreadCountResponseModelCopyWith<$Res> {
  factory _$CommunityNotificationUnreadCountResponseModelCopyWith(_CommunityNotificationUnreadCountResponseModel value, $Res Function(_CommunityNotificationUnreadCountResponseModel) _then) = __$CommunityNotificationUnreadCountResponseModelCopyWithImpl;
@override @useResult
$Res call({
 int unreadCount
});




}
/// @nodoc
class __$CommunityNotificationUnreadCountResponseModelCopyWithImpl<$Res>
    implements _$CommunityNotificationUnreadCountResponseModelCopyWith<$Res> {
  __$CommunityNotificationUnreadCountResponseModelCopyWithImpl(this._self, this._then);

  final _CommunityNotificationUnreadCountResponseModel _self;
  final $Res Function(_CommunityNotificationUnreadCountResponseModel) _then;

/// Create a copy of CommunityNotificationUnreadCountResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? unreadCount = null,}) {
  return _then(_CommunityNotificationUnreadCountResponseModel(
unreadCount: null == unreadCount ? _self.unreadCount : unreadCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
