// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notice_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NoticeEntity {

 int get id; String get title; String get content;/// 상단 고정 여부. true면 백엔드가 정렬 시 우선 노출하며,
/// UI에서는 제목 앞에 아이콘을 표시한다.
 bool get pinned; DateTime get createdAt;/// 요청한 언어의 번역이 없어 서버가 다른 언어로 대체했는지 여부.
/// 언어 코드 두 개를 도메인까지 끌지 않고 판정 결과만 넘긴다.
 bool get isTranslationFallback;
/// Create a copy of NoticeEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoticeEntityCopyWith<NoticeEntity> get copyWith => _$NoticeEntityCopyWithImpl<NoticeEntity>(this as NoticeEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as NoticeEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticeEntity&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.content, _this.content) || other.content == _this.content)&&(identical(other.pinned, _this.pinned) || other.pinned == _this.pinned)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.isTranslationFallback, _this.isTranslationFallback) || other.isTranslationFallback == _this.isTranslationFallback));
}


@override
int get hashCode {
  final _this = this as NoticeEntity;
  return Object.hash(runtimeType,_this.id,_this.title,_this.content,_this.pinned,_this.createdAt,_this.isTranslationFallback);
}

@override
String toString() {
  final _this = this as NoticeEntity;
  return 'NoticeEntity(id: ${_this.id}, title: ${_this.title}, content: ${_this.content}, pinned: ${_this.pinned}, createdAt: ${_this.createdAt}, isTranslationFallback: ${_this.isTranslationFallback})';
}


}

/// @nodoc
abstract mixin class $NoticeEntityCopyWith<$Res>  {
  factory $NoticeEntityCopyWith(NoticeEntity value, $Res Function(NoticeEntity) _then) = _$NoticeEntityCopyWithImpl;
@useResult
$Res call({
 int id, String title, String content, bool pinned, DateTime createdAt, bool isTranslationFallback
});




}
/// @nodoc
class _$NoticeEntityCopyWithImpl<$Res>
    implements $NoticeEntityCopyWith<$Res> {
  _$NoticeEntityCopyWithImpl(this._self, this._then);

  final NoticeEntity _self;
  final $Res Function(NoticeEntity) _then;

/// Create a copy of NoticeEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? content = null,Object? pinned = null,Object? createdAt = null,Object? isTranslationFallback = null,}) {
  return _then(NoticeEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,pinned: null == pinned ? _self.pinned : pinned // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,isTranslationFallback: null == isTranslationFallback ? _self.isTranslationFallback : isTranslationFallback // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [NoticeEntity].
extension NoticeEntityPatterns on NoticeEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoticeEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoticeEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoticeEntity value)  $default,){
final _that = this;
switch (_that) {
case _NoticeEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoticeEntity value)?  $default,){
final _that = this;
switch (_that) {
case _NoticeEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String title,  String content,  bool pinned,  DateTime createdAt,  bool isTranslationFallback)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoticeEntity() when $default != null:
return $default(_that.id,_that.title,_that.content,_that.pinned,_that.createdAt,_that.isTranslationFallback);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String title,  String content,  bool pinned,  DateTime createdAt,  bool isTranslationFallback)  $default,) {final _that = this;
switch (_that) {
case _NoticeEntity():
return $default(_that.id,_that.title,_that.content,_that.pinned,_that.createdAt,_that.isTranslationFallback);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String title,  String content,  bool pinned,  DateTime createdAt,  bool isTranslationFallback)?  $default,) {final _that = this;
switch (_that) {
case _NoticeEntity() when $default != null:
return $default(_that.id,_that.title,_that.content,_that.pinned,_that.createdAt,_that.isTranslationFallback);case _:
  return null;

}
}

}

/// @nodoc


class _NoticeEntity implements NoticeEntity {
  const _NoticeEntity({required this.id, required this.title, required this.content, required this.pinned, required this.createdAt, this.isTranslationFallback = false});
  

@override final  int id;
@override final  String title;
@override final  String content;
/// 상단 고정 여부. true면 백엔드가 정렬 시 우선 노출하며,
/// UI에서는 제목 앞에 아이콘을 표시한다.
@override final  bool pinned;
@override final  DateTime createdAt;
/// 요청한 언어의 번역이 없어 서버가 다른 언어로 대체했는지 여부.
/// 언어 코드 두 개를 도메인까지 끌지 않고 판정 결과만 넘긴다.
@override@JsonKey() final  bool isTranslationFallback;

/// Create a copy of NoticeEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoticeEntityCopyWith<_NoticeEntity> get copyWith => __$NoticeEntityCopyWithImpl<_NoticeEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoticeEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.content, content) || other.content == content)&&(identical(other.pinned, pinned) || other.pinned == pinned)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.isTranslationFallback, isTranslationFallback) || other.isTranslationFallback == isTranslationFallback));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,title,content,pinned,createdAt,isTranslationFallback);
}

@override
String toString() {
    return 'NoticeEntity(id: $id, title: $title, content: $content, pinned: $pinned, createdAt: $createdAt, isTranslationFallback: $isTranslationFallback)';
}


}

