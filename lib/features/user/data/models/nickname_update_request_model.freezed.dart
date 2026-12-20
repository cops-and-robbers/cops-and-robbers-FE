// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'nickname_update_request_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$NicknameUpdateRequestModel {

/// 변경할 닉네임 (최대 10자)
 String get nickname;
/// Create a copy of NicknameUpdateRequestModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NicknameUpdateRequestModelCopyWith<NicknameUpdateRequestModel> get copyWith => _$NicknameUpdateRequestModelCopyWithImpl<NicknameUpdateRequestModel>(this as NicknameUpdateRequestModel, _$identity);

  /// Serializes this NicknameUpdateRequestModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as NicknameUpdateRequestModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NicknameUpdateRequestModel&&(identical(other.nickname, _this.nickname) || other.nickname == _this.nickname));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as NicknameUpdateRequestModel;
  return Object.hash(runtimeType,_this.nickname);
}

@override
String toString() {
  final _this = this as NicknameUpdateRequestModel;
  return 'NicknameUpdateRequestModel(nickname: ${_this.nickname})';
}


}

/// @nodoc
abstract mixin class $NicknameUpdateRequestModelCopyWith<$Res>  {
  factory $NicknameUpdateRequestModelCopyWith(NicknameUpdateRequestModel value, $Res Function(NicknameUpdateRequestModel) _then) = _$NicknameUpdateRequestModelCopyWithImpl;
@useResult
$Res call({
 String nickname
});




}
/// @nodoc
class _$NicknameUpdateRequestModelCopyWithImpl<$Res>
    implements $NicknameUpdateRequestModelCopyWith<$Res> {
  _$NicknameUpdateRequestModelCopyWithImpl(this._self, this._then);

  final NicknameUpdateRequestModel _self;
  final $Res Function(NicknameUpdateRequestModel) _then;

/// Create a copy of NicknameUpdateRequestModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? nickname = null,}) {
  return _then(NicknameUpdateRequestModel(
nickname: null == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [NicknameUpdateRequestModel].
extension NicknameUpdateRequestModelPatterns on NicknameUpdateRequestModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NicknameUpdateRequestModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NicknameUpdateRequestModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NicknameUpdateRequestModel value)  $default,){
final _that = this;
switch (_that) {
case _NicknameUpdateRequestModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NicknameUpdateRequestModel value)?  $default,){
final _that = this;
switch (_that) {
case _NicknameUpdateRequestModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String nickname)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NicknameUpdateRequestModel() when $default != null:
return $default(_that.nickname);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String nickname)  $default,) {final _that = this;
switch (_that) {
case _NicknameUpdateRequestModel():
return $default(_that.nickname);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String nickname)?  $default,) {final _that = this;
switch (_that) {
case _NicknameUpdateRequestModel() when $default != null:
return $default(_that.nickname);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NicknameUpdateRequestModel implements NicknameUpdateRequestModel {
  const _NicknameUpdateRequestModel({required this.nickname});
  factory _NicknameUpdateRequestModel.fromJson(Map<String, dynamic> json) => _$NicknameUpdateRequestModelFromJson(json);

/// 변경할 닉네임 (최대 10자)
@override final  String nickname;

/// Create a copy of NicknameUpdateRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NicknameUpdateRequestModelCopyWith<_NicknameUpdateRequestModel> get copyWith => __$NicknameUpdateRequestModelCopyWithImpl<_NicknameUpdateRequestModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NicknameUpdateRequestModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NicknameUpdateRequestModel&&(identical(other.nickname, nickname) || other.nickname == nickname));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,nickname);
}

@override
String toString() {
    return 'NicknameUpdateRequestModel(nickname: $nickname)';
}


}

/// @nodoc
abstract mixin class _$NicknameUpdateRequestModelCopyWith<$Res> implements $NicknameUpdateRequestModelCopyWith<$Res> {
  factory _$NicknameUpdateRequestModelCopyWith(_NicknameUpdateRequestModel value, $Res Function(_NicknameUpdateRequestModel) _then) = __$NicknameUpdateRequestModelCopyWithImpl;
@override @useResult
$Res call({
 String nickname
});




}
/// @nodoc
class __$NicknameUpdateRequestModelCopyWithImpl<$Res>
    implements _$NicknameUpdateRequestModelCopyWith<$Res> {
  __$NicknameUpdateRequestModelCopyWithImpl(this._self, this._then);

  final _NicknameUpdateRequestModel _self;
  final $Res Function(_NicknameUpdateRequestModel) _then;

/// Create a copy of NicknameUpdateRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? nickname = null,}) {
  return _then(_NicknameUpdateRequestModel(
nickname: null == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
