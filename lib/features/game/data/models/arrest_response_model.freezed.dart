// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'arrest_response_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ArrestResponseModel {

 String get robberNickname; int get remainingThieves;
/// Create a copy of ArrestResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ArrestResponseModelCopyWith<ArrestResponseModel> get copyWith => _$ArrestResponseModelCopyWithImpl<ArrestResponseModel>(this as ArrestResponseModel, _$identity);

  /// Serializes this ArrestResponseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ArrestResponseModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ArrestResponseModel&&(identical(other.robberNickname, _this.robberNickname) || other.robberNickname == _this.robberNickname)&&(identical(other.remainingThieves, _this.remainingThieves) || other.remainingThieves == _this.remainingThieves));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ArrestResponseModel;
  return Object.hash(runtimeType,_this.robberNickname,_this.remainingThieves);
}

@override
String toString() {
  final _this = this as ArrestResponseModel;
  return 'ArrestResponseModel(robberNickname: ${_this.robberNickname}, remainingThieves: ${_this.remainingThieves})';
}


}

/// @nodoc
abstract mixin class $ArrestResponseModelCopyWith<$Res>  {
  factory $ArrestResponseModelCopyWith(ArrestResponseModel value, $Res Function(ArrestResponseModel) _then) = _$ArrestResponseModelCopyWithImpl;
@useResult
$Res call({
 String robberNickname, int remainingThieves
});




}
/// @nodoc
class _$ArrestResponseModelCopyWithImpl<$Res>
    implements $ArrestResponseModelCopyWith<$Res> {
  _$ArrestResponseModelCopyWithImpl(this._self, this._then);

  final ArrestResponseModel _self;
  final $Res Function(ArrestResponseModel) _then;

/// Create a copy of ArrestResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? robberNickname = null,Object? remainingThieves = null,}) {
  return _then(ArrestResponseModel(
robberNickname: null == robberNickname ? _self.robberNickname : robberNickname // ignore: cast_nullable_to_non_nullable
as String,remainingThieves: null == remainingThieves ? _self.remainingThieves : remainingThieves // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ArrestResponseModel].
extension ArrestResponseModelPatterns on ArrestResponseModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ArrestResponseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ArrestResponseModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ArrestResponseModel value)  $default,){
final _that = this;
switch (_that) {
case _ArrestResponseModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ArrestResponseModel value)?  $default,){
final _that = this;
switch (_that) {
case _ArrestResponseModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String robberNickname,  int remainingThieves)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ArrestResponseModel() when $default != null:
return $default(_that.robberNickname,_that.remainingThieves);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String robberNickname,  int remainingThieves)  $default,) {final _that = this;
switch (_that) {
case _ArrestResponseModel():
return $default(_that.robberNickname,_that.remainingThieves);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String robberNickname,  int remainingThieves)?  $default,) {final _that = this;
switch (_that) {
case _ArrestResponseModel() when $default != null:
return $default(_that.robberNickname,_that.remainingThieves);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ArrestResponseModel implements ArrestResponseModel {
  const _ArrestResponseModel({required this.robberNickname, required this.remainingThieves});
  factory _ArrestResponseModel.fromJson(Map<String, dynamic> json) => _$ArrestResponseModelFromJson(json);

@override final  String robberNickname;
@override final  int remainingThieves;

/// Create a copy of ArrestResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ArrestResponseModelCopyWith<_ArrestResponseModel> get copyWith => __$ArrestResponseModelCopyWithImpl<_ArrestResponseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ArrestResponseModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ArrestResponseModel&&(identical(other.robberNickname, robberNickname) || other.robberNickname == robberNickname)&&(identical(other.remainingThieves, remainingThieves) || other.remainingThieves == remainingThieves));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,robberNickname,remainingThieves);
}

@override
String toString() {
    return 'ArrestResponseModel(robberNickname: $robberNickname, remainingThieves: $remainingThieves)';
}


}

/// @nodoc
abstract mixin class _$ArrestResponseModelCopyWith<$Res> implements $ArrestResponseModelCopyWith<$Res> {
  factory _$ArrestResponseModelCopyWith(_ArrestResponseModel value, $Res Function(_ArrestResponseModel) _then) = __$ArrestResponseModelCopyWithImpl;
@override @useResult
$Res call({
 String robberNickname, int remainingThieves
});




}
/// @nodoc
class __$ArrestResponseModelCopyWithImpl<$Res>
    implements _$ArrestResponseModelCopyWith<$Res> {
  __$ArrestResponseModelCopyWithImpl(this._self, this._then);

  final _ArrestResponseModel _self;
  final $Res Function(_ArrestResponseModel) _then;

/// Create a copy of ArrestResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? robberNickname = null,Object? remainingThieves = null,}) {
  return _then(_ArrestResponseModel(
robberNickname: null == robberNickname ? _self.robberNickname : robberNickname // ignore: cast_nullable_to_non_nullable
as String,remainingThieves: null == remainingThieves ? _self.remainingThieves : remainingThieves // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