/// @nodoc
abstract mixin class _$NoticeEntityCopyWith<$Res> implements $NoticeEntityCopyWith<$Res> {
  factory _$NoticeEntityCopyWith(_NoticeEntity value, $Res Function(_NoticeEntity) _then) = __$NoticeEntityCopyWithImpl;
@override @useResult
$Res call({
 int id, String title, String content, bool pinned, DateTime createdAt, bool isTranslationFallback
});




}
/// @nodoc
class __$NoticeEntityCopyWithImpl<$Res>
    implements _$NoticeEntityCopyWith<$Res> {
  __$NoticeEntityCopyWithImpl(this._self, this._then);

  final _NoticeEntity _self;
  final $Res Function(_NoticeEntity) _then;

/// Create a copy of NoticeEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? content = null,Object? pinned = null,Object? createdAt = null,Object? isTranslationFallback = null,}) {
  return _then(_NoticeEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,pinned: null == pinned ? _self.pinned : pinned // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,isTranslationFallback: null == isTranslationFallback ? _self.isTranslationFallback : isTranslationFallback // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$NoticePageEntity {

 List<NoticeEntity> get items; int get currentPage; int get totalPages;
/// Create a copy of NoticePageEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoticePageEntityCopyWith<NoticePageEntity> get copyWith => _$NoticePageEntityCopyWithImpl<NoticePageEntity>(this as NoticePageEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as NoticePageEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticePageEntity&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.currentPage, _this.currentPage) || other.currentPage == _this.currentPage)&&(identical(other.totalPages, _this.totalPages) || other.totalPages == _this.totalPages));
}


@override
int get hashCode {
  final _this = this as NoticePageEntity;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.items),_this.currentPage,_this.totalPages);
}

@override
String toString() {
  final _this = this as NoticePageEntity;
  return 'NoticePageEntity(items: ${_this.items}, currentPage: ${_this.currentPage}, totalPages: ${_this.totalPages})';
}


}

/// @nodoc
abstract mixin class $NoticePageEntityCopyWith<$Res>  {
  factory $NoticePageEntityCopyWith(NoticePageEntity value, $Res Function(NoticePageEntity) _then) = _$NoticePageEntityCopyWithImpl;
@useResult
$Res call({
 List<NoticeEntity> items, int currentPage, int totalPages
});




}
/// @nodoc
class _$NoticePageEntityCopyWithImpl<$Res>
    implements $NoticePageEntityCopyWith<$Res> {
  _$NoticePageEntityCopyWithImpl(this._self, this._then);

  final NoticePageEntity _self;
  final $Res Function(NoticePageEntity) _then;

/// Create a copy of NoticePageEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? currentPage = null,Object? totalPages = null,}) {
  return _then(NoticePageEntity(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<NoticeEntity>,currentPage: null == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int,totalPages: null == totalPages ? _self.totalPages : totalPages // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [NoticePageEntity].
extension NoticePageEntityPatterns on NoticePageEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoticePageEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoticePageEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoticePageEntity value)  $default,){
final _that = this;
switch (_that) {
case _NoticePageEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoticePageEntity value)?  $default,){
final _that = this;
switch (_that) {
case _NoticePageEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<NoticeEntity> items,  int currentPage,  int totalPages)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoticePageEntity() when $default != null:
return $default(_that.items,_that.currentPage,_that.totalPages);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<NoticeEntity> items,  int currentPage,  int totalPages)  $default,) {final _that = this;
switch (_that) {
case _NoticePageEntity():
return $default(_that.items,_that.currentPage,_that.totalPages);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<NoticeEntity> items,  int currentPage,  int totalPages)?  $default,) {final _that = this;
switch (_that) {
case _NoticePageEntity() when $default != null:
return $default(_that.items,_that.currentPage,_that.totalPages);case _:
  return null;

}
}

}

/// @nodoc


class _NoticePageEntity implements NoticePageEntity {
  const _NoticePageEntity({required  List<NoticeEntity> items, required this.currentPage, required this.totalPages}): _items = items;
  

 final  List<NoticeEntity> _items;
@override List<NoticeEntity> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override final  int currentPage;
@override final  int totalPages;

/// Create a copy of NoticePageEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoticePageEntityCopyWith<_NoticePageEntity> get copyWith => __$NoticePageEntityCopyWithImpl<_NoticePageEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoticePageEntity&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.currentPage, currentPage) || other.currentPage == currentPage)&&(identical(other.totalPages, totalPages) || other.totalPages == totalPages));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),currentPage,totalPages);
}

@override
String toString() {
    return 'NoticePageEntity(items: $items, currentPage: $currentPage, totalPages: $totalPages)';
}


}

/// @nodoc
abstract mixin class _$NoticePageEntityCopyWith<$Res> implements $NoticePageEntityCopyWith<$Res> {
  factory _$NoticePageEntityCopyWith(_NoticePageEntity value, $Res Function(_NoticePageEntity) _then) = __$NoticePageEntityCopyWithImpl;
@override @useResult
$Res call({
 List<NoticeEntity> items, int currentPage, int totalPages
});




}
/// @nodoc
class __$NoticePageEntityCopyWithImpl<$Res>
    implements _$NoticePageEntityCopyWith<$Res> {
  __$NoticePageEntityCopyWithImpl(this._self, this._then);

  final _NoticePageEntity _self;
  final $Res Function(_NoticePageEntity) _then;

/// Create a copy of NoticePageEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? currentPage = null,Object? totalPages = null,}) {
  return _then(_NoticePageEntity(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<NoticeEntity>,currentPage: null == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int,totalPages: null == totalPages ? _self.totalPages : totalPages // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
