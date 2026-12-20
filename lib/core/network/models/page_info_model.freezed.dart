// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'page_info_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PageInfoModel {

 int get size; int get number; int get totalElements; int get totalPages;
/// Create a copy of PageInfoModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PageInfoModelCopyWith<PageInfoModel> get copyWith => _$PageInfoModelCopyWithImpl<PageInfoModel>(this as PageInfoModel, _$identity);

  /// Serializes this PageInfoModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PageInfoModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PageInfoModel&&(identical(other.size, _this.size) || other.size == _this.size)&&(identical(other.number, _this.number) || other.number == _this.number)&&(identical(other.totalElements, _this.totalElements) || other.totalElements == _this.totalElements)&&(identical(other.totalPages, _this.totalPages) || other.totalPages == _this.totalPages));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PageInfoModel;
  return Object.hash(runtimeType,_this.size,_this.number,_this.totalElements,_this.totalPages);
}

@override
String toString() {
  final _this = this as PageInfoModel;
  return 'PageInfoModel(size: ${_this.size}, number: ${_this.number}, totalElements: ${_this.totalElements}, totalPages: ${_this.totalPages})';
}


}

/// @nodoc
abstract mixin class $PageInfoModelCopyWith<$Res>  {
  factory $PageInfoModelCopyWith(PageInfoModel value, $Res Function(PageInfoModel) _then) = _$PageInfoModelCopyWithImpl;
@useResult
$Res call({
 int size, int number, int totalElements, int totalPages
});




}
/// @nodoc
class _$PageInfoModelCopyWithImpl<$Res>
    implements $PageInfoModelCopyWith<$Res> {
  _$PageInfoModelCopyWithImpl(this._self, this._then);

  final PageInfoModel _self;
  final $Res Function(PageInfoModel) _then;

/// Create a copy of PageInfoModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? size = null,Object? number = null,Object? totalElements = null,Object? totalPages = null,}) {
  return _then(PageInfoModel(
size: null == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as int,number: null == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as int,totalElements: null == totalElements ? _self.totalElements : totalElements // ignore: cast_nullable_to_non_nullable
as int,totalPages: null == totalPages ? _self.totalPages : totalPages // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [PageInfoModel].
extension PageInfoModelPatterns on PageInfoModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PageInfoModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PageInfoModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PageInfoModel value)  $default,){
final _that = this;
switch (_that) {
case _PageInfoModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PageInfoModel value)?  $default,){
final _that = this;
switch (_that) {
case _PageInfoModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int size,  int number,  int totalElements,  int totalPages)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PageInfoModel() when $default != null:
return $default(_that.size,_that.number,_that.totalElements,_that.totalPages);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int size,  int number,  int totalElements,  int totalPages)  $default,) {final _that = this;
switch (_that) {
case _PageInfoModel():
return $default(_that.size,_that.number,_that.totalElements,_that.totalPages);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int size,  int number,  int totalElements,  int totalPages)?  $default,) {final _that = this;
switch (_that) {
case _PageInfoModel() when $default != null:
return $default(_that.size,_that.number,_that.totalElements,_that.totalPages);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PageInfoModel implements PageInfoModel {
  const _PageInfoModel({required this.size, required this.number, required this.totalElements, required this.totalPages});
  factory _PageInfoModel.fromJson(Map<String, dynamic> json) => _$PageInfoModelFromJson(json);

@override final  int size;
@override final  int number;
@override final  int totalElements;
@override final  int totalPages;

/// Create a copy of PageInfoModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PageInfoModelCopyWith<_PageInfoModel> get copyWith => __$PageInfoModelCopyWithImpl<_PageInfoModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PageInfoModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PageInfoModel&&(identical(other.size, size) || other.size == size)&&(identical(other.number, number) || other.number == number)&&(identical(other.totalElements, totalElements) || other.totalElements == totalElements)&&(identical(other.totalPages, totalPages) || other.totalPages == totalPages));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,size,number,totalElements,totalPages);
}

@override
String toString() {
    return 'PageInfoModel(size: $size, number: $number, totalElements: $totalElements, totalPages: $totalPages)';
}


}

/// @nodoc
abstract mixin class _$PageInfoModelCopyWith<$Res> implements $PageInfoModelCopyWith<$Res> {
  factory _$PageInfoModelCopyWith(_PageInfoModel value, $Res Function(_PageInfoModel) _then) = __$PageInfoModelCopyWithImpl;
@override @useResult
$Res call({
 int size, int number, int totalElements, int totalPages
});




}
/// @nodoc
class __$PageInfoModelCopyWithImpl<$Res>
    implements _$PageInfoModelCopyWith<$Res> {
  __$PageInfoModelCopyWithImpl(this._self, this._then);

  final _PageInfoModel _self;
  final $Res Function(_PageInfoModel) _then;

/// Create a copy of PageInfoModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? size = null,Object? number = null,Object? totalElements = null,Object? totalPages = null,}) {
  return _then(_PageInfoModel(
size: null == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as int,number: null == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as int,totalElements: null == totalElements ? _self.totalElements : totalElements // ignore: cast_nullable_to_non_nullable
as int,totalPages: null == totalPages ? _self.totalPages : totalPages // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
