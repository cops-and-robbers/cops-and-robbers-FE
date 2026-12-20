// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'nickname_check_response_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$NicknameCheckResponseModel {

/// 사용 가능 여부
 bool get isAvailable;/// 결과 코드 (`AVAILABLE` | `DUPLICATED_NICKNAME` | `BANNED_WORD_NICKNAME`)
///
/// BE #248 배포 전 서버는 보내지 않으므로 nullable이다.
 String? get code;/// 결과 메시지
 String get message;
/// Create a copy of NicknameCheckResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NicknameCheckResponseModelCopyWith<NicknameCheckResponseModel> get copyWith => _$NicknameCheckResponseModelCopyWithImpl<NicknameCheckResponseModel>(this as NicknameCheckResponseModel, _$identity);

  /// Serializes this NicknameCheckResponseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as NicknameCheckResponseModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NicknameCheckResponseModel&&(identical(other.isAvailable, _this.isAvailable) || other.isAvailable == _this.isAvailable)&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.message, _this.message) || other.message == _this.message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as NicknameCheckResponseModel;
  return Object.hash(runtimeType,_this.isAvailable,_this.code,_this.message);
}

@override
String toString() {
  final _this = this as NicknameCheckResponseModel;
  return 'NicknameCheckResponseModel(isAvailable: ${_this.isAvailable}, code: ${_this.code}, message: ${_this.message})';
}


}

/// @nodoc
abstract mixin class $NicknameCheckResponseModelCopyWith<$Res>  {
  factory $NicknameCheckResponseModelCopyWith(NicknameCheckResponseModel value, $Res Function(NicknameCheckResponseModel) _then) = _$NicknameCheckResponseModelCopyWithImpl;
@useResult
$Res call({
 bool isAvailable, String? code, String message
});




}
/// @nodoc
class _$NicknameCheckResponseModelCopyWithImpl<$Res>
    implements $NicknameCheckResponseModelCopyWith<$Res> {
  _$NicknameCheckResponseModelCopyWithImpl(this._self, this._then);

  final NicknameCheckResponseModel _self;
  final $Res Function(NicknameCheckResponseModel) _then;

/// Create a copy of NicknameCheckResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isAvailable = null,Object? code = freezed,Object? message = null,}) {
  return _then(NicknameCheckResponseModel(
isAvailable: null == isAvailable ? _self.isAvailable : isAvailable // ignore: cast_nullable_to_non_nullable
as bool,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [NicknameCheckResponseModel].
extension NicknameCheckResponseModelPatterns on NicknameCheckResponseModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NicknameCheckResponseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NicknameCheckResponseModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NicknameCheckResponseModel value)  $default,){
final _that = this;
switch (_that) {
case _NicknameCheckResponseModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NicknameCheckResponseModel value)?  $default,){
final _that = this;
switch (_that) {
case _NicknameCheckResponseModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isAvailable,  String? code,  String message)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NicknameCheckResponseModel() when $default != null:
return $default(_that.isAvailable,_that.code,_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isAvailable,  String? code,  String message)  $default,) {final _that = this;
switch (_that) {
case _NicknameCheckResponseModel():
return $default(_that.isAvailable,_that.code,_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isAvailable,  String? code,  String message)?  $default,) {final _that = this;
switch (_that) {
case _NicknameCheckResponseModel() when $default != null:
return $default(_that.isAvailable,_that.code,_that.message);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NicknameCheckResponseModel implements NicknameCheckResponseModel {
  const _NicknameCheckResponseModel({required this.isAvailable, this.code, required this.message});
  factory _NicknameCheckResponseModel.fromJson(Map<String, dynamic> json) => _$NicknameCheckResponseModelFromJson(json);

/// 사용 가능 여부
@override final  bool isAvailable;
/// 결과 코드 (`AVAILABLE` | `DUPLICATED_NICKNAME` | `BANNED_WORD_NICKNAME`)
///
/// BE #248 배포 전 서버는 보내지 않으므로 nullable이다.
@override final  String? code;
/// 결과 메시지
@override final  String message;

/// Create a copy of NicknameCheckResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NicknameCheckResponseModelCopyWith<_NicknameCheckResponseModel> get copyWith => __$NicknameCheckResponseModelCopyWithImpl<_NicknameCheckResponseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NicknameCheckResponseModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NicknameCheckResponseModel&&(identical(other.isAvailable, isAvailable) || other.isAvailable == isAvailable)&&(identical(other.code, code) || other.code == code)&&(identical(other.message, message) || other.message == message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,isAvailable,code,message);
}

@override
String toString() {
    return 'NicknameCheckResponseModel(isAvailable: $isAvailable, code: $code, message: $message)';
}


}

/// @nodoc
abstract mixin class _$NicknameCheckResponseModelCopyWith<$Res> implements $NicknameCheckResponseModelCopyWith<$Res> {
  factory _$NicknameCheckResponseModelCopyWith(_NicknameCheckResponseModel value, $Res Function(_NicknameCheckResponseModel) _then) = __$NicknameCheckResponseModelCopyWithImpl;
@override @useResult
$Res call({
 bool isAvailable, String? code, String message
});




}
/// @nodoc
class __$NicknameCheckResponseModelCopyWithImpl<$Res>
    implements _$NicknameCheckResponseModelCopyWith<$Res> {
  __$NicknameCheckResponseModelCopyWithImpl(this._self, this._then);

  final _NicknameCheckResponseModel _self;
  final $Res Function(_NicknameCheckResponseModel) _then;

/// Create a copy of NicknameCheckResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isAvailable = null,Object? code = freezed,Object? message = null,}) {
  return _then(_NicknameCheckResponseModel(
isAvailable: null == isAvailable ? _self.isAvailable : isAvailable // ignore: cast_nullable_to_non_nullable
as bool,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
