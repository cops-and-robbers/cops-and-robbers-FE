// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'agreement_response_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AgreementResponseModel {

/// 이용약관 동의 여부
 bool get termsOfServiceAgreed;/// 개인정보처리방침 동의 여부
 bool get privacyPolicyAgreed;/// 위치정보 이용약관 동의 여부
 bool get locationTermsAgreed;/// 마케팅 수신 동의 여부
 bool get marketingAgreed;/// 필수 약관 최초 동의 시각 (미동의 시 null)
 String? get termsAgreedAt;/// 마케팅 동의 시각 (미동의 시 null)
 String? get marketingAgreedAt;
/// Create a copy of AgreementResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AgreementResponseModelCopyWith<AgreementResponseModel> get copyWith => _$AgreementResponseModelCopyWithImpl<AgreementResponseModel>(this as AgreementResponseModel, _$identity);

  /// Serializes this AgreementResponseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AgreementResponseModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AgreementResponseModel&&(identical(other.termsOfServiceAgreed, _this.termsOfServiceAgreed) || other.termsOfServiceAgreed == _this.termsOfServiceAgreed)&&(identical(other.privacyPolicyAgreed, _this.privacyPolicyAgreed) || other.privacyPolicyAgreed == _this.privacyPolicyAgreed)&&(identical(other.locationTermsAgreed, _this.locationTermsAgreed) || other.locationTermsAgreed == _this.locationTermsAgreed)&&(identical(other.marketingAgreed, _this.marketingAgreed) || other.marketingAgreed == _this.marketingAgreed)&&(identical(other.termsAgreedAt, _this.termsAgreedAt) || other.termsAgreedAt == _this.termsAgreedAt)&&(identical(other.marketingAgreedAt, _this.marketingAgreedAt) || other.marketingAgreedAt == _this.marketingAgreedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AgreementResponseModel;
  return Object.hash(runtimeType,_this.termsOfServiceAgreed,_this.privacyPolicyAgreed,_this.locationTermsAgreed,_this.marketingAgreed,_this.termsAgreedAt,_this.marketingAgreedAt);
}

@override
String toString() {
  final _this = this as AgreementResponseModel;
  return 'AgreementResponseModel(termsOfServiceAgreed: ${_this.termsOfServiceAgreed}, privacyPolicyAgreed: ${_this.privacyPolicyAgreed}, locationTermsAgreed: ${_this.locationTermsAgreed}, marketingAgreed: ${_this.marketingAgreed}, termsAgreedAt: ${_this.termsAgreedAt}, marketingAgreedAt: ${_this.marketingAgreedAt})';
}


}

