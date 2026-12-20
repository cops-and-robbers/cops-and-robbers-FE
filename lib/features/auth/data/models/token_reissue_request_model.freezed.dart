// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'token_reissue_request_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TokenReissueRequestModel {

/// Refresh Token
 String get refreshToken;
/// Create a copy of TokenReissueRequestModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TokenReissueRequestModelCopyWith<TokenReissueRequestModel> get copyWith => _$TokenReissueRequestModelCopyWithImpl<TokenReissueRequestModel>(this as TokenReissueRequestModel, _$identity);

  /// Serializes this TokenReissueRequestModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TokenReissueRequestModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TokenReissueRequestModel&&(identical(other.refreshToken, _this.refreshToken) || other.refreshToken == _this.refreshToken));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TokenReissueRequestModel;
  return Object.hash(runtimeType,_this.refreshToken);
}

@override
String toString() {
  final _this = this as TokenReissueRequestModel;
  return 'TokenReissueRequestModel(refreshToken: ${_this.refreshToken})';
}


}

/// @nodoc
abstract mixin class $TokenReissueRequestModelCopyWith<$Res>  {
  factory $TokenReissueRequestModelCopyWith(TokenReissueRequestModel value, $Res Function(TokenReissueRequestModel) _then) = _$TokenReissueRequestModelCopyWithImpl;
@useResult
$Res call({
 String refreshToken
});




}
/// @nodoc
class _$TokenReissueRequestModelCopyWithImpl<$Res>
    implements $TokenReissueRequestModelCopyWith<$Res> {
  _$TokenReissueRequestModelCopyWithImpl(this._self, this._then);

  final TokenReissueRequestModel _self;
  final $Res Function(TokenReissueRequestModel) _then;

/// Create a copy of TokenReissueRequestModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? refreshToken = null,}) {
  return _then(TokenReissueRequestModel(
refreshToken: null == refreshToken ? _self.refreshToken : refreshToken // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [TokenReissueRequestModel].
extension TokenReissueRequestModelPatterns on TokenReissueRequestModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TokenReissueRequestModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TokenReissueRequestModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TokenReissueRequestModel value)  $default,){
final _that = this;
switch (_that) {
case _TokenReissueRequestModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TokenReissueRequestModel value)?  $default,){
final _that = this;
switch (_that) {
case _TokenReissueRequestModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String refreshToken)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TokenReissueRequestModel() when $default != null:
return $default(_that.refreshToken);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String refreshToken)  $default,) {final _that = this;
switch (_that) {
case _TokenReissueRequestModel():
return $default(_that.refreshToken);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String refreshToken)?  $default,) {final _that = this;
switch (_that) {
case _TokenReissueRequestModel() when $default != null:
return $default(_that.refreshToken);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TokenReissueRequestModel implements TokenReissueRequestModel {
  const _TokenReissueRequestModel({required this.refreshToken});
  factory _TokenReissueRequestModel.fromJson(Map<String, dynamic> json) => _$TokenReissueRequestModelFromJson(json);

/// Refresh Token
@override final  String refreshToken;

/// Create a copy of TokenReissueRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TokenReissueRequestModelCopyWith<_TokenReissueRequestModel> get copyWith => __$TokenReissueRequestModelCopyWithImpl<_TokenReissueRequestModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TokenReissueRequestModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TokenReissueRequestModel&&(identical(other.refreshToken, refreshToken) || other.refreshToken == refreshToken));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,refreshToken);
}

@override
String toString() {
    return 'TokenReissueRequestModel(refreshToken: $refreshToken)';
}


}

/// @nodoc
abstract mixin class _$TokenReissueRequestModelCopyWith<$Res> implements $TokenReissueRequestModelCopyWith<$Res> {
  factory _$TokenReissueRequestModelCopyWith(_TokenReissueRequestModel value, $Res Function(_TokenReissueRequestModel) _then) = __$TokenReissueRequestModelCopyWithImpl;
@override @useResult
$Res call({
 String refreshToken
});




}
/// @nodoc
class __$TokenReissueRequestModelCopyWithImpl<$Res>
    implements _$TokenReissueRequestModelCopyWith<$Res> {
  __$TokenReissueRequestModelCopyWithImpl(this._self, this._then);

  final _TokenReissueRequestModel _self;
  final $Res Function(_TokenReissueRequestModel) _then;

/// Create a copy of TokenReissueRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? refreshToken = null,}) {
  return _then(_TokenReissueRequestModel(
refreshToken: null == refreshToken ? _self.refreshToken : refreshToken // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
