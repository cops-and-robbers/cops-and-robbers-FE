// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'agreement_request_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AgreementRequestModel {

/// 이용약관 동의 여부 (필수)
 bool get termsOfService;/// 개인정보 처리방침 동의 여부 (필수)
 bool get privacyPolicy;/// 위치정보 이용약관 동의 여부 (필수)
 bool get locationTerms;/// 마케팅 수신 동의 여부 (선택)
 bool get marketing;
/// Create a copy of AgreementRequestModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AgreementRequestModelCopyWith<AgreementRequestModel> get copyWith => _$AgreementRequestModelCopyWithImpl<AgreementRequestModel>(this as AgreementRequestModel, _$identity);

  /// Serializes this AgreementRequestModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AgreementRequestModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AgreementRequestModel&&(identical(other.termsOfService, _this.termsOfService) || other.termsOfService == _this.termsOfService)&&(identical(other.privacyPolicy, _this.privacyPolicy) || other.privacyPolicy == _this.privacyPolicy)&&(identical(other.locationTerms, _this.locationTerms) || other.locationTerms == _this.locationTerms)&&(identical(other.marketing, _this.marketing) || other.marketing == _this.marketing));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AgreementRequestModel;
  return Object.hash(runtimeType,_this.termsOfService,_this.privacyPolicy,_this.locationTerms,_this.marketing);
}

@override
String toString() {
  final _this = this as AgreementRequestModel;
  return 'AgreementRequestModel(termsOfService: ${_this.termsOfService}, privacyPolicy: ${_this.privacyPolicy}, locationTerms: ${_this.locationTerms}, marketing: ${_this.marketing})';
}


}

/// @nodoc
abstract mixin class $AgreementRequestModelCopyWith<$Res>  {
  factory $AgreementRequestModelCopyWith(AgreementRequestModel value, $Res Function(AgreementRequestModel) _then) = _$AgreementRequestModelCopyWithImpl;
@useResult
$Res call({
 bool termsOfService, bool privacyPolicy, bool locationTerms, bool marketing
});




}
/// @nodoc
class _$AgreementRequestModelCopyWithImpl<$Res>
    implements $AgreementRequestModelCopyWith<$Res> {
  _$AgreementRequestModelCopyWithImpl(this._self, this._then);

  final AgreementRequestModel _self;
  final $Res Function(AgreementRequestModel) _then;

/// Create a copy of AgreementRequestModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? termsOfService = null,Object? privacyPolicy = null,Object? locationTerms = null,Object? marketing = null,}) {
  return _then(AgreementRequestModel(
termsOfService: null == termsOfService ? _self.termsOfService : termsOfService // ignore: cast_nullable_to_non_nullable
as bool,privacyPolicy: null == privacyPolicy ? _self.privacyPolicy : privacyPolicy // ignore: cast_nullable_to_non_nullable
as bool,locationTerms: null == locationTerms ? _self.locationTerms : locationTerms // ignore: cast_nullable_to_non_nullable
as bool,marketing: null == marketing ? _self.marketing : marketing // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [AgreementRequestModel].
extension AgreementRequestModelPatterns on AgreementRequestModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AgreementRequestModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AgreementRequestModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AgreementRequestModel value)  $default,){
final _that = this;
switch (_that) {
case _AgreementRequestModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AgreementRequestModel value)?  $default,){
final _that = this;
switch (_that) {
case _AgreementRequestModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool termsOfService,  bool privacyPolicy,  bool locationTerms,  bool marketing)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AgreementRequestModel() when $default != null:
return $default(_that.termsOfService,_that.privacyPolicy,_that.locationTerms,_that.marketing);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool termsOfService,  bool privacyPolicy,  bool locationTerms,  bool marketing)  $default,) {final _that = this;
switch (_that) {
case _AgreementRequestModel():
return $default(_that.termsOfService,_that.privacyPolicy,_that.locationTerms,_that.marketing);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool termsOfService,  bool privacyPolicy,  bool locationTerms,  bool marketing)?  $default,) {final _that = this;
switch (_that) {
case _AgreementRequestModel() when $default != null:
return $default(_that.termsOfService,_that.privacyPolicy,_that.locationTerms,_that.marketing);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AgreementRequestModel implements AgreementRequestModel {
  const _AgreementRequestModel({required this.termsOfService, required this.privacyPolicy, required this.locationTerms, required this.marketing});
  factory _AgreementRequestModel.fromJson(Map<String, dynamic> json) => _$AgreementRequestModelFromJson(json);

/// 이용약관 동의 여부 (필수)
@override final  bool termsOfService;
/// 개인정보 처리방침 동의 여부 (필수)
@override final  bool privacyPolicy;
/// 위치정보 이용약관 동의 여부 (필수)
@override final  bool locationTerms;
/// 마케팅 수신 동의 여부 (선택)
@override final  bool marketing;

/// Create a copy of AgreementRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AgreementRequestModelCopyWith<_AgreementRequestModel> get copyWith => __$AgreementRequestModelCopyWithImpl<_AgreementRequestModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AgreementRequestModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AgreementRequestModel&&(identical(other.termsOfService, termsOfService) || other.termsOfService == termsOfService)&&(identical(other.privacyPolicy, privacyPolicy) || other.privacyPolicy == privacyPolicy)&&(identical(other.locationTerms, locationTerms) || other.locationTerms == locationTerms)&&(identical(other.marketing, marketing) || other.marketing == marketing));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,termsOfService,privacyPolicy,locationTerms,marketing);
}

@override
String toString() {
    return 'AgreementRequestModel(termsOfService: $termsOfService, privacyPolicy: $privacyPolicy, locationTerms: $locationTerms, marketing: $marketing)';
}


}

/// @nodoc
abstract mixin class _$AgreementRequestModelCopyWith<$Res> implements $AgreementRequestModelCopyWith<$Res> {
  factory _$AgreementRequestModelCopyWith(_AgreementRequestModel value, $Res Function(_AgreementRequestModel) _then) = __$AgreementRequestModelCopyWithImpl;
@override @useResult
$Res call({
 bool termsOfService, bool privacyPolicy, bool locationTerms, bool marketing
});




}
/// @nodoc
class __$AgreementRequestModelCopyWithImpl<$Res>
    implements _$AgreementRequestModelCopyWith<$Res> {
  __$AgreementRequestModelCopyWithImpl(this._self, this._then);

  final _AgreementRequestModel _self;
  final $Res Function(_AgreementRequestModel) _then;

/// Create a copy of AgreementRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? termsOfService = null,Object? privacyPolicy = null,Object? locationTerms = null,Object? marketing = null,}) {
  return _then(_AgreementRequestModel(
termsOfService: null == termsOfService ? _self.termsOfService : termsOfService // ignore: cast_nullable_to_non_nullable
as bool,privacyPolicy: null == privacyPolicy ? _self.privacyPolicy : privacyPolicy // ignore: cast_nullable_to_non_nullable
as bool,locationTerms: null == locationTerms ? _self.locationTerms : locationTerms // ignore: cast_nullable_to_non_nullable
as bool,marketing: null == marketing ? _self.marketing : marketing // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
