// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'agreement_provider.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AgreementState implements DiagnosticableTreeMixin {

 bool get termsOfService; bool get privacyPolicy; bool get locationTerms; bool get marketing; bool get isLoading; bool get isSubmitting;
/// Create a copy of AgreementState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AgreementStateCopyWith<AgreementState> get copyWith => _$AgreementStateCopyWithImpl<AgreementState>(this as AgreementState, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as AgreementState;
  properties
    ..add(DiagnosticsProperty('type', 'AgreementState'))
    ..add(DiagnosticsProperty('termsOfService', _this.termsOfService))..add(DiagnosticsProperty('privacyPolicy', _this.privacyPolicy))..add(DiagnosticsProperty('locationTerms', _this.locationTerms))..add(DiagnosticsProperty('marketing', _this.marketing))..add(DiagnosticsProperty('isLoading', _this.isLoading))..add(DiagnosticsProperty('isSubmitting', _this.isSubmitting));
}

@override
bool operator ==(Object other) {
  final _this = this as AgreementState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AgreementState&&(identical(other.termsOfService, _this.termsOfService) || other.termsOfService == _this.termsOfService)&&(identical(other.privacyPolicy, _this.privacyPolicy) || other.privacyPolicy == _this.privacyPolicy)&&(identical(other.locationTerms, _this.locationTerms) || other.locationTerms == _this.locationTerms)&&(identical(other.marketing, _this.marketing) || other.marketing == _this.marketing)&&(identical(other.isLoading, _this.isLoading) || other.isLoading == _this.isLoading)&&(identical(other.isSubmitting, _this.isSubmitting) || other.isSubmitting == _this.isSubmitting));
}


@override
int get hashCode {
  final _this = this as AgreementState;
  return Object.hash(runtimeType,_this.termsOfService,_this.privacyPolicy,_this.locationTerms,_this.marketing,_this.isLoading,_this.isSubmitting);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as AgreementState;
  return 'AgreementState(termsOfService: ${_this.termsOfService}, privacyPolicy: ${_this.privacyPolicy}, locationTerms: ${_this.locationTerms}, marketing: ${_this.marketing}, isLoading: ${_this.isLoading}, isSubmitting: ${_this.isSubmitting})';
}


}

/// @nodoc
abstract mixin class $AgreementStateCopyWith<$Res>  {
  factory $AgreementStateCopyWith(AgreementState value, $Res Function(AgreementState) _then) = _$AgreementStateCopyWithImpl;
@useResult
$Res call({
 bool termsOfService, bool privacyPolicy, bool locationTerms, bool marketing, bool isLoading, bool isSubmitting
});




}
/// @nodoc
class _$AgreementStateCopyWithImpl<$Res>
    implements $AgreementStateCopyWith<$Res> {
  _$AgreementStateCopyWithImpl(this._self, this._then);

  final AgreementState _self;
  final $Res Function(AgreementState) _then;

/// Create a copy of AgreementState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? termsOfService = null,Object? privacyPolicy = null,Object? locationTerms = null,Object? marketing = null,Object? isLoading = null,Object? isSubmitting = null,}) {
  return _then(AgreementState(
termsOfService: null == termsOfService ? _self.termsOfService : termsOfService // ignore: cast_nullable_to_non_nullable
as bool,privacyPolicy: null == privacyPolicy ? _self.privacyPolicy : privacyPolicy // ignore: cast_nullable_to_non_nullable
as bool,locationTerms: null == locationTerms ? _self.locationTerms : locationTerms // ignore: cast_nullable_to_non_nullable
as bool,marketing: null == marketing ? _self.marketing : marketing // ignore: cast_nullable_to_non_nullable
as bool,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isSubmitting: null == isSubmitting ? _self.isSubmitting : isSubmitting // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [AgreementState].
extension AgreementStatePatterns on AgreementState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AgreementState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AgreementState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AgreementState value)  $default,){
final _that = this;
switch (_that) {
case _AgreementState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AgreementState value)?  $default,){
final _that = this;
switch (_that) {
case _AgreementState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool termsOfService,  bool privacyPolicy,  bool locationTerms,  bool marketing,  bool isLoading,  bool isSubmitting)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AgreementState() when $default != null:
return $default(_that.termsOfService,_that.privacyPolicy,_that.locationTerms,_that.marketing,_that.isLoading,_that.isSubmitting);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool termsOfService,  bool privacyPolicy,  bool locationTerms,  bool marketing,  bool isLoading,  bool isSubmitting)  $default,) {final _that = this;
switch (_that) {
case _AgreementState():
return $default(_that.termsOfService,_that.privacyPolicy,_that.locationTerms,_that.marketing,_that.isLoading,_that.isSubmitting);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool termsOfService,  bool privacyPolicy,  bool locationTerms,  bool marketing,  bool isLoading,  bool isSubmitting)?  $default,) {final _that = this;
switch (_that) {
case _AgreementState() when $default != null:
return $default(_that.termsOfService,_that.privacyPolicy,_that.locationTerms,_that.marketing,_that.isLoading,_that.isSubmitting);case _:
  return null;

}
}

}

