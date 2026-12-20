// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'game_push_agreement_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GamePushAgreementResponseModel {

 bool get allowGamePush;
/// Create a copy of GamePushAgreementResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GamePushAgreementResponseModelCopyWith<GamePushAgreementResponseModel> get copyWith => _$GamePushAgreementResponseModelCopyWithImpl<GamePushAgreementResponseModel>(this as GamePushAgreementResponseModel, _$identity);

  /// Serializes this GamePushAgreementResponseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as GamePushAgreementResponseModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GamePushAgreementResponseModel&&(identical(other.allowGamePush, _this.allowGamePush) || other.allowGamePush == _this.allowGamePush));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as GamePushAgreementResponseModel;
  return Object.hash(runtimeType,_this.allowGamePush);
}

@override
String toString() {
  final _this = this as GamePushAgreementResponseModel;
  return 'GamePushAgreementResponseModel(allowGamePush: ${_this.allowGamePush})';
}


}

/// @nodoc
abstract mixin class $GamePushAgreementResponseModelCopyWith<$Res>  {
  factory $GamePushAgreementResponseModelCopyWith(GamePushAgreementResponseModel value, $Res Function(GamePushAgreementResponseModel) _then) = _$GamePushAgreementResponseModelCopyWithImpl;
@useResult
$Res call({
 bool allowGamePush
});




}
/// @nodoc
class _$GamePushAgreementResponseModelCopyWithImpl<$Res>
    implements $GamePushAgreementResponseModelCopyWith<$Res> {
  _$GamePushAgreementResponseModelCopyWithImpl(this._self, this._then);

  final GamePushAgreementResponseModel _self;
  final $Res Function(GamePushAgreementResponseModel) _then;

/// Create a copy of GamePushAgreementResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? allowGamePush = null,}) {
  return _then(GamePushAgreementResponseModel(
allowGamePush: null == allowGamePush ? _self.allowGamePush : allowGamePush // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [GamePushAgreementResponseModel].
extension GamePushAgreementResponseModelPatterns on GamePushAgreementResponseModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GamePushAgreementResponseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GamePushAgreementResponseModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GamePushAgreementResponseModel value)  $default,){
final _that = this;
switch (_that) {
case _GamePushAgreementResponseModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GamePushAgreementResponseModel value)?  $default,){
final _that = this;
switch (_that) {
case _GamePushAgreementResponseModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool allowGamePush)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GamePushAgreementResponseModel() when $default != null:
return $default(_that.allowGamePush);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool allowGamePush)  $default,) {final _that = this;
switch (_that) {
case _GamePushAgreementResponseModel():
return $default(_that.allowGamePush);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool allowGamePush)?  $default,) {final _that = this;
switch (_that) {
case _GamePushAgreementResponseModel() when $default != null:
return $default(_that.allowGamePush);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GamePushAgreementResponseModel implements GamePushAgreementResponseModel {
  const _GamePushAgreementResponseModel({required this.allowGamePush});
  factory _GamePushAgreementResponseModel.fromJson(Map<String, dynamic> json) => _$GamePushAgreementResponseModelFromJson(json);

@override final  bool allowGamePush;

/// Create a copy of GamePushAgreementResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GamePushAgreementResponseModelCopyWith<_GamePushAgreementResponseModel> get copyWith => __$GamePushAgreementResponseModelCopyWithImpl<_GamePushAgreementResponseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GamePushAgreementResponseModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GamePushAgreementResponseModel&&(identical(other.allowGamePush, allowGamePush) || other.allowGamePush == allowGamePush));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,allowGamePush);
}

@override
String toString() {
    return 'GamePushAgreementResponseModel(allowGamePush: $allowGamePush)';
}


}

/// @nodoc
abstract mixin class _$GamePushAgreementResponseModelCopyWith<$Res> implements $GamePushAgreementResponseModelCopyWith<$Res> {
  factory _$GamePushAgreementResponseModelCopyWith(_GamePushAgreementResponseModel value, $Res Function(_GamePushAgreementResponseModel) _then) = __$GamePushAgreementResponseModelCopyWithImpl;
@override @useResult
$Res call({
 bool allowGamePush
});




}
/// @nodoc
class __$GamePushAgreementResponseModelCopyWithImpl<$Res>
    implements _$GamePushAgreementResponseModelCopyWith<$Res> {
  __$GamePushAgreementResponseModelCopyWithImpl(this._self, this._then);

  final _GamePushAgreementResponseModel _self;
  final $Res Function(_GamePushAgreementResponseModel) _then;

/// Create a copy of GamePushAgreementResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? allowGamePush = null,}) {
  return _then(_GamePushAgreementResponseModel(
allowGamePush: null == allowGamePush ? _self.allowGamePush : allowGamePush // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$GamePushAgreementRequestModel {

 bool get allowGamePush;
/// Create a copy of GamePushAgreementRequestModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GamePushAgreementRequestModelCopyWith<GamePushAgreementRequestModel> get copyWith => _$GamePushAgreementRequestModelCopyWithImpl<GamePushAgreementRequestModel>(this as GamePushAgreementRequestModel, _$identity);

  /// Serializes this GamePushAgreementRequestModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as GamePushAgreementRequestModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GamePushAgreementRequestModel&&(identical(other.allowGamePush, _this.allowGamePush) || other.allowGamePush == _this.allowGamePush));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as GamePushAgreementRequestModel;
  return Object.hash(runtimeType,_this.allowGamePush);
}

@override
String toString() {
  final _this = this as GamePushAgreementRequestModel;
  return 'GamePushAgreementRequestModel(allowGamePush: ${_this.allowGamePush})';
}


}

/// @nodoc
abstract mixin class $GamePushAgreementRequestModelCopyWith<$Res>  {
  factory $GamePushAgreementRequestModelCopyWith(GamePushAgreementRequestModel value, $Res Function(GamePushAgreementRequestModel) _then) = _$GamePushAgreementRequestModelCopyWithImpl;
@useResult
$Res call({
 bool allowGamePush
});




}
/// @nodoc
class _$GamePushAgreementRequestModelCopyWithImpl<$Res>
    implements $GamePushAgreementRequestModelCopyWith<$Res> {
  _$GamePushAgreementRequestModelCopyWithImpl(this._self, this._then);

  final GamePushAgreementRequestModel _self;
  final $Res Function(GamePushAgreementRequestModel) _then;

/// Create a copy of GamePushAgreementRequestModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? allowGamePush = null,}) {
  return _then(GamePushAgreementRequestModel(
allowGamePush: null == allowGamePush ? _self.allowGamePush : allowGamePush // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [GamePushAgreementRequestModel].
extension GamePushAgreementRequestModelPatterns on GamePushAgreementRequestModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GamePushAgreementRequestModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GamePushAgreementRequestModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GamePushAgreementRequestModel value)  $default,){
final _that = this;
switch (_that) {
case _GamePushAgreementRequestModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GamePushAgreementRequestModel value)?  $default,){
final _that = this;
switch (_that) {
case _GamePushAgreementRequestModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool allowGamePush)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GamePushAgreementRequestModel() when $default != null:
return $default(_that.allowGamePush);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool allowGamePush)  $default,) {final _that = this;
switch (_that) {
case _GamePushAgreementRequestModel():
return $default(_that.allowGamePush);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool allowGamePush)?  $default,) {final _that = this;
switch (_that) {
case _GamePushAgreementRequestModel() when $default != null:
return $default(_that.allowGamePush);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GamePushAgreementRequestModel implements GamePushAgreementRequestModel {
  const _GamePushAgreementRequestModel({required this.allowGamePush});
  factory _GamePushAgreementRequestModel.fromJson(Map<String, dynamic> json) => _$GamePushAgreementRequestModelFromJson(json);

@override final  bool allowGamePush;

/// Create a copy of GamePushAgreementRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GamePushAgreementRequestModelCopyWith<_GamePushAgreementRequestModel> get copyWith => __$GamePushAgreementRequestModelCopyWithImpl<_GamePushAgreementRequestModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GamePushAgreementRequestModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GamePushAgreementRequestModel&&(identical(other.allowGamePush, allowGamePush) || other.allowGamePush == allowGamePush));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,allowGamePush);
}

@override
String toString() {
    return 'GamePushAgreementRequestModel(allowGamePush: $allowGamePush)';
}


}

/// @nodoc
abstract mixin class _$GamePushAgreementRequestModelCopyWith<$Res> implements $GamePushAgreementRequestModelCopyWith<$Res> {
  factory _$GamePushAgreementRequestModelCopyWith(_GamePushAgreementRequestModel value, $Res Function(_GamePushAgreementRequestModel) _then) = __$GamePushAgreementRequestModelCopyWithImpl;
@override @useResult
$Res call({
 bool allowGamePush
});




}
/// @nodoc
class __$GamePushAgreementRequestModelCopyWithImpl<$Res>
    implements _$GamePushAgreementRequestModelCopyWith<$Res> {
  __$GamePushAgreementRequestModelCopyWithImpl(this._self, this._then);

  final _GamePushAgreementRequestModel _self;
  final $Res Function(_GamePushAgreementRequestModel) _then;

/// Create a copy of GamePushAgreementRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? allowGamePush = null,}) {
  return _then(_GamePushAgreementRequestModel(
allowGamePush: null == allowGamePush ? _self.allowGamePush : allowGamePush // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
