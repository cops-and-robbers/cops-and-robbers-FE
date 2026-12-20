// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'community_push_agreement_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CommunityPushAgreementResponseModel {

 bool get allowCommunityPush;
/// Create a copy of CommunityPushAgreementResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommunityPushAgreementResponseModelCopyWith<CommunityPushAgreementResponseModel> get copyWith => _$CommunityPushAgreementResponseModelCopyWithImpl<CommunityPushAgreementResponseModel>(this as CommunityPushAgreementResponseModel, _$identity);

  /// Serializes this CommunityPushAgreementResponseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CommunityPushAgreementResponseModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CommunityPushAgreementResponseModel&&(identical(other.allowCommunityPush, _this.allowCommunityPush) || other.allowCommunityPush == _this.allowCommunityPush));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CommunityPushAgreementResponseModel;
  return Object.hash(runtimeType,_this.allowCommunityPush);
}

@override
String toString() {
  final _this = this as CommunityPushAgreementResponseModel;
  return 'CommunityPushAgreementResponseModel(allowCommunityPush: ${_this.allowCommunityPush})';
}


}

/// @nodoc
abstract mixin class $CommunityPushAgreementResponseModelCopyWith<$Res>  {
  factory $CommunityPushAgreementResponseModelCopyWith(CommunityPushAgreementResponseModel value, $Res Function(CommunityPushAgreementResponseModel) _then) = _$CommunityPushAgreementResponseModelCopyWithImpl;
@useResult
$Res call({
 bool allowCommunityPush
});




}
/// @nodoc
class _$CommunityPushAgreementResponseModelCopyWithImpl<$Res>
    implements $CommunityPushAgreementResponseModelCopyWith<$Res> {
  _$CommunityPushAgreementResponseModelCopyWithImpl(this._self, this._then);

  final CommunityPushAgreementResponseModel _self;
  final $Res Function(CommunityPushAgreementResponseModel) _then;

/// Create a copy of CommunityPushAgreementResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? allowCommunityPush = null,}) {
  return _then(CommunityPushAgreementResponseModel(
allowCommunityPush: null == allowCommunityPush ? _self.allowCommunityPush : allowCommunityPush // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [CommunityPushAgreementResponseModel].
extension CommunityPushAgreementResponseModelPatterns on CommunityPushAgreementResponseModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CommunityPushAgreementResponseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CommunityPushAgreementResponseModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CommunityPushAgreementResponseModel value)  $default,){
final _that = this;
switch (_that) {
case _CommunityPushAgreementResponseModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CommunityPushAgreementResponseModel value)?  $default,){
final _that = this;
switch (_that) {
case _CommunityPushAgreementResponseModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool allowCommunityPush)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CommunityPushAgreementResponseModel() when $default != null:
return $default(_that.allowCommunityPush);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool allowCommunityPush)  $default,) {final _that = this;
switch (_that) {
case _CommunityPushAgreementResponseModel():
return $default(_that.allowCommunityPush);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool allowCommunityPush)?  $default,) {final _that = this;
switch (_that) {
case _CommunityPushAgreementResponseModel() when $default != null:
return $default(_that.allowCommunityPush);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CommunityPushAgreementResponseModel implements CommunityPushAgreementResponseModel {
  const _CommunityPushAgreementResponseModel({this.allowCommunityPush = true});
  factory _CommunityPushAgreementResponseModel.fromJson(Map<String, dynamic> json) => _$CommunityPushAgreementResponseModelFromJson(json);

@override@JsonKey() final  bool allowCommunityPush;

/// Create a copy of CommunityPushAgreementResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CommunityPushAgreementResponseModelCopyWith<_CommunityPushAgreementResponseModel> get copyWith => __$CommunityPushAgreementResponseModelCopyWithImpl<_CommunityPushAgreementResponseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CommunityPushAgreementResponseModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CommunityPushAgreementResponseModel&&(identical(other.allowCommunityPush, allowCommunityPush) || other.allowCommunityPush == allowCommunityPush));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,allowCommunityPush);
}

@override
String toString() {
    return 'CommunityPushAgreementResponseModel(allowCommunityPush: $allowCommunityPush)';
}


}

/// @nodoc
abstract mixin class _$CommunityPushAgreementResponseModelCopyWith<$Res> implements $CommunityPushAgreementResponseModelCopyWith<$Res> {
  factory _$CommunityPushAgreementResponseModelCopyWith(_CommunityPushAgreementResponseModel value, $Res Function(_CommunityPushAgreementResponseModel) _then) = __$CommunityPushAgreementResponseModelCopyWithImpl;
@override @useResult
$Res call({
 bool allowCommunityPush
});




}
/// @nodoc
class __$CommunityPushAgreementResponseModelCopyWithImpl<$Res>
    implements _$CommunityPushAgreementResponseModelCopyWith<$Res> {
  __$CommunityPushAgreementResponseModelCopyWithImpl(this._self, this._then);

  final _CommunityPushAgreementResponseModel _self;
  final $Res Function(_CommunityPushAgreementResponseModel) _then;

/// Create a copy of CommunityPushAgreementResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? allowCommunityPush = null,}) {
  return _then(_CommunityPushAgreementResponseModel(
allowCommunityPush: null == allowCommunityPush ? _self.allowCommunityPush : allowCommunityPush // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$CommunityPushAgreementRequestModel {

 bool get allowCommunityPush;
/// Create a copy of CommunityPushAgreementRequestModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommunityPushAgreementRequestModelCopyWith<CommunityPushAgreementRequestModel> get copyWith => _$CommunityPushAgreementRequestModelCopyWithImpl<CommunityPushAgreementRequestModel>(this as CommunityPushAgreementRequestModel, _$identity);

  /// Serializes this CommunityPushAgreementRequestModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CommunityPushAgreementRequestModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CommunityPushAgreementRequestModel&&(identical(other.allowCommunityPush, _this.allowCommunityPush) || other.allowCommunityPush == _this.allowCommunityPush));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CommunityPushAgreementRequestModel;
  return Object.hash(runtimeType,_this.allowCommunityPush);
}

@override
String toString() {
  final _this = this as CommunityPushAgreementRequestModel;
  return 'CommunityPushAgreementRequestModel(allowCommunityPush: ${_this.allowCommunityPush})';
}


}

/// @nodoc
abstract mixin class $CommunityPushAgreementRequestModelCopyWith<$Res>  {
  factory $CommunityPushAgreementRequestModelCopyWith(CommunityPushAgreementRequestModel value, $Res Function(CommunityPushAgreementRequestModel) _then) = _$CommunityPushAgreementRequestModelCopyWithImpl;
@useResult
$Res call({
 bool allowCommunityPush
});




}
/// @nodoc
class _$CommunityPushAgreementRequestModelCopyWithImpl<$Res>
    implements $CommunityPushAgreementRequestModelCopyWith<$Res> {
  _$CommunityPushAgreementRequestModelCopyWithImpl(this._self, this._then);

  final CommunityPushAgreementRequestModel _self;
  final $Res Function(CommunityPushAgreementRequestModel) _then;

/// Create a copy of CommunityPushAgreementRequestModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? allowCommunityPush = null,}) {
  return _then(CommunityPushAgreementRequestModel(
allowCommunityPush: null == allowCommunityPush ? _self.allowCommunityPush : allowCommunityPush // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [CommunityPushAgreementRequestModel].
extension CommunityPushAgreementRequestModelPatterns on CommunityPushAgreementRequestModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CommunityPushAgreementRequestModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CommunityPushAgreementRequestModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CommunityPushAgreementRequestModel value)  $default,){
final _that = this;
switch (_that) {
case _CommunityPushAgreementRequestModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CommunityPushAgreementRequestModel value)?  $default,){
final _that = this;
switch (_that) {
case _CommunityPushAgreementRequestModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool allowCommunityPush)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CommunityPushAgreementRequestModel() when $default != null:
return $default(_that.allowCommunityPush);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool allowCommunityPush)  $default,) {final _that = this;
switch (_that) {
case _CommunityPushAgreementRequestModel():
return $default(_that.allowCommunityPush);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool allowCommunityPush)?  $default,) {final _that = this;
switch (_that) {
case _CommunityPushAgreementRequestModel() when $default != null:
return $default(_that.allowCommunityPush);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CommunityPushAgreementRequestModel implements CommunityPushAgreementRequestModel {
  const _CommunityPushAgreementRequestModel({required this.allowCommunityPush});
  factory _CommunityPushAgreementRequestModel.fromJson(Map<String, dynamic> json) => _$CommunityPushAgreementRequestModelFromJson(json);

@override final  bool allowCommunityPush;

/// Create a copy of CommunityPushAgreementRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CommunityPushAgreementRequestModelCopyWith<_CommunityPushAgreementRequestModel> get copyWith => __$CommunityPushAgreementRequestModelCopyWithImpl<_CommunityPushAgreementRequestModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CommunityPushAgreementRequestModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CommunityPushAgreementRequestModel&&(identical(other.allowCommunityPush, allowCommunityPush) || other.allowCommunityPush == allowCommunityPush));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,allowCommunityPush);
}

@override
String toString() {
    return 'CommunityPushAgreementRequestModel(allowCommunityPush: $allowCommunityPush)';
}


}

/// @nodoc
abstract mixin class _$CommunityPushAgreementRequestModelCopyWith<$Res> implements $CommunityPushAgreementRequestModelCopyWith<$Res> {
  factory _$CommunityPushAgreementRequestModelCopyWith(_CommunityPushAgreementRequestModel value, $Res Function(_CommunityPushAgreementRequestModel) _then) = __$CommunityPushAgreementRequestModelCopyWithImpl;
@override @useResult
$Res call({
 bool allowCommunityPush
});




}
/// @nodoc
class __$CommunityPushAgreementRequestModelCopyWithImpl<$Res>
    implements _$CommunityPushAgreementRequestModelCopyWith<$Res> {
  __$CommunityPushAgreementRequestModelCopyWithImpl(this._self, this._then);

  final _CommunityPushAgreementRequestModel _self;
  final $Res Function(_CommunityPushAgreementRequestModel) _then;

/// Create a copy of CommunityPushAgreementRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? allowCommunityPush = null,}) {
  return _then(_CommunityPushAgreementRequestModel(
allowCommunityPush: null == allowCommunityPush ? _self.allowCommunityPush : allowCommunityPush // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