/// @nodoc
abstract mixin class $AgreementResponseModelCopyWith<$Res>  {
  factory $AgreementResponseModelCopyWith(AgreementResponseModel value, $Res Function(AgreementResponseModel) _then) = _$AgreementResponseModelCopyWithImpl;
@useResult
$Res call({
 bool termsOfServiceAgreed, bool privacyPolicyAgreed, bool locationTermsAgreed, bool marketingAgreed, String? termsAgreedAt, String? marketingAgreedAt
});




}
/// @nodoc
class _$AgreementResponseModelCopyWithImpl<$Res>
    implements $AgreementResponseModelCopyWith<$Res> {
  _$AgreementResponseModelCopyWithImpl(this._self, this._then);

  final AgreementResponseModel _self;
  final $Res Function(AgreementResponseModel) _then;

/// Create a copy of AgreementResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? termsOfServiceAgreed = null,Object? privacyPolicyAgreed = null,Object? locationTermsAgreed = null,Object? marketingAgreed = null,Object? termsAgreedAt = freezed,Object? marketingAgreedAt = freezed,}) {
  return _then(AgreementResponseModel(
termsOfServiceAgreed: null == termsOfServiceAgreed ? _self.termsOfServiceAgreed : termsOfServiceAgreed // ignore: cast_nullable_to_non_nullable
as bool,privacyPolicyAgreed: null == privacyPolicyAgreed ? _self.privacyPolicyAgreed : privacyPolicyAgreed // ignore: cast_nullable_to_non_nullable
as bool,locationTermsAgreed: null == locationTermsAgreed ? _self.locationTermsAgreed : locationTermsAgreed // ignore: cast_nullable_to_non_nullable
as bool,marketingAgreed: null == marketingAgreed ? _self.marketingAgreed : marketingAgreed // ignore: cast_nullable_to_non_nullable
as bool,termsAgreedAt: freezed == termsAgreedAt ? _self.termsAgreedAt : termsAgreedAt // ignore: cast_nullable_to_non_nullable
as String?,marketingAgreedAt: freezed == marketingAgreedAt ? _self.marketingAgreedAt : marketingAgreedAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AgreementResponseModel].
extension AgreementResponseModelPatterns on AgreementResponseModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AgreementResponseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AgreementResponseModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AgreementResponseModel value)  $default,){
final _that = this;
switch (_that) {
case _AgreementResponseModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AgreementResponseModel value)?  $default,){
final _that = this;
switch (_that) {
case _AgreementResponseModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool termsOfServiceAgreed,  bool privacyPolicyAgreed,  bool locationTermsAgreed,  bool marketingAgreed,  String? termsAgreedAt,  String? marketingAgreedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AgreementResponseModel() when $default != null:
return $default(_that.termsOfServiceAgreed,_that.privacyPolicyAgreed,_that.locationTermsAgreed,_that.marketingAgreed,_that.termsAgreedAt,_that.marketingAgreedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool termsOfServiceAgreed,  bool privacyPolicyAgreed,  bool locationTermsAgreed,  bool marketingAgreed,  String? termsAgreedAt,  String? marketingAgreedAt)  $default,) {final _that = this;
switch (_that) {
case _AgreementResponseModel():
return $default(_that.termsOfServiceAgreed,_that.privacyPolicyAgreed,_that.locationTermsAgreed,_that.marketingAgreed,_that.termsAgreedAt,_that.marketingAgreedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool termsOfServiceAgreed,  bool privacyPolicyAgreed,  bool locationTermsAgreed,  bool marketingAgreed,  String? termsAgreedAt,  String? marketingAgreedAt)?  $default,) {final _that = this;
switch (_that) {
case _AgreementResponseModel() when $default != null:
return $default(_that.termsOfServiceAgreed,_that.privacyPolicyAgreed,_that.locationTermsAgreed,_that.marketingAgreed,_that.termsAgreedAt,_that.marketingAgreedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AgreementResponseModel implements AgreementResponseModel {
  const _AgreementResponseModel({required this.termsOfServiceAgreed, required this.privacyPolicyAgreed, required this.locationTermsAgreed, required this.marketingAgreed, this.termsAgreedAt, this.marketingAgreedAt});
  factory _AgreementResponseModel.fromJson(Map<String, dynamic> json) => _$AgreementResponseModelFromJson(json);

/// 이용약관 동의 여부
@override final  bool termsOfServiceAgreed;
/// 개인정보처리방침 동의 여부
@override final  bool privacyPolicyAgreed;
/// 위치정보 이용약관 동의 여부
@override final  bool locationTermsAgreed;
/// 마케팅 수신 동의 여부
@override final  bool marketingAgreed;
/// 필수 약관 최초 동의 시각 (미동의 시 null)
@override final  String? termsAgreedAt;
/// 마케팅 동의 시각 (미동의 시 null)
@override final  String? marketingAgreedAt;

/// Create a copy of AgreementResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AgreementResponseModelCopyWith<_AgreementResponseModel> get copyWith => __$AgreementResponseModelCopyWithImpl<_AgreementResponseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AgreementResponseModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AgreementResponseModel&&(identical(other.termsOfServiceAgreed, termsOfServiceAgreed) || other.termsOfServiceAgreed == termsOfServiceAgreed)&&(identical(other.privacyPolicyAgreed, privacyPolicyAgreed) || other.privacyPolicyAgreed == privacyPolicyAgreed)&&(identical(other.locationTermsAgreed, locationTermsAgreed) || other.locationTermsAgreed == locationTermsAgreed)&&(identical(other.marketingAgreed, marketingAgreed) || other.marketingAgreed == marketingAgreed)&&(identical(other.termsAgreedAt, termsAgreedAt) || other.termsAgreedAt == termsAgreedAt)&&(identical(other.marketingAgreedAt, marketingAgreedAt) || other.marketingAgreedAt == marketingAgreedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,termsOfServiceAgreed,privacyPolicyAgreed,locationTermsAgreed,marketingAgreed,termsAgreedAt,marketingAgreedAt);
}

@override
String toString() {
    return 'AgreementResponseModel(termsOfServiceAgreed: $termsOfServiceAgreed, privacyPolicyAgreed: $privacyPolicyAgreed, locationTermsAgreed: $locationTermsAgreed, marketingAgreed: $marketingAgreed, termsAgreedAt: $termsAgreedAt, marketingAgreedAt: $marketingAgreedAt)';
}


}

/// @nodoc
abstract mixin class _$AgreementResponseModelCopyWith<$Res> implements $AgreementResponseModelCopyWith<$Res> {
  factory _$AgreementResponseModelCopyWith(_AgreementResponseModel value, $Res Function(_AgreementResponseModel) _then) = __$AgreementResponseModelCopyWithImpl;
@override @useResult
$Res call({
 bool termsOfServiceAgreed, bool privacyPolicyAgreed, bool locationTermsAgreed, bool marketingAgreed, String? termsAgreedAt, String? marketingAgreedAt
});




}
/// @nodoc
class __$AgreementResponseModelCopyWithImpl<$Res>
    implements _$AgreementResponseModelCopyWith<$Res> {
  __$AgreementResponseModelCopyWithImpl(this._self, this._then);

  final _AgreementResponseModel _self;
  final $Res Function(_AgreementResponseModel) _then;

/// Create a copy of AgreementResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? termsOfServiceAgreed = null,Object? privacyPolicyAgreed = null,Object? locationTermsAgreed = null,Object? marketingAgreed = null,Object? termsAgreedAt = freezed,Object? marketingAgreedAt = freezed,}) {
  return _then(_AgreementResponseModel(
termsOfServiceAgreed: null == termsOfServiceAgreed ? _self.termsOfServiceAgreed : termsOfServiceAgreed // ignore: cast_nullable_to_non_nullable
as bool,privacyPolicyAgreed: null == privacyPolicyAgreed ? _self.privacyPolicyAgreed : privacyPolicyAgreed // ignore: cast_nullable_to_non_nullable
as bool,locationTermsAgreed: null == locationTermsAgreed ? _self.locationTermsAgreed : locationTermsAgreed // ignore: cast_nullable_to_non_nullable
as bool,marketingAgreed: null == marketingAgreed ? _self.marketingAgreed : marketingAgreed // ignore: cast_nullable_to_non_nullable
as bool,termsAgreedAt: freezed == termsAgreedAt ? _self.termsAgreedAt : termsAgreedAt // ignore: cast_nullable_to_non_nullable
as String?,marketingAgreedAt: freezed == marketingAgreedAt ? _self.marketingAgreedAt : marketingAgreedAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
