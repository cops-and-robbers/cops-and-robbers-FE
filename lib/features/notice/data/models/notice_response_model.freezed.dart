// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notice_response_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$NoticeResponseModel {

 int get id; String get title; String get content;/// 본문의 실제 언어 코드(소문자 `ko`·`ja`·`en`).
/// 요청한 언어의 번역이 없으면 서버가 대체한 언어가 내려온다.
 String? get language;/// 요청한 언어 코드. [language]와 다르면 요청한 언어의 번역이 아직 없다는 뜻.
 String? get requestedLanguage; bool get pinned; DateTime get createdAt; DateTime get updatedAt;
/// Create a copy of NoticeResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoticeResponseModelCopyWith<NoticeResponseModel> get copyWith => _$NoticeResponseModelCopyWithImpl<NoticeResponseModel>(this as NoticeResponseModel, _$identity);

  /// Serializes this NoticeResponseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as NoticeResponseModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticeResponseModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.content, _this.content) || other.content == _this.content)&&(identical(other.language, _this.language) || other.language == _this.language)&&(identical(other.requestedLanguage, _this.requestedLanguage) || other.requestedLanguage == _this.requestedLanguage)&&(identical(other.pinned, _this.pinned) || other.pinned == _this.pinned)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as NoticeResponseModel;
  return Object.hash(runtimeType,_this.id,_this.title,_this.content,_this.language,_this.requestedLanguage,_this.pinned,_this.createdAt,_this.updatedAt);
}