/// @nodoc


class _AgreementState extends AgreementState with DiagnosticableTreeMixin {
  const _AgreementState({this.termsOfService = false, this.privacyPolicy = false, this.locationTerms = false, this.marketing = false, this.isLoading = true, this.isSubmitting = false}): super._();
  

@override@JsonKey() final  bool termsOfService;
@override@JsonKey() final  bool privacyPolicy;
@override@JsonKey() final  bool locationTerms;
@override@JsonKey() final  bool marketing;
@override@JsonKey() final  bool isLoading;
@override@JsonKey() final  bool isSubmitting;

/// Create a copy of AgreementState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AgreementStateCopyWith<_AgreementState> get copyWith => __$AgreementStateCopyWithImpl<_AgreementState>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'AgreementState'))
    ..add(DiagnosticsProperty('termsOfService', termsOfService))..add(DiagnosticsProperty('privacyPolicy', privacyPolicy))..add(DiagnosticsProperty('locationTerms', locationTerms))..add(DiagnosticsProperty('marketing', marketing))..add(DiagnosticsProperty('isLoading', isLoading))..add(DiagnosticsProperty('isSubmitting', isSubmitting));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AgreementState&&(identical(other.termsOfService, termsOfService) || other.termsOfService == termsOfService)&&(identical(other.privacyPolicy, privacyPolicy) || other.privacyPolicy == privacyPolicy)&&(identical(other.locationTerms, locationTerms) || other.locationTerms == locationTerms)&&(identical(other.marketing, marketing) || other.marketing == marketing)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isSubmitting, isSubmitting) || other.isSubmitting == isSubmitting));
}


@override
int get hashCode {
    return Object.hash(runtimeType,termsOfService,privacyPolicy,locationTerms,marketing,isLoading,isSubmitting);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'AgreementState(termsOfService: $termsOfService, privacyPolicy: $privacyPolicy, locationTerms: $locationTerms, marketing: $marketing, isLoading: $isLoading, isSubmitting: $isSubmitting)';
}


}

/// @nodoc
abstract mixin class _$AgreementStateCopyWith<$Res> implements $AgreementStateCopyWith<$Res> {
  factory _$AgreementStateCopyWith(_AgreementState value, $Res Function(_AgreementState) _then) = __$AgreementStateCopyWithImpl;
@override @useResult
$Res call({
 bool termsOfService, bool privacyPolicy, bool locationTerms, bool marketing, bool isLoading, bool isSubmitting
});




}
/// @nodoc
class __$AgreementStateCopyWithImpl<$Res>
    implements _$AgreementStateCopyWith<$Res> {
  __$AgreementStateCopyWithImpl(this._self, this._then);

  final _AgreementState _self;
  final $Res Function(_AgreementState) _then;

/// Create a copy of AgreementState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? termsOfService = null,Object? privacyPolicy = null,Object? locationTerms = null,Object? marketing = null,Object? isLoading = null,Object? isSubmitting = null,}) {
  return _then(_AgreementState(
termsOfService: null == termsOfService ? _self.termsOfService : termsOfService // ignore: cast_nullable_to_non_nullable
as bool,privacyPolicy: null == privacyPolicy ? _self.privacyPolicy : privacyPolicy // ignore: cast_nullable_to_non_nullable
as bool,locationTerms: null == locationTerms ? _self.locationTerms : locationTerms // ignore: cast_nullable_to_non_nullable
as bool,marketing: null == marketing ? _self.marketing : marketing // ignore: cast_nullable_to_non_nullable
as bool,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isSubmitting: null == isSubmitting ? _self.isSubmitting : isSubmitting // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
