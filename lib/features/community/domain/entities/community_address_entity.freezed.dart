// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'community_address_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CommunityAddressEntity {

/// 동 단위 지역 — `서울특별시 광진구 화양동`. 글에 저장될 값과 같다.
 String? get region;/// 번지까지 포함한 주소 — `서울특별시 광진구 화양동 1-20`. 확인용.
 String? get address;/// 국가 코드(ISO 3166-1 alpha-2) — **이 핀이 속한 나라**.
///
/// 목록 필터에는 쓰지 않는다. 목록의 기준은 보는 사람의 현재 위치라
/// `communityCountryCodeProvider`(`/country`)가 따로 구한다. 지금은 읽는
/// 화면이 없고, 작성자가 목록과 다른 나라에 핀을 찍었는지 알아내려면
/// 이 값이 필요해 남겨 둔다.
 String? get countryCode;
/// Create a copy of CommunityAddressEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommunityAddressEntityCopyWith<CommunityAddressEntity> get copyWith => _$CommunityAddressEntityCopyWithImpl<CommunityAddressEntity>(this as CommunityAddressEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CommunityAddressEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CommunityAddressEntity&&(identical(other.region, _this.region) || other.region == _this.region)&&(identical(other.address, _this.address) || other.address == _this.address)&&(identical(other.countryCode, _this.countryCode) || other.countryCode == _this.countryCode));
}


@override
int get hashCode {
  final _this = this as CommunityAddressEntity;
  return Object.hash(runtimeType,_this.region,_this.address,_this.countryCode);
}

@override
String toString() {
  final _this = this as CommunityAddressEntity;
  return 'CommunityAddressEntity(region: ${_this.region}, address: ${_this.address}, countryCode: ${_this.countryCode})';
}


}

/// @nodoc
abstract mixin class $CommunityAddressEntityCopyWith<$Res>  {
  factory $CommunityAddressEntityCopyWith(CommunityAddressEntity value, $Res Function(CommunityAddressEntity) _then) = _$CommunityAddressEntityCopyWithImpl;
@useResult
$Res call({
 String? region, String? address, String? countryCode
});




}
/// @nodoc
class _$CommunityAddressEntityCopyWithImpl<$Res>
    implements $CommunityAddressEntityCopyWith<$Res> {
  _$CommunityAddressEntityCopyWithImpl(this._self, this._then);

  final CommunityAddressEntity _self;
  final $Res Function(CommunityAddressEntity) _then;

/// Create a copy of CommunityAddressEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? region = freezed,Object? address = freezed,Object? countryCode = freezed,}) {
  return _then(CommunityAddressEntity(
region: freezed == region ? _self.region : region // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,countryCode: freezed == countryCode ? _self.countryCode : countryCode // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CommunityAddressEntity].
extension CommunityAddressEntityPatterns on CommunityAddressEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CommunityAddressEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CommunityAddressEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CommunityAddressEntity value)  $default,){
final _that = this;
switch (_that) {
case _CommunityAddressEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CommunityAddressEntity value)?  $default,){
final _that = this;
switch (_that) {
case _CommunityAddressEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? region,  String? address,  String? countryCode)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CommunityAddressEntity() when $default != null:
return $default(_that.region,_that.address,_that.countryCode);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? region,  String? address,  String? countryCode)  $default,) {final _that = this;
switch (_that) {
case _CommunityAddressEntity():
return $default(_that.region,_that.address,_that.countryCode);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? region,  String? address,  String? countryCode)?  $default,) {final _that = this;
switch (_that) {
case _CommunityAddressEntity() when $default != null:
return $default(_that.region,_that.address,_that.countryCode);case _:
  return null;

}
}

}

/// @nodoc


class _CommunityAddressEntity implements CommunityAddressEntity {
  const _CommunityAddressEntity({this.region, this.address, this.countryCode});
  

/// 동 단위 지역 — `서울특별시 광진구 화양동`. 글에 저장될 값과 같다.
@override final  String? region;
/// 번지까지 포함한 주소 — `서울특별시 광진구 화양동 1-20`. 확인용.
@override final  String? address;
/// 국가 코드(ISO 3166-1 alpha-2) — **이 핀이 속한 나라**.
///
/// 목록 필터에는 쓰지 않는다. 목록의 기준은 보는 사람의 현재 위치라
/// `communityCountryCodeProvider`(`/country`)가 따로 구한다. 지금은 읽는
/// 화면이 없고, 작성자가 목록과 다른 나라에 핀을 찍었는지 알아내려면
/// 이 값이 필요해 남겨 둔다.
@override final  String? countryCode;

/// Create a copy of CommunityAddressEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CommunityAddressEntityCopyWith<_CommunityAddressEntity> get copyWith => __$CommunityAddressEntityCopyWithImpl<_CommunityAddressEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CommunityAddressEntity&&(identical(other.region, region) || other.region == region)&&(identical(other.address, address) || other.address == address)&&(identical(other.countryCode, countryCode) || other.countryCode == countryCode));
}


@override
int get hashCode {
    return Object.hash(runtimeType,region,address,countryCode);
}

@override
String toString() {
    return 'CommunityAddressEntity(region: $region, address: $address, countryCode: $countryCode)';
}


}

/// @nodoc
abstract mixin class _$CommunityAddressEntityCopyWith<$Res> implements $CommunityAddressEntityCopyWith<$Res> {
  factory _$CommunityAddressEntityCopyWith(_CommunityAddressEntity value, $Res Function(_CommunityAddressEntity) _then) = __$CommunityAddressEntityCopyWithImpl;
@override @useResult
$Res call({
 String? region, String? address, String? countryCode
});




}
/// @nodoc
class __$CommunityAddressEntityCopyWithImpl<$Res>
    implements _$CommunityAddressEntityCopyWith<$Res> {
  __$CommunityAddressEntityCopyWithImpl(this._self, this._then);

  final _CommunityAddressEntity _self;
  final $Res Function(_CommunityAddressEntity) _then;

/// Create a copy of CommunityAddressEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? region = freezed,Object? address = freezed,Object? countryCode = freezed,}) {
  return _then(_CommunityAddressEntity(
region: freezed == region ? _self.region : region // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,countryCode: freezed == countryCode ? _self.countryCode : countryCode // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