@override
String toString() {
  final _this = this as NoticeResponseModel;
  return 'NoticeResponseModel(id: ${_this.id}, title: ${_this.title}, content: ${_this.content}, language: ${_this.language}, requestedLanguage: ${_this.requestedLanguage}, pinned: ${_this.pinned}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $NoticeResponseModelCopyWith<$Res>  {
  factory $NoticeResponseModelCopyWith(NoticeResponseModel value, $Res Function(NoticeResponseModel) _then) = _$NoticeResponseModelCopyWithImpl;
@useResult
$Res call({
 int id, String title, String content, String? language, String? requestedLanguage, bool pinned, DateTime createdAt, DateTime updatedAt
});




}
/// @nodoc
class _$NoticeResponseModelCopyWithImpl<$Res>
    implements $NoticeResponseModelCopyWith<$Res> {
  _$NoticeResponseModelCopyWithImpl(this._self, this._then);

  final NoticeResponseModel _self;
  final $Res Function(NoticeResponseModel) _then;

/// Create a copy of NoticeResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? content = null,Object? language = freezed,Object? requestedLanguage = freezed,Object? pinned = null,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(NoticeResponseModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,language: freezed == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as String?,requestedLanguage: freezed == requestedLanguage ? _self.requestedLanguage : requestedLanguage // ignore: cast_nullable_to_non_nullable
as String?,pinned: null == pinned ? _self.pinned : pinned // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [NoticeResponseModel].
extension NoticeResponseModelPatterns on NoticeResponseModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoticeResponseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoticeResponseModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoticeResponseModel value)  $default,){
final _that = this;
switch (_that) {
case _NoticeResponseModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoticeResponseModel value)?  $default,){
final _that = this;
switch (_that) {
case _NoticeResponseModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String title,  String content,  String? language,  String? requestedLanguage,  bool pinned,  DateTime createdAt,  DateTime updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoticeResponseModel() when $default != null:
return $default(_that.id,_that.title,_that.content,_that.language,_that.requestedLanguage,_that.pinned,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String title,  String content,  String? language,  String? requestedLanguage,  bool pinned,  DateTime createdAt,  DateTime updatedAt)  $default,) {final _that = this;
switch (_that) {
case _NoticeResponseModel():
return $default(_that.id,_that.title,_that.content,_that.language,_that.requestedLanguage,_that.pinned,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String title,  String content,  String? language,  String? requestedLanguage,  bool pinned,  DateTime createdAt,  DateTime updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _NoticeResponseModel() when $default != null:
return $default(_that.id,_that.title,_that.content,_that.language,_that.requestedLanguage,_that.pinned,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NoticeResponseModel extends NoticeResponseModel {
  const _NoticeResponseModel({required this.id, required this.title, required this.content, this.language, this.requestedLanguage, required this.pinned, required this.createdAt, required this.updatedAt}): super._();
  factory _NoticeResponseModel.fromJson(Map<String, dynamic> json) => _$NoticeResponseModelFromJson(json);

@override final  int id;
@override final  String title;
@override final  String content;
/// 본문의 실제 언어 코드(소문자 `ko`·`ja`·`en`).
/// 요청한 언어의 번역이 없으면 서버가 대체한 언어가 내려온다.
@override final  String? language;
/// 요청한 언어 코드. [language]와 다르면 요청한 언어의 번역이 아직 없다는 뜻.
@override final  String? requestedLanguage;
@override final  bool pinned;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;

/// Create a copy of NoticeResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoticeResponseModelCopyWith<_NoticeResponseModel> get copyWith => __$NoticeResponseModelCopyWithImpl<_NoticeResponseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NoticeResponseModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoticeResponseModel&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.content, content) || other.content == content)&&(identical(other.language, language) || other.language == language)&&(identical(other.requestedLanguage, requestedLanguage) || other.requestedLanguage == requestedLanguage)&&(identical(other.pinned, pinned) || other.pinned == pinned)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,content,language,requestedLanguage,pinned,createdAt,updatedAt);
}

@override
String toString() {
    return 'NoticeResponseModel(id: $id, title: $title, content: $content, language: $language, requestedLanguage: $requestedLanguage, pinned: $pinned, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$NoticeResponseModelCopyWith<$Res> implements $NoticeResponseModelCopyWith<$Res> {
  factory _$NoticeResponseModelCopyWith(_NoticeResponseModel value, $Res Function(_NoticeResponseModel) _then) = __$NoticeResponseModelCopyWithImpl;
@override @useResult
$Res call({
 int id, String title, String content, String? language, String? requestedLanguage, bool pinned, DateTime createdAt, DateTime updatedAt
});




}
/// @nodoc
class __$NoticeResponseModelCopyWithImpl<$Res>
    implements _$NoticeResponseModelCopyWith<$Res> {
  __$NoticeResponseModelCopyWithImpl(this._self, this._then);

  final _NoticeResponseModel _self;
  final $Res Function(_NoticeResponseModel) _then;

/// Create a copy of NoticeResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? content = null,Object? language = freezed,Object? requestedLanguage = freezed,Object? pinned = null,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(_NoticeResponseModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,language: freezed == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as String?,requestedLanguage: freezed == requestedLanguage ? _self.requestedLanguage : requestedLanguage // ignore: cast_nullable_to_non_nullable
as String?,pinned: null == pinned ? _self.pinned : pinned // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}


/// @nodoc
mixin _$NoticeListResponseModel {

 List<NoticeResponseModel> get content; PageInfoModel get page;
/// Create a copy of NoticeListResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoticeListResponseModelCopyWith<NoticeListResponseModel> get copyWith => _$NoticeListResponseModelCopyWithImpl<NoticeListResponseModel>(this as NoticeListResponseModel, _$identity);

  /// Serializes this NoticeListResponseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as NoticeListResponseModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticeListResponseModel&&const DeepCollectionEquality().equals(other.content, _this.content)&&(identical(other.page, _this.page) || other.page == _this.page));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as NoticeListResponseModel;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.content),_this.page);
}

@override
String toString() {
  final _this = this as NoticeListResponseModel;
  return 'NoticeListResponseModel(content: ${_this.content}, page: ${_this.page})';
}


}

/// @nodoc
abstract mixin class $NoticeListResponseModelCopyWith<$Res>  {
  factory $NoticeListResponseModelCopyWith(NoticeListResponseModel value, $Res Function(NoticeListResponseModel) _then) = _$NoticeListResponseModelCopyWithImpl;
@useResult
$Res call({
 List<NoticeResponseModel> content, PageInfoModel page
});


$PageInfoModelCopyWith<$Res> get page;

}
/// @nodoc
class _$NoticeListResponseModelCopyWithImpl<$Res>
    implements $NoticeListResponseModelCopyWith<$Res> {
  _$NoticeListResponseModelCopyWithImpl(this._self, this._then);

  final NoticeListResponseModel _self;
  final $Res Function(NoticeListResponseModel) _then;

/// Create a copy of NoticeListResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? content = null,Object? page = null,}) {
  return _then(NoticeListResponseModel(
content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as List<NoticeResponseModel>,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as PageInfoModel,
  ));
}
/// Create a copy of NoticeListResponseModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PageInfoModelCopyWith<$Res> get page {
  
  return $PageInfoModelCopyWith<$Res>(_self.page, (value) {
    return _then(_self.copyWith(page: value));
  });
}
}


/// Adds pattern-matching-related methods to [NoticeListResponseModel].
extension NoticeListResponseModelPatterns on NoticeListResponseModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoticeListResponseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoticeListResponseModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoticeListResponseModel value)  $default,){
final _that = this;
switch (_that) {
case _NoticeListResponseModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoticeListResponseModel value)?  $default,){
final _that = this;
switch (_that) {
case _NoticeListResponseModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<NoticeResponseModel> content,  PageInfoModel page)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoticeListResponseModel() when $default != null:
return $default(_that.content,_that.page);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<NoticeResponseModel> content,  PageInfoModel page)  $default,) {final _that = this;
switch (_that) {
case _NoticeListResponseModel():
return $default(_that.content,_that.page);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<NoticeResponseModel> content,  PageInfoModel page)?  $default,) {final _that = this;
switch (_that) {
case _NoticeListResponseModel() when $default != null:
return $default(_that.content,_that.page);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NoticeListResponseModel implements NoticeListResponseModel {
  const _NoticeListResponseModel({required  List<NoticeResponseModel> content, required this.page}): _content = content;
  factory _NoticeListResponseModel.fromJson(Map<String, dynamic> json) => _$NoticeListResponseModelFromJson(json);

 final  List<NoticeResponseModel> _content;
@override List<NoticeResponseModel> get content {
  if (_content is EqualUnmodifiableListView) return _content;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_content);
}

@override final  PageInfoModel page;

/// Create a copy of NoticeListResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoticeListResponseModelCopyWith<_NoticeListResponseModel> get copyWith => __$NoticeListResponseModelCopyWithImpl<_NoticeListResponseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NoticeListResponseModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoticeListResponseModel&&const DeepCollectionEquality().equals(other.content, _content)&&(identical(other.page, page) || other.page == page));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_content),page);
}

@override
String toString() {
    return 'NoticeListResponseModel(content: $content, page: $page)';
}


}

