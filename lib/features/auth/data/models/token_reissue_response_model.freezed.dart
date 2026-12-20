// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'token_reissue_response_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TokenReissueResponseModel {

/// JWT 토큰 (Access + Refresh)
 TokensModel get tokens;
/// Create a copy of TokenReissueResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TokenReissueResponseModelCopyWith<TokenReissueResponseModel> get copyWith => _$TokenReissueResponseModelCopyWithImpl<TokenReissueResponseModel>(this as TokenReissueResponseModel, _$identity);

  /// Serializes this TokenReissueResponseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TokenReissueResponseModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TokenReissueResponseModel&&(identical(other.tokens, _this.tokens) || other.tokens == _this.tokens));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TokenReissueResponseModel;
  return Object.hash(runtimeType,_this.tokens);
}

@override
String toString() {
  final _this = this as TokenReissueResponseModel;
  return 'TokenReissueResponseModel(tokens: ${_this.tokens})';
}


}

/// @nodoc
abstract mixin class $TokenReissueResponseModelCopyWith<$Res>  {
  factory $TokenReissueResponseModelCopyWith(TokenReissueResponseModel value, $Res Function(TokenReissueResponseModel) _then) = _$TokenReissueResponseModelCopyWithImpl;
@useResult
$Res call({
 TokensModel tokens
});


$TokensModelCopyWith<$Res> get tokens;

}
/// @nodoc
class _$TokenReissueResponseModelCopyWithImpl<$Res>
    implements $TokenReissueResponseModelCopyWith<$Res> {
  _$TokenReissueResponseModelCopyWithImpl(this._self, this._then);

  final TokenReissueResponseModel _self;
  final $Res Function(TokenReissueResponseModel) _then;

/// Create a copy of TokenReissueResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? tokens = null,}) {
  return _then(TokenReissueResponseModel(
tokens: null == tokens ? _self.tokens : tokens // ignore: cast_nullable_to_non_nullable
as TokensModel,
  ));
}
/// Create a copy of TokenReissueResponseModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TokensModelCopyWith<$Res> get tokens {
  
  return $TokensModelCopyWith<$Res>(_self.tokens, (value) {
    return _then(_self.copyWith(tokens: value));
  });
}
}


/// Adds pattern-matching-related methods to [TokenReissueResponseModel].
extension TokenReissueResponseModelPatterns on TokenReissueResponseModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TokenReissueResponseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TokenReissueResponseModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TokenReissueResponseModel value)  $default,){
final _that = this;
switch (_that) {
case _TokenReissueResponseModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TokenReissueResponseModel value)?  $default,){
final _that = this;
switch (_that) {
case _TokenReissueResponseModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( TokensModel tokens)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TokenReissueResponseModel() when $default != null:
return $default(_that.tokens);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( TokensModel tokens)  $default,) {final _that = this;
switch (_that) {
case _TokenReissueResponseModel():
return $default(_that.tokens);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( TokensModel tokens)?  $default,) {final _that = this;
switch (_that) {
case _TokenReissueResponseModel() when $default != null:
return $default(_that.tokens);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TokenReissueResponseModel implements TokenReissueResponseModel {
  const _TokenReissueResponseModel({required this.tokens});
  factory _TokenReissueResponseModel.fromJson(Map<String, dynamic> json) => _$TokenReissueResponseModelFromJson(json);

/// JWT 토큰 (Access + Refresh)
@override final  TokensModel tokens;

/// Create a copy of TokenReissueResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TokenReissueResponseModelCopyWith<_TokenReissueResponseModel> get copyWith => __$TokenReissueResponseModelCopyWithImpl<_TokenReissueResponseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TokenReissueResponseModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TokenReissueResponseModel&&(identical(other.tokens, tokens) || other.tokens == tokens));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,tokens);
}

@override
String toString() {
    return 'TokenReissueResponseModel(tokens: $tokens)';
}


}

/// @nodoc
abstract mixin class _$TokenReissueResponseModelCopyWith<$Res> implements $TokenReissueResponseModelCopyWith<$Res> {
  factory _$TokenReissueResponseModelCopyWith(_TokenReissueResponseModel value, $Res Function(_TokenReissueResponseModel) _then) = __$TokenReissueResponseModelCopyWithImpl;
@override @useResult
$Res call({
 TokensModel tokens
});


@override $TokensModelCopyWith<$Res> get tokens;

}
/// @nodoc
class __$TokenReissueResponseModelCopyWithImpl<$Res>
    implements _$TokenReissueResponseModelCopyWith<$Res> {
  __$TokenReissueResponseModelCopyWithImpl(this._self, this._then);

  final _TokenReissueResponseModel _self;
  final $Res Function(_TokenReissueResponseModel) _then;

/// Create a copy of TokenReissueResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? tokens = null,}) {
  return _then(_TokenReissueResponseModel(
tokens: null == tokens ? _self.tokens : tokens // ignore: cast_nullable_to_non_nullable
as TokensModel,
  ));
}

/// Create a copy of TokenReissueResponseModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TokensModelCopyWith<$Res> get tokens {
  
  return $TokensModelCopyWith<$Res>(_self.tokens, (value) {
    return _then(_self.copyWith(tokens: value));
  });
}
}

// dart format on