/// @nodoc
abstract mixin class _$NoticeListResponseModelCopyWith<$Res> implements $NoticeListResponseModelCopyWith<$Res> {
  factory _$NoticeListResponseModelCopyWith(_NoticeListResponseModel value, $Res Function(_NoticeListResponseModel) _then) = __$NoticeListResponseModelCopyWithImpl;
@override @useResult
$Res call({
 List<NoticeResponseModel> content, PageInfoModel page
});


@override $PageInfoModelCopyWith<$Res> get page;

}
/// @nodoc
class __$NoticeListResponseModelCopyWithImpl<$Res>
    implements _$NoticeListResponseModelCopyWith<$Res> {
  __$NoticeListResponseModelCopyWithImpl(this._self, this._then);

  final _NoticeListResponseModel _self;
  final $Res Function(_NoticeListResponseModel) _then;

/// Create a copy of NoticeListResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? content = null,Object? page = null,}) {
  return _then(_NoticeListResponseModel(
content: null == content ? _self._content : content // ignore: cast_nullable_to_non_nullable
as List<NoticeResponseModel>,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as PageInfoModel,
  ));
}

/// Create a copy of NoticeListResponseModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PageInfoModelCopyWith<$Res> get page {
  
  return $PageInfoModelCopyWith<$Res>(_self.page, (value) {
    return _then(_self.copyWith(page: value));
  });
}
}

// dart format on
