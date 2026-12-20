// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'community_post_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CommunityLocationModel {

 double get latitude; double get longitude;/// 동 단위 지역 — `서울특별시 광진구 군자동`. 역지오코딩 실패 시 null.
 String? get region;/// 번지까지 붙은 지번 주소 — `서울특별시 광진구 화양동 164-2`.
///
/// 화면에는 안 쓰고 복사에만 쓴다 — 지도 앱에 붙여넣어야 핀이 찍히는데
/// [region]의 동까지로는 안 된다. 역지오코딩이 실패한 글은 null이다.
 String? get address;/// 작성자가 입력한 만나는 곳 — `어린이대공원 정문`.
///
/// 스키마상 non-null이지만 nullable로 받는다: v2.17.0 이전에 쓰인 글까지
/// 서버가 채웠다는 보장이 없고, 응답 한 건 때문에 목록 전체가 파싱 실패로
/// 날아가는 편이 장소 한 줄이 비는 것보다 나쁘다.
 String? get placeName;/// 국가 코드(ISO 3166-1 alpha-2). 역지오코딩 실패 시 null.
 String? get countryCode;
/// Create a copy of CommunityLocationModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommunityLocationModelCopyWith<CommunityLocationModel> get copyWith => _$CommunityLocationModelCopyWithImpl<CommunityLocationModel>(this as CommunityLocationModel, _$identity);

  /// Serializes this CommunityLocationModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CommunityLocationModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CommunityLocationModel&&(identical(other.latitude, _this.latitude) || other.latitude == _this.latitude)&&(identical(other.longitude, _this.longitude) || other.longitude == _this.longitude)&&(identical(other.region, _this.region) || other.region == _this.region)&&(identical(other.address, _this.address) || other.address == _this.address)&&(identical(other.placeName, _this.placeName) || other.placeName == _this.placeName)&&(identical(other.countryCode, _this.countryCode) || other.countryCode == _this.countryCode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CommunityLocationModel;
  return Object.hash(runtimeType,_this.latitude,_this.longitude,_this.region,_this.address,_this.placeName,_this.countryCode);
}

@override
String toString() {
  final _this = this as CommunityLocationModel;
  return 'CommunityLocationModel(latitude: ${_this.latitude}, longitude: ${_this.longitude}, region: ${_this.region}, address: ${_this.address}, placeName: ${_this.placeName}, countryCode: ${_this.countryCode})';
}


}

/// @nodoc
abstract mixin class $CommunityLocationModelCopyWith<$Res>  {
  factory $CommunityLocationModelCopyWith(CommunityLocationModel value, $Res Function(CommunityLocationModel) _then) = _$CommunityLocationModelCopyWithImpl;
@useResult
$Res call({
 double latitude, double longitude, String? region, String? address, String? placeName, String? countryCode
});




}
/// @nodoc
class _$CommunityLocationModelCopyWithImpl<$Res>
    implements $CommunityLocationModelCopyWith<$Res> {
  _$CommunityLocationModelCopyWithImpl(this._self, this._then);

  final CommunityLocationModel _self;
  final $Res Function(CommunityLocationModel) _then;

/// Create a copy of CommunityLocationModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? latitude = null,Object? longitude = null,Object? region = freezed,Object? address = freezed,Object? placeName = freezed,Object? countryCode = freezed,}) {
  return _then(CommunityLocationModel(
latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,region: freezed == region ? _self.region : region // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,placeName: freezed == placeName ? _self.placeName : placeName // ignore: cast_nullable_to_non_nullable
as String?,countryCode: freezed == countryCode ? _self.countryCode : countryCode // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CommunityLocationModel].
extension CommunityLocationModelPatterns on CommunityLocationModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CommunityLocationModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CommunityLocationModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CommunityLocationModel value)  $default,){
final _that = this;
switch (_that) {
case _CommunityLocationModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CommunityLocationModel value)?  $default,){
final _that = this;
switch (_that) {
case _CommunityLocationModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double latitude,  double longitude,  String? region,  String? address,  String? placeName,  String? countryCode)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CommunityLocationModel() when $default != null:
return $default(_that.latitude,_that.longitude,_that.region,_that.address,_that.placeName,_that.countryCode);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double latitude,  double longitude,  String? region,  String? address,  String? placeName,  String? countryCode)  $default,) {final _that = this;
switch (_that) {
case _CommunityLocationModel():
return $default(_that.latitude,_that.longitude,_that.region,_that.address,_that.placeName,_that.countryCode);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double latitude,  double longitude,  String? region,  String? address,  String? placeName,  String? countryCode)?  $default,) {final _that = this;
switch (_that) {
case _CommunityLocationModel() when $default != null:
return $default(_that.latitude,_that.longitude,_that.region,_that.address,_that.placeName,_that.countryCode);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CommunityLocationModel implements CommunityLocationModel {
  const _CommunityLocationModel({required this.latitude, required this.longitude, this.region, this.address, this.placeName, this.countryCode});
  factory _CommunityLocationModel.fromJson(Map<String, dynamic> json) => _$CommunityLocationModelFromJson(json);

@override final  double latitude;
@override final  double longitude;
/// 동 단위 지역 — `서울특별시 광진구 군자동`. 역지오코딩 실패 시 null.
@override final  String? region;
/// 번지까지 붙은 지번 주소 — `서울특별시 광진구 화양동 164-2`.
///
/// 화면에는 안 쓰고 복사에만 쓴다 — 지도 앱에 붙여넣어야 핀이 찍히는데
/// [region]의 동까지로는 안 된다. 역지오코딩이 실패한 글은 null이다.
@override final  String? address;
/// 작성자가 입력한 만나는 곳 — `어린이대공원 정문`.
///
/// 스키마상 non-null이지만 nullable로 받는다: v2.17.0 이전에 쓰인 글까지
/// 서버가 채웠다는 보장이 없고, 응답 한 건 때문에 목록 전체가 파싱 실패로
/// 날아가는 편이 장소 한 줄이 비는 것보다 나쁘다.
@override final  String? placeName;
/// 국가 코드(ISO 3166-1 alpha-2). 역지오코딩 실패 시 null.
@override final  String? countryCode;

/// Create a copy of CommunityLocationModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CommunityLocationModelCopyWith<_CommunityLocationModel> get copyWith => __$CommunityLocationModelCopyWithImpl<_CommunityLocationModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CommunityLocationModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CommunityLocationModel&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.region, region) || other.region == region)&&(identical(other.address, address) || other.address == address)&&(identical(other.placeName, placeName) || other.placeName == placeName)&&(identical(other.countryCode, countryCode) || other.countryCode == countryCode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,latitude,longitude,region,address,placeName,countryCode);
}

@override
String toString() {
    return 'CommunityLocationModel(latitude: $latitude, longitude: $longitude, region: $region, address: $address, placeName: $placeName, countryCode: $countryCode)';
}


}

/// @nodoc
abstract mixin class _$CommunityLocationModelCopyWith<$Res> implements $CommunityLocationModelCopyWith<$Res> {
  factory _$CommunityLocationModelCopyWith(_CommunityLocationModel value, $Res Function(_CommunityLocationModel) _then) = __$CommunityLocationModelCopyWithImpl;
@override @useResult
$Res call({
 double latitude, double longitude, String? region, String? address, String? placeName, String? countryCode
});




}
/// @nodoc
class __$CommunityLocationModelCopyWithImpl<$Res>
    implements _$CommunityLocationModelCopyWith<$Res> {
  __$CommunityLocationModelCopyWithImpl(this._self, this._then);

  final _CommunityLocationModel _self;
  final $Res Function(_CommunityLocationModel) _then;

/// Create a copy of CommunityLocationModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? latitude = null,Object? longitude = null,Object? region = freezed,Object? address = freezed,Object? placeName = freezed,Object? countryCode = freezed,}) {
  return _then(_CommunityLocationModel(
latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,region: freezed == region ? _self.region : region // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,placeName: freezed == placeName ? _self.placeName : placeName // ignore: cast_nullable_to_non_nullable
as String?,countryCode: freezed == countryCode ? _self.countryCode : countryCode // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$CommunityAddressResponseModel {

 String? get region; String? get address; String? get countryCode;
/// Create a copy of CommunityAddressResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommunityAddressResponseModelCopyWith<CommunityAddressResponseModel> get copyWith => _$CommunityAddressResponseModelCopyWithImpl<CommunityAddressResponseModel>(this as CommunityAddressResponseModel, _$identity);

  /// Serializes this CommunityAddressResponseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CommunityAddressResponseModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CommunityAddressResponseModel&&(identical(other.region, _this.region) || other.region == _this.region)&&(identical(other.address, _this.address) || other.address == _this.address)&&(identical(other.countryCode, _this.countryCode) || other.countryCode == _this.countryCode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CommunityAddressResponseModel;
  return Object.hash(runtimeType,_this.region,_this.address,_this.countryCode);
}

@override
String toString() {
  final _this = this as CommunityAddressResponseModel;
  return 'CommunityAddressResponseModel(region: ${_this.region}, address: ${_this.address}, countryCode: ${_this.countryCode})';
}


}

/// @nodoc
abstract mixin class $CommunityAddressResponseModelCopyWith<$Res>  {
  factory $CommunityAddressResponseModelCopyWith(CommunityAddressResponseModel value, $Res Function(CommunityAddressResponseModel) _then) = _$CommunityAddressResponseModelCopyWithImpl;
@useResult
$Res call({
 String? region, String? address, String? countryCode
});




}
/// @nodoc
class _$CommunityAddressResponseModelCopyWithImpl<$Res>
    implements $CommunityAddressResponseModelCopyWith<$Res> {
  _$CommunityAddressResponseModelCopyWithImpl(this._self, this._then);

  final CommunityAddressResponseModel _self;
  final $Res Function(CommunityAddressResponseModel) _then;

/// Create a copy of CommunityAddressResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? region = freezed,Object? address = freezed,Object? countryCode = freezed,}) {
  return _then(CommunityAddressResponseModel(
region: freezed == region ? _self.region : region // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,countryCode: freezed == countryCode ? _self.countryCode : countryCode // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CommunityAddressResponseModel].
extension CommunityAddressResponseModelPatterns on CommunityAddressResponseModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CommunityAddressResponseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CommunityAddressResponseModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CommunityAddressResponseModel value)  $default,){
final _that = this;
switch (_that) {
case _CommunityAddressResponseModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CommunityAddressResponseModel value)?  $default,){
final _that = this;
switch (_that) {
case _CommunityAddressResponseModel() when $default != null:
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
case _CommunityAddressResponseModel() when $default != null:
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
case _CommunityAddressResponseModel():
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
case _CommunityAddressResponseModel() when $default != null:
return $default(_that.region,_that.address,_that.countryCode);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CommunityAddressResponseModel implements CommunityAddressResponseModel {
  const _CommunityAddressResponseModel({this.region, this.address, this.countryCode});
  factory _CommunityAddressResponseModel.fromJson(Map<String, dynamic> json) => _$CommunityAddressResponseModelFromJson(json);

@override final  String? region;
@override final  String? address;
@override final  String? countryCode;

/// Create a copy of CommunityAddressResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CommunityAddressResponseModelCopyWith<_CommunityAddressResponseModel> get copyWith => __$CommunityAddressResponseModelCopyWithImpl<_CommunityAddressResponseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CommunityAddressResponseModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CommunityAddressResponseModel&&(identical(other.region, region) || other.region == region)&&(identical(other.address, address) || other.address == address)&&(identical(other.countryCode, countryCode) || other.countryCode == countryCode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,region,address,countryCode);
}

@override
String toString() {
    return 'CommunityAddressResponseModel(region: $region, address: $address, countryCode: $countryCode)';
}


}

/// @nodoc
abstract mixin class _$CommunityAddressResponseModelCopyWith<$Res> implements $CommunityAddressResponseModelCopyWith<$Res> {
  factory _$CommunityAddressResponseModelCopyWith(_CommunityAddressResponseModel value, $Res Function(_CommunityAddressResponseModel) _then) = __$CommunityAddressResponseModelCopyWithImpl;
@override @useResult
$Res call({
 String? region, String? address, String? countryCode
});




}
/// @nodoc
class __$CommunityAddressResponseModelCopyWithImpl<$Res>
    implements _$CommunityAddressResponseModelCopyWith<$Res> {
  __$CommunityAddressResponseModelCopyWithImpl(this._self, this._then);

  final _CommunityAddressResponseModel _self;
  final $Res Function(_CommunityAddressResponseModel) _then;

/// Create a copy of CommunityAddressResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? region = freezed,Object? address = freezed,Object? countryCode = freezed,}) {
  return _then(_CommunityAddressResponseModel(
region: freezed == region ? _self.region : region // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,countryCode: freezed == countryCode ? _self.countryCode : countryCode // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$CursorInfoModel {

 String? get nextCursor; bool get hasNext;
/// Create a copy of CursorInfoModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CursorInfoModelCopyWith<CursorInfoModel> get copyWith => _$CursorInfoModelCopyWithImpl<CursorInfoModel>(this as CursorInfoModel, _$identity);

  /// Serializes this CursorInfoModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CursorInfoModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CursorInfoModel&&(identical(other.nextCursor, _this.nextCursor) || other.nextCursor == _this.nextCursor)&&(identical(other.hasNext, _this.hasNext) || other.hasNext == _this.hasNext));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CursorInfoModel;
  return Object.hash(runtimeType,_this.nextCursor,_this.hasNext);
}

@override
String toString() {
  final _this = this as CursorInfoModel;
  return 'CursorInfoModel(nextCursor: ${_this.nextCursor}, hasNext: ${_this.hasNext})';
}


}

/// @nodoc
abstract mixin class $CursorInfoModelCopyWith<$Res>  {
  factory $CursorInfoModelCopyWith(CursorInfoModel value, $Res Function(CursorInfoModel) _then) = _$CursorInfoModelCopyWithImpl;
@useResult
$Res call({
 String? nextCursor, bool hasNext
});




}
/// @nodoc
class _$CursorInfoModelCopyWithImpl<$Res>
    implements $CursorInfoModelCopyWith<$Res> {
  _$CursorInfoModelCopyWithImpl(this._self, this._then);

  final CursorInfoModel _self;
  final $Res Function(CursorInfoModel) _then;

/// Create a copy of CursorInfoModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? nextCursor = freezed,Object? hasNext = null,}) {
  return _then(CursorInfoModel(
nextCursor: freezed == nextCursor ? _self.nextCursor : nextCursor // ignore: cast_nullable_to_non_nullable
as String?,hasNext: null == hasNext ? _self.hasNext : hasNext // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [CursorInfoModel].
extension CursorInfoModelPatterns on CursorInfoModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CursorInfoModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CursorInfoModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CursorInfoModel value)  $default,){
final _that = this;
switch (_that) {
case _CursorInfoModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CursorInfoModel value)?  $default,){
final _that = this;
switch (_that) {
case _CursorInfoModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? nextCursor,  bool hasNext)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CursorInfoModel() when $default != null:
return $default(_that.nextCursor,_that.hasNext);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? nextCursor,  bool hasNext)  $default,) {final _that = this;
switch (_that) {
case _CursorInfoModel():
return $default(_that.nextCursor,_that.hasNext);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? nextCursor,  bool hasNext)?  $default,) {final _that = this;
switch (_that) {
case _CursorInfoModel() when $default != null:
return $default(_that.nextCursor,_that.hasNext);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CursorInfoModel implements CursorInfoModel {
  const _CursorInfoModel({required this.nextCursor, required this.hasNext});
  factory _CursorInfoModel.fromJson(Map<String, dynamic> json) => _$CursorInfoModelFromJson(json);

@override final  String? nextCursor;
@override final  bool hasNext;

/// Create a copy of CursorInfoModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CursorInfoModelCopyWith<_CursorInfoModel> get copyWith => __$CursorInfoModelCopyWithImpl<_CursorInfoModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CursorInfoModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CursorInfoModel&&(identical(other.nextCursor, nextCursor) || other.nextCursor == nextCursor)&&(identical(other.hasNext, hasNext) || other.hasNext == hasNext));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,nextCursor,hasNext);
}

@override
String toString() {
    return 'CursorInfoModel(nextCursor: $nextCursor, hasNext: $hasNext)';
}


}

/// @nodoc
abstract mixin class _$CursorInfoModelCopyWith<$Res> implements $CursorInfoModelCopyWith<$Res> {
  factory _$CursorInfoModelCopyWith(_CursorInfoModel value, $Res Function(_CursorInfoModel) _then) = __$CursorInfoModelCopyWithImpl;
@override @useResult
$Res call({
 String? nextCursor, bool hasNext
});




}
/// @nodoc
class __$CursorInfoModelCopyWithImpl<$Res>
    implements _$CursorInfoModelCopyWith<$Res> {
  __$CursorInfoModelCopyWithImpl(this._self, this._then);

  final _CursorInfoModel _self;
  final $Res Function(_CursorInfoModel) _then;

/// Create a copy of CursorInfoModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? nextCursor = freezed,Object? hasNext = null,}) {
  return _then(_CursorInfoModel(
nextCursor: freezed == nextCursor ? _self.nextCursor : nextCursor // ignore: cast_nullable_to_non_nullable
as String?,hasNext: null == hasNext ? _self.hasNext : hasNext // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$CommunityPostNotificationSettingModel {

 bool get commentNotificationsEnabled; bool get replyNotificationsEnabled;
/// Create a copy of CommunityPostNotificationSettingModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommunityPostNotificationSettingModelCopyWith<CommunityPostNotificationSettingModel> get copyWith => _$CommunityPostNotificationSettingModelCopyWithImpl<CommunityPostNotificationSettingModel>(this as CommunityPostNotificationSettingModel, _$identity);

  /// Serializes this CommunityPostNotificationSettingModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CommunityPostNotificationSettingModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CommunityPostNotificationSettingModel&&(identical(other.commentNotificationsEnabled, _this.commentNotificationsEnabled) || other.commentNotificationsEnabled == _this.commentNotificationsEnabled)&&(identical(other.replyNotificationsEnabled, _this.replyNotificationsEnabled) || other.replyNotificationsEnabled == _this.replyNotificationsEnabled));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CommunityPostNotificationSettingModel;
  return Object.hash(runtimeType,_this.commentNotificationsEnabled,_this.replyNotificationsEnabled);
}

@override
String toString() {
  final _this = this as CommunityPostNotificationSettingModel;
  return 'CommunityPostNotificationSettingModel(commentNotificationsEnabled: ${_this.commentNotificationsEnabled}, replyNotificationsEnabled: ${_this.replyNotificationsEnabled})';
}


}

/// @nodoc
abstract mixin class $CommunityPostNotificationSettingModelCopyWith<$Res>  {
  factory $CommunityPostNotificationSettingModelCopyWith(CommunityPostNotificationSettingModel value, $Res Function(CommunityPostNotificationSettingModel) _then) = _$CommunityPostNotificationSettingModelCopyWithImpl;
@useResult
$Res call({
 bool commentNotificationsEnabled, bool replyNotificationsEnabled
});




}
/// @nodoc
class _$CommunityPostNotificationSettingModelCopyWithImpl<$Res>
    implements $CommunityPostNotificationSettingModelCopyWith<$Res> {
  _$CommunityPostNotificationSettingModelCopyWithImpl(this._self, this._then);

  final CommunityPostNotificationSettingModel _self;
  final $Res Function(CommunityPostNotificationSettingModel) _then;

/// Create a copy of CommunityPostNotificationSettingModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? commentNotificationsEnabled = null,Object? replyNotificationsEnabled = null,}) {
  return _then(CommunityPostNotificationSettingModel(
commentNotificationsEnabled: null == commentNotificationsEnabled ? _self.commentNotificationsEnabled : commentNotificationsEnabled // ignore: cast_nullable_to_non_nullable
as bool,replyNotificationsEnabled: null == replyNotificationsEnabled ? _self.replyNotificationsEnabled : replyNotificationsEnabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [CommunityPostNotificationSettingModel].
extension CommunityPostNotificationSettingModelPatterns on CommunityPostNotificationSettingModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CommunityPostNotificationSettingModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CommunityPostNotificationSettingModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CommunityPostNotificationSettingModel value)  $default,){
final _that = this;
switch (_that) {
case _CommunityPostNotificationSettingModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CommunityPostNotificationSettingModel value)?  $default,){
final _that = this;
switch (_that) {
case _CommunityPostNotificationSettingModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool commentNotificationsEnabled,  bool replyNotificationsEnabled)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CommunityPostNotificationSettingModel() when $default != null:
return $default(_that.commentNotificationsEnabled,_that.replyNotificationsEnabled);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool commentNotificationsEnabled,  bool replyNotificationsEnabled)  $default,) {final _that = this;
switch (_that) {
case _CommunityPostNotificationSettingModel():
return $default(_that.commentNotificationsEnabled,_that.replyNotificationsEnabled);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool commentNotificationsEnabled,  bool replyNotificationsEnabled)?  $default,) {final _that = this;
switch (_that) {
case _CommunityPostNotificationSettingModel() when $default != null:
return $default(_that.commentNotificationsEnabled,_that.replyNotificationsEnabled);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CommunityPostNotificationSettingModel implements CommunityPostNotificationSettingModel {
  const _CommunityPostNotificationSettingModel({required this.commentNotificationsEnabled, required this.replyNotificationsEnabled});
  factory _CommunityPostNotificationSettingModel.fromJson(Map<String, dynamic> json) => _$CommunityPostNotificationSettingModelFromJson(json);

@override final  bool commentNotificationsEnabled;
@override final  bool replyNotificationsEnabled;

/// Create a copy of CommunityPostNotificationSettingModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CommunityPostNotificationSettingModelCopyWith<_CommunityPostNotificationSettingModel> get copyWith => __$CommunityPostNotificationSettingModelCopyWithImpl<_CommunityPostNotificationSettingModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CommunityPostNotificationSettingModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CommunityPostNotificationSettingModel&&(identical(other.commentNotificationsEnabled, commentNotificationsEnabled) || other.commentNotificationsEnabled == commentNotificationsEnabled)&&(identical(other.replyNotificationsEnabled, replyNotificationsEnabled) || other.replyNotificationsEnabled == replyNotificationsEnabled));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,commentNotificationsEnabled,replyNotificationsEnabled);
}

@override
String toString() {
    return 'CommunityPostNotificationSettingModel(commentNotificationsEnabled: $commentNotificationsEnabled, replyNotificationsEnabled: $replyNotificationsEnabled)';
}


}

/// @nodoc
abstract mixin class _$CommunityPostNotificationSettingModelCopyWith<$Res> implements $CommunityPostNotificationSettingModelCopyWith<$Res> {
  factory _$CommunityPostNotificationSettingModelCopyWith(_CommunityPostNotificationSettingModel value, $Res Function(_CommunityPostNotificationSettingModel) _then) = __$CommunityPostNotificationSettingModelCopyWithImpl;
@override @useResult
$Res call({
 bool commentNotificationsEnabled, bool replyNotificationsEnabled
});




}
/// @nodoc
class __$CommunityPostNotificationSettingModelCopyWithImpl<$Res>
    implements _$CommunityPostNotificationSettingModelCopyWith<$Res> {
  __$CommunityPostNotificationSettingModelCopyWithImpl(this._self, this._then);

  final _CommunityPostNotificationSettingModel _self;
  final $Res Function(_CommunityPostNotificationSettingModel) _then;

/// Create a copy of CommunityPostNotificationSettingModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? commentNotificationsEnabled = null,Object? replyNotificationsEnabled = null,}) {
  return _then(_CommunityPostNotificationSettingModel(
commentNotificationsEnabled: null == commentNotificationsEnabled ? _self.commentNotificationsEnabled : commentNotificationsEnabled // ignore: cast_nullable_to_non_nullable
as bool,replyNotificationsEnabled: null == replyNotificationsEnabled ? _self.replyNotificationsEnabled : replyNotificationsEnabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$CommunityPostNotificationSettingRequestModel {

 bool get commentNotificationsEnabled; bool get replyNotificationsEnabled;
/// Create a copy of CommunityPostNotificationSettingRequestModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommunityPostNotificationSettingRequestModelCopyWith<CommunityPostNotificationSettingRequestModel> get copyWith => _$CommunityPostNotificationSettingRequestModelCopyWithImpl<CommunityPostNotificationSettingRequestModel>(this as CommunityPostNotificationSettingRequestModel, _$identity);

  /// Serializes this CommunityPostNotificationSettingRequestModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CommunityPostNotificationSettingRequestModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CommunityPostNotificationSettingRequestModel&&(identical(other.commentNotificationsEnabled, _this.commentNotificationsEnabled) || other.commentNotificationsEnabled == _this.commentNotificationsEnabled)&&(identical(other.replyNotificationsEnabled, _this.replyNotificationsEnabled) || other.replyNotificationsEnabled == _this.replyNotificationsEnabled));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CommunityPostNotificationSettingRequestModel;
  return Object.hash(runtimeType,_this.commentNotificationsEnabled,_this.replyNotificationsEnabled);
}

@override
String toString() {
  final _this = this as CommunityPostNotificationSettingRequestModel;
  return 'CommunityPostNotificationSettingRequestModel(commentNotificationsEnabled: ${_this.commentNotificationsEnabled}, replyNotificationsEnabled: ${_this.replyNotificationsEnabled})';
}


}

/// @nodoc
abstract mixin class $CommunityPostNotificationSettingRequestModelCopyWith<$Res>  {
  factory $CommunityPostNotificationSettingRequestModelCopyWith(CommunityPostNotificationSettingRequestModel value, $Res Function(CommunityPostNotificationSettingRequestModel) _then) = _$CommunityPostNotificationSettingRequestModelCopyWithImpl;
@useResult
$Res call({
 bool commentNotificationsEnabled, bool replyNotificationsEnabled
});




}
/// @nodoc
class _$CommunityPostNotificationSettingRequestModelCopyWithImpl<$Res>
    implements $CommunityPostNotificationSettingRequestModelCopyWith<$Res> {
  _$CommunityPostNotificationSettingRequestModelCopyWithImpl(this._self, this._then);

  final CommunityPostNotificationSettingRequestModel _self;
  final $Res Function(CommunityPostNotificationSettingRequestModel) _then;

/// Create a copy of CommunityPostNotificationSettingRequestModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? commentNotificationsEnabled = null,Object? replyNotificationsEnabled = null,}) {
  return _then(CommunityPostNotificationSettingRequestModel(
commentNotificationsEnabled: null == commentNotificationsEnabled ? _self.commentNotificationsEnabled : commentNotificationsEnabled // ignore: cast_nullable_to_non_nullable
as bool,replyNotificationsEnabled: null == replyNotificationsEnabled ? _self.replyNotificationsEnabled : replyNotificationsEnabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [CommunityPostNotificationSettingRequestModel].
extension CommunityPostNotificationSettingRequestModelPatterns on CommunityPostNotificationSettingRequestModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CommunityPostNotificationSettingRequestModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CommunityPostNotificationSettingRequestModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CommunityPostNotificationSettingRequestModel value)  $default,){
final _that = this;
switch (_that) {
case _CommunityPostNotificationSettingRequestModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CommunityPostNotificationSettingRequestModel value)?  $default,){
final _that = this;
switch (_that) {
case _CommunityPostNotificationSettingRequestModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool commentNotificationsEnabled,  bool replyNotificationsEnabled)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CommunityPostNotificationSettingRequestModel() when $default != null:
return $default(_that.commentNotificationsEnabled,_that.replyNotificationsEnabled);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool commentNotificationsEnabled,  bool replyNotificationsEnabled)  $default,) {final _that = this;
switch (_that) {
case _CommunityPostNotificationSettingRequestModel():
return $default(_that.commentNotificationsEnabled,_that.replyNotificationsEnabled);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool commentNotificationsEnabled,  bool replyNotificationsEnabled)?  $default,) {final _that = this;
switch (_that) {
case _CommunityPostNotificationSettingRequestModel() when $default != null:
return $default(_that.commentNotificationsEnabled,_that.replyNotificationsEnabled);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CommunityPostNotificationSettingRequestModel implements CommunityPostNotificationSettingRequestModel {
  const _CommunityPostNotificationSettingRequestModel({required this.commentNotificationsEnabled, required this.replyNotificationsEnabled});
  factory _CommunityPostNotificationSettingRequestModel.fromJson(Map<String, dynamic> json) => _$CommunityPostNotificationSettingRequestModelFromJson(json);

@override final  bool commentNotificationsEnabled;
@override final  bool replyNotificationsEnabled;

/// Create a copy of CommunityPostNotificationSettingRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CommunityPostNotificationSettingRequestModelCopyWith<_CommunityPostNotificationSettingRequestModel> get copyWith => __$CommunityPostNotificationSettingRequestModelCopyWithImpl<_CommunityPostNotificationSettingRequestModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CommunityPostNotificationSettingRequestModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CommunityPostNotificationSettingRequestModel&&(identical(other.commentNotificationsEnabled, commentNotificationsEnabled) || other.commentNotificationsEnabled == commentNotificationsEnabled)&&(identical(other.replyNotificationsEnabled, replyNotificationsEnabled) || other.replyNotificationsEnabled == replyNotificationsEnabled));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,commentNotificationsEnabled,replyNotificationsEnabled);
}

@override
String toString() {
    return 'CommunityPostNotificationSettingRequestModel(commentNotificationsEnabled: $commentNotificationsEnabled, replyNotificationsEnabled: $replyNotificationsEnabled)';
}


}

/// @nodoc
abstract mixin class _$CommunityPostNotificationSettingRequestModelCopyWith<$Res> implements $CommunityPostNotificationSettingRequestModelCopyWith<$Res> {
  factory _$CommunityPostNotificationSettingRequestModelCopyWith(_CommunityPostNotificationSettingRequestModel value, $Res Function(_CommunityPostNotificationSettingRequestModel) _then) = __$CommunityPostNotificationSettingRequestModelCopyWithImpl;
@override @useResult
$Res call({
 bool commentNotificationsEnabled, bool replyNotificationsEnabled
});




}
/// @nodoc
class __$CommunityPostNotificationSettingRequestModelCopyWithImpl<$Res>
    implements _$CommunityPostNotificationSettingRequestModelCopyWith<$Res> {
  __$CommunityPostNotificationSettingRequestModelCopyWithImpl(this._self, this._then);

  final _CommunityPostNotificationSettingRequestModel _self;
  final $Res Function(_CommunityPostNotificationSettingRequestModel) _then;

/// Create a copy of CommunityPostNotificationSettingRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? commentNotificationsEnabled = null,Object? replyNotificationsEnabled = null,}) {
  return _then(_CommunityPostNotificationSettingRequestModel(
commentNotificationsEnabled: null == commentNotificationsEnabled ? _self.commentNotificationsEnabled : commentNotificationsEnabled // ignore: cast_nullable_to_non_nullable
as bool,replyNotificationsEnabled: null == replyNotificationsEnabled ? _self.replyNotificationsEnabled : replyNotificationsEnabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$CommunityPostResponseModel {

 int get id; int get writerId; String get title; String get content; DateTime get meetingAt; CommunityLocationModel get location; int get maxParticipants; String get status; DateTime get createdAt;/// 작성자 닉네임. 탈퇴한 작성자면 null.
 String? get writerNickname;/// 좋아요·스크랩 수와 내 반응.
///
/// 백엔드 스키마: api-docs.json#CommunityPostResponse (v2.27.0, BE #187)
///
/// non-null로 받는다 — 목록·단건·내 스크랩 목록·생성·수정·상태변경 전부 이
/// 4필드를 항상 채운다(DEC-0048). 서버가 빠뜨리면 여기서 파싱이 멈춘다.
/// [liked]·[scrapped]는 와이어 키가 `isLikedByRequester`·`isScrappedByRequester`다.
 int get likeCount; int get scrapCount;@JsonKey(name: 'isLikedByRequester') bool get liked;@JsonKey(name: 'isScrappedByRequester') bool get scrapped;/// 이 글의 댓글·답글 알림 수신 설정. **단건 조회에서만 실린다.**
///
/// null인 경우가 둘이다 — 목록 응답은 이 키를 아예 싣지 않고(서버가 단건에서만
/// 채운다), 비로그인 단건 조회는 보여줄 설정이 없어 명시적 null이 온다.
/// 그래서 [likeCount]처럼 non-null로 받으면 목록 파싱이 통째로 멈춘다.
 CommunityPostNotificationSettingModel? get notificationSettings; int? get currentParticipants; bool? get chatJoined;
/// Create a copy of CommunityPostResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommunityPostResponseModelCopyWith<CommunityPostResponseModel> get copyWith => _$CommunityPostResponseModelCopyWithImpl<CommunityPostResponseModel>(this as CommunityPostResponseModel, _$identity);

  /// Serializes this CommunityPostResponseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CommunityPostResponseModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CommunityPostResponseModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.writerId, _this.writerId) || other.writerId == _this.writerId)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.content, _this.content) || other.content == _this.content)&&(identical(other.meetingAt, _this.meetingAt) || other.meetingAt == _this.meetingAt)&&(identical(other.location, _this.location) || other.location == _this.location)&&(identical(other.maxParticipants, _this.maxParticipants) || other.maxParticipants == _this.maxParticipants)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.writerNickname, _this.writerNickname) || other.writerNickname == _this.writerNickname)&&(identical(other.likeCount, _this.likeCount) || other.likeCount == _this.likeCount)&&(identical(other.scrapCount, _this.scrapCount) || other.scrapCount == _this.scrapCount)&&(identical(other.liked, _this.liked) || other.liked == _this.liked)&&(identical(other.scrapped, _this.scrapped) || other.scrapped == _this.scrapped)&&(identical(other.notificationSettings, _this.notificationSettings) || other.notificationSettings == _this.notificationSettings)&&(identical(other.currentParticipants, _this.currentParticipants) || other.currentParticipants == _this.currentParticipants)&&(identical(other.chatJoined, _this.chatJoined) || other.chatJoined == _this.chatJoined));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CommunityPostResponseModel;
  return Object.hash(runtimeType,_this.id,_this.writerId,_this.title,_this.content,_this.meetingAt,_this.location,_this.maxParticipants,_this.status,_this.createdAt,_this.writerNickname,_this.likeCount,_this.scrapCount,_this.liked,_this.scrapped,_this.notificationSettings,_this.currentParticipants,_this.chatJoined);
}

@override
String toString() {
  final _this = this as CommunityPostResponseModel;
  return 'CommunityPostResponseModel(id: ${_this.id}, writerId: ${_this.writerId}, title: ${_this.title}, content: ${_this.content}, meetingAt: ${_this.meetingAt}, location: ${_this.location}, maxParticipants: ${_this.maxParticipants}, status: ${_this.status}, createdAt: ${_this.createdAt}, writerNickname: ${_this.writerNickname}, likeCount: ${_this.likeCount}, scrapCount: ${_this.scrapCount}, liked: ${_this.liked}, scrapped: ${_this.scrapped}, notificationSettings: ${_this.notificationSettings}, currentParticipants: ${_this.currentParticipants}, chatJoined: ${_this.chatJoined})';
}


}

/// @nodoc
abstract mixin class $CommunityPostResponseModelCopyWith<$Res>  {
  factory $CommunityPostResponseModelCopyWith(CommunityPostResponseModel value, $Res Function(CommunityPostResponseModel) _then) = _$CommunityPostResponseModelCopyWithImpl;
@useResult
$Res call({
 int id, int writerId, String title, String content, DateTime meetingAt, CommunityLocationModel location, int maxParticipants, String status, DateTime createdAt, String? writerNickname, int likeCount, int scrapCount,@JsonKey(name: 'isLikedByRequester') bool liked,@JsonKey(name: 'isScrappedByRequester') bool scrapped, CommunityPostNotificationSettingModel? notificationSettings, int? currentParticipants, bool? chatJoined
});


$CommunityLocationModelCopyWith<$Res> get location;$CommunityPostNotificationSettingModelCopyWith<$Res>? get notificationSettings;

}
/// @nodoc
class _$CommunityPostResponseModelCopyWithImpl<$Res>
    implements $CommunityPostResponseModelCopyWith<$Res> {
  _$CommunityPostResponseModelCopyWithImpl(this._self, this._then);

  final CommunityPostResponseModel _self;
  final $Res Function(CommunityPostResponseModel) _then;

/// Create a copy of CommunityPostResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? writerId = null,Object? title = null,Object? content = null,Object? meetingAt = null,Object? location = null,Object? maxParticipants = null,Object? status = null,Object? createdAt = null,Object? writerNickname = freezed,Object? likeCount = null,Object? scrapCount = null,Object? liked = null,Object? scrapped = null,Object? notificationSettings = freezed,Object? currentParticipants = freezed,Object? chatJoined = freezed,}) {
  return _then(CommunityPostResponseModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,writerId: null == writerId ? _self.writerId : writerId // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,meetingAt: null == meetingAt ? _self.meetingAt : meetingAt // ignore: cast_nullable_to_non_nullable
as DateTime,location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as CommunityLocationModel,maxParticipants: null == maxParticipants ? _self.maxParticipants : maxParticipants // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,writerNickname: freezed == writerNickname ? _self.writerNickname : writerNickname // ignore: cast_nullable_to_non_nullable
as String?,likeCount: null == likeCount ? _self.likeCount : likeCount // ignore: cast_nullable_to_non_nullable
as int,scrapCount: null == scrapCount ? _self.scrapCount : scrapCount // ignore: cast_nullable_to_non_nullable
as int,liked: null == liked ? _self.liked : liked // ignore: cast_nullable_to_non_nullable
as bool,scrapped: null == scrapped ? _self.scrapped : scrapped // ignore: cast_nullable_to_non_nullable
as bool,notificationSettings: freezed == notificationSettings ? _self.notificationSettings : notificationSettings // ignore: cast_nullable_to_non_nullable
as CommunityPostNotificationSettingModel?,currentParticipants: freezed == currentParticipants ? _self.currentParticipants : currentParticipants // ignore: cast_nullable_to_non_nullable
as int?,chatJoined: freezed == chatJoined ? _self.chatJoined : chatJoined // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}
/// Create a copy of CommunityPostResponseModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CommunityLocationModelCopyWith<$Res> get location {
  
  return $CommunityLocationModelCopyWith<$Res>(_self.location, (value) {
    return _then(_self.copyWith(location: value));
  });
}/// Create a copy of CommunityPostResponseModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CommunityPostNotificationSettingModelCopyWith<$Res>? get notificationSettings {
    if (_self.notificationSettings == null) {
    return null;
  }

  return $CommunityPostNotificationSettingModelCopyWith<$Res>(_self.notificationSettings!, (value) {
    return _then(_self.copyWith(notificationSettings: value));
  });
}
}


/// Adds pattern-matching-related methods to [CommunityPostResponseModel].
extension CommunityPostResponseModelPatterns on CommunityPostResponseModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CommunityPostResponseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CommunityPostResponseModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CommunityPostResponseModel value)  $default,){
final _that = this;
switch (_that) {
case _CommunityPostResponseModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CommunityPostResponseModel value)?  $default,){
final _that = this;
switch (_that) {
case _CommunityPostResponseModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int writerId,  String title,  String content,  DateTime meetingAt,  CommunityLocationModel location,  int maxParticipants,  String status,  DateTime createdAt,  String? writerNickname,  int likeCount,  int scrapCount, @JsonKey(name: 'isLikedByRequester')  bool liked, @JsonKey(name: 'isScrappedByRequester')  bool scrapped,  CommunityPostNotificationSettingModel? notificationSettings,  int? currentParticipants,  bool? chatJoined)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CommunityPostResponseModel() when $default != null:
return $default(_that.id,_that.writerId,_that.title,_that.content,_that.meetingAt,_that.location,_that.maxParticipants,_that.status,_that.createdAt,_that.writerNickname,_that.likeCount,_that.scrapCount,_that.liked,_that.scrapped,_that.notificationSettings,_that.currentParticipants,_that.chatJoined);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int writerId,  String title,  String content,  DateTime meetingAt,  CommunityLocationModel location,  int maxParticipants,  String status,  DateTime createdAt,  String? writerNickname,  int likeCount,  int scrapCount, @JsonKey(name: 'isLikedByRequester')  bool liked, @JsonKey(name: 'isScrappedByRequester')  bool scrapped,  CommunityPostNotificationSettingModel? notificationSettings,  int? currentParticipants,  bool? chatJoined)  $default,) {final _that = this;
switch (_that) {
case _CommunityPostResponseModel():
return $default(_that.id,_that.writerId,_that.title,_that.content,_that.meetingAt,_that.location,_that.maxParticipants,_that.status,_that.createdAt,_that.writerNickname,_that.likeCount,_that.scrapCount,_that.liked,_that.scrapped,_that.notificationSettings,_that.currentParticipants,_that.chatJoined);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int writerId,  String title,  String content,  DateTime meetingAt,  CommunityLocationModel location,  int maxParticipants,  String status,  DateTime createdAt,  String? writerNickname,  int likeCount,  int scrapCount, @JsonKey(name: 'isLikedByRequester')  bool liked, @JsonKey(name: 'isScrappedByRequester')  bool scrapped,  CommunityPostNotificationSettingModel? notificationSettings,  int? currentParticipants,  bool? chatJoined)?  $default,) {final _that = this;
switch (_that) {
case _CommunityPostResponseModel() when $default != null:
return $default(_that.id,_that.writerId,_that.title,_that.content,_that.meetingAt,_that.location,_that.maxParticipants,_that.status,_that.createdAt,_that.writerNickname,_that.likeCount,_that.scrapCount,_that.liked,_that.scrapped,_that.notificationSettings,_that.currentParticipants,_that.chatJoined);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CommunityPostResponseModel implements CommunityPostResponseModel {
  const _CommunityPostResponseModel({required this.id, required this.writerId, required this.title, required this.content, required this.meetingAt, required this.location, required this.maxParticipants, required this.status, required this.createdAt, this.writerNickname, required this.likeCount, required this.scrapCount, @JsonKey(name: 'isLikedByRequester') required this.liked, @JsonKey(name: 'isScrappedByRequester') required this.scrapped, this.notificationSettings, this.currentParticipants, this.chatJoined});
  factory _CommunityPostResponseModel.fromJson(Map<String, dynamic> json) => _$CommunityPostResponseModelFromJson(json);

@override final  int id;
@override final  int writerId;
@override final  String title;
@override final  String content;
@override final  DateTime meetingAt;
@override final  CommunityLocationModel location;
@override final  int maxParticipants;
@override final  String status;
@override final  DateTime createdAt;
/// 작성자 닉네임. 탈퇴한 작성자면 null.
@override final  String? writerNickname;
/// 좋아요·스크랩 수와 내 반응.
///
/// 백엔드 스키마: api-docs.json#CommunityPostResponse (v2.27.0, BE #187)
///
/// non-null로 받는다 — 목록·단건·내 스크랩 목록·생성·수정·상태변경 전부 이
/// 4필드를 항상 채운다(DEC-0048). 서버가 빠뜨리면 여기서 파싱이 멈춘다.
/// [liked]·[scrapped]는 와이어 키가 `isLikedByRequester`·`isScrappedByRequester`다.
@override final  int likeCount;
@override final  int scrapCount;
@override@JsonKey(name: 'isLikedByRequester') final  bool liked;
@override@JsonKey(name: 'isScrappedByRequester') final  bool scrapped;
/// 이 글의 댓글·답글 알림 수신 설정. **단건 조회에서만 실린다.**
///
/// null인 경우가 둘이다 — 목록 응답은 이 키를 아예 싣지 않고(서버가 단건에서만
/// 채운다), 비로그인 단건 조회는 보여줄 설정이 없어 명시적 null이 온다.
/// 그래서 [likeCount]처럼 non-null로 받으면 목록 파싱이 통째로 멈춘다.
@override final  CommunityPostNotificationSettingModel? notificationSettings;
@override final  int? currentParticipants;
@override final  bool? chatJoined;

/// Create a copy of CommunityPostResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CommunityPostResponseModelCopyWith<_CommunityPostResponseModel> get copyWith => __$CommunityPostResponseModelCopyWithImpl<_CommunityPostResponseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CommunityPostResponseModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CommunityPostResponseModel&&(identical(other.id, id) || other.id == id)&&(identical(other.writerId, writerId) || other.writerId == writerId)&&(identical(other.title, title) || other.title == title)&&(identical(other.content, content) || other.content == content)&&(identical(other.meetingAt, meetingAt) || other.meetingAt == meetingAt)&&(identical(other.location, location) || other.location == location)&&(identical(other.maxParticipants, maxParticipants) || other.maxParticipants == maxParticipants)&&(identical(other.status, status) || other.status == status)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.writerNickname, writerNickname) || other.writerNickname == writerNickname)&&(identical(other.likeCount, likeCount) || other.likeCount == likeCount)&&(identical(other.scrapCount, scrapCount) || other.scrapCount == scrapCount)&&(identical(other.liked, liked) || other.liked == liked)&&(identical(other.scrapped, scrapped) || other.scrapped == scrapped)&&(identical(other.notificationSettings, notificationSettings) || other.notificationSettings == notificationSettings)&&(identical(other.currentParticipants, currentParticipants) || other.currentParticipants == currentParticipants)&&(identical(other.chatJoined, chatJoined) || other.chatJoined == chatJoined));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,writerId,title,content,meetingAt,location,maxParticipants,status,createdAt,writerNickname,likeCount,scrapCount,liked,scrapped,notificationSettings,currentParticipants,chatJoined);
}

@override
String toString() {
    return 'CommunityPostResponseModel(id: $id, writerId: $writerId, title: $title, content: $content, meetingAt: $meetingAt, location: $location, maxParticipants: $maxParticipants, status: $status, createdAt: $createdAt, writerNickname: $writerNickname, likeCount: $likeCount, scrapCount: $scrapCount, liked: $liked, scrapped: $scrapped, notificationSettings: $notificationSettings, currentParticipants: $currentParticipants, chatJoined: $chatJoined)';
}


}

/// @nodoc
abstract mixin class _$CommunityPostResponseModelCopyWith<$Res> implements $CommunityPostResponseModelCopyWith<$Res> {
  factory _$CommunityPostResponseModelCopyWith(_CommunityPostResponseModel value, $Res Function(_CommunityPostResponseModel) _then) = __$CommunityPostResponseModelCopyWithImpl;
@override @useResult
$Res call({
 int id, int writerId, String title, String content, DateTime meetingAt, CommunityLocationModel location, int maxParticipants, String status, DateTime createdAt, String? writerNickname, int likeCount, int scrapCount,@JsonKey(name: 'isLikedByRequester') bool liked,@JsonKey(name: 'isScrappedByRequester') bool scrapped, CommunityPostNotificationSettingModel? notificationSettings, int? currentParticipants, bool? chatJoined
});


@override $CommunityLocationModelCopyWith<$Res> get location;@override $CommunityPostNotificationSettingModelCopyWith<$Res>? get notificationSettings;

}
/// @nodoc
class __$CommunityPostResponseModelCopyWithImpl<$Res>
    implements _$CommunityPostResponseModelCopyWith<$Res> {
  __$CommunityPostResponseModelCopyWithImpl(this._self, this._then);

  final _CommunityPostResponseModel _self;
  final $Res Function(_CommunityPostResponseModel) _then;

/// Create a copy of CommunityPostResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? writerId = null,Object? title = null,Object? content = null,Object? meetingAt = null,Object? location = null,Object? maxParticipants = null,Object? status = null,Object? createdAt = null,Object? writerNickname = freezed,Object? likeCount = null,Object? scrapCount = null,Object? liked = null,Object? scrapped = null,Object? notificationSettings = freezed,Object? currentParticipants = freezed,Object? chatJoined = freezed,}) {
  return _then(_CommunityPostResponseModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,writerId: null == writerId ? _self.writerId : writerId // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,meetingAt: null == meetingAt ? _self.meetingAt : meetingAt // ignore: cast_nullable_to_non_nullable
as DateTime,location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as CommunityLocationModel,maxParticipants: null == maxParticipants ? _self.maxParticipants : maxParticipants // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,writerNickname: freezed == writerNickname ? _self.writerNickname : writerNickname // ignore: cast_nullable_to_non_nullable
as String?,likeCount: null == likeCount ? _self.likeCount : likeCount // ignore: cast_nullable_to_non_nullable
as int,scrapCount: null == scrapCount ? _self.scrapCount : scrapCount // ignore: cast_nullable_to_non_nullable
as int,liked: null == liked ? _self.liked : liked // ignore: cast_nullable_to_non_nullable
as bool,scrapped: null == scrapped ? _self.scrapped : scrapped // ignore: cast_nullable_to_non_nullable
as bool,notificationSettings: freezed == notificationSettings ? _self.notificationSettings : notificationSettings // ignore: cast_nullable_to_non_nullable
as CommunityPostNotificationSettingModel?,currentParticipants: freezed == currentParticipants ? _self.currentParticipants : currentParticipants // ignore: cast_nullable_to_non_nullable
as int?,chatJoined: freezed == chatJoined ? _self.chatJoined : chatJoined // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

/// Create a copy of CommunityPostResponseModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CommunityLocationModelCopyWith<$Res> get location {
  
  return $CommunityLocationModelCopyWith<$Res>(_self.location, (value) {
    return _then(_self.copyWith(location: value));
  });
}/// Create a copy of CommunityPostResponseModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CommunityPostNotificationSettingModelCopyWith<$Res>? get notificationSettings {
    if (_self.notificationSettings == null) {
    return null;
  }

  return $CommunityPostNotificationSettingModelCopyWith<$Res>(_self.notificationSettings!, (value) {
    return _then(_self.copyWith(notificationSettings: value));
  });
}
}


/// @nodoc
mixin _$CommunityPostListResponseModel {

 List<CommunityPostResponseModel> get content; CursorInfoModel get cursor;
/// Create a copy of CommunityPostListResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommunityPostListResponseModelCopyWith<CommunityPostListResponseModel> get copyWith => _$CommunityPostListResponseModelCopyWithImpl<CommunityPostListResponseModel>(this as CommunityPostListResponseModel, _$identity);

  /// Serializes this CommunityPostListResponseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CommunityPostListResponseModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CommunityPostListResponseModel&&const DeepCollectionEquality().equals(other.content, _this.content)&&(identical(other.cursor, _this.cursor) || other.cursor == _this.cursor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CommunityPostListResponseModel;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.content),_this.cursor);
}

@override
String toString() {
  final _this = this as CommunityPostListResponseModel;
  return 'CommunityPostListResponseModel(content: ${_this.content}, cursor: ${_this.cursor})';
}


}

/// @nodoc
abstract mixin class $CommunityPostListResponseModelCopyWith<$Res>  {
  factory $CommunityPostListResponseModelCopyWith(CommunityPostListResponseModel value, $Res Function(CommunityPostListResponseModel) _then) = _$CommunityPostListResponseModelCopyWithImpl;
@useResult
$Res call({
 List<CommunityPostResponseModel> content, CursorInfoModel cursor
});


$CursorInfoModelCopyWith<$Res> get cursor;

}
/// @nodoc
class _$CommunityPostListResponseModelCopyWithImpl<$Res>
    implements $CommunityPostListResponseModelCopyWith<$Res> {
  _$CommunityPostListResponseModelCopyWithImpl(this._self, this._then);

  final CommunityPostListResponseModel _self;
  final $Res Function(CommunityPostListResponseModel) _then;

/// Create a copy of CommunityPostListResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? content = null,Object? cursor = null,}) {
  return _then(CommunityPostListResponseModel(
content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as List<CommunityPostResponseModel>,cursor: null == cursor ? _self.cursor : cursor // ignore: cast_nullable_to_non_nullable
as CursorInfoModel,
  ));
}
/// Create a copy of CommunityPostListResponseModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CursorInfoModelCopyWith<$Res> get cursor {
  
  return $CursorInfoModelCopyWith<$Res>(_self.cursor, (value) {
    return _then(_self.copyWith(cursor: value));
  });
}
}


/// Adds pattern-matching-related methods to [CommunityPostListResponseModel].
extension CommunityPostListResponseModelPatterns on CommunityPostListResponseModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CommunityPostListResponseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CommunityPostListResponseModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CommunityPostListResponseModel value)  $default,){
final _that = this;
switch (_that) {
case _CommunityPostListResponseModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CommunityPostListResponseModel value)?  $default,){
final _that = this;
switch (_that) {
case _CommunityPostListResponseModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<CommunityPostResponseModel> content,  CursorInfoModel cursor)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CommunityPostListResponseModel() when $default != null:
return $default(_that.content,_that.cursor);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<CommunityPostResponseModel> content,  CursorInfoModel cursor)  $default,) {final _that = this;
switch (_that) {
case _CommunityPostListResponseModel():
return $default(_that.content,_that.cursor);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<CommunityPostResponseModel> content,  CursorInfoModel cursor)?  $default,) {final _that = this;
switch (_that) {
case _CommunityPostListResponseModel() when $default != null:
return $default(_that.content,_that.cursor);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CommunityPostListResponseModel implements CommunityPostListResponseModel {
  const _CommunityPostListResponseModel({required  List<CommunityPostResponseModel> content, required this.cursor}): _content = content;
  factory _CommunityPostListResponseModel.fromJson(Map<String, dynamic> json) => _$CommunityPostListResponseModelFromJson(json);

 final  List<CommunityPostResponseModel> _content;
@override List<CommunityPostResponseModel> get content {
  if (_content is EqualUnmodifiableListView) return _content;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_content);
}

@override final  CursorInfoModel cursor;

/// Create a copy of CommunityPostListResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CommunityPostListResponseModelCopyWith<_CommunityPostListResponseModel> get copyWith => __$CommunityPostListResponseModelCopyWithImpl<_CommunityPostListResponseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CommunityPostListResponseModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CommunityPostListResponseModel&&const DeepCollectionEquality().equals(other.content, _content)&&(identical(other.cursor, cursor) || other.cursor == cursor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_content),cursor);
}

@override
String toString() {
    return 'CommunityPostListResponseModel(content: $content, cursor: $cursor)';
}


}

/// @nodoc
abstract mixin class _$CommunityPostListResponseModelCopyWith<$Res> implements $CommunityPostListResponseModelCopyWith<$Res> {
  factory _$CommunityPostListResponseModelCopyWith(_CommunityPostListResponseModel value, $Res Function(_CommunityPostListResponseModel) _then) = __$CommunityPostListResponseModelCopyWithImpl;
@override @useResult
$Res call({
 List<CommunityPostResponseModel> content, CursorInfoModel cursor
});


@override $CursorInfoModelCopyWith<$Res> get cursor;

}
/// @nodoc
class __$CommunityPostListResponseModelCopyWithImpl<$Res>
    implements _$CommunityPostListResponseModelCopyWith<$Res> {
  __$CommunityPostListResponseModelCopyWithImpl(this._self, this._then);

  final _CommunityPostListResponseModel _self;
  final $Res Function(_CommunityPostListResponseModel) _then;

/// Create a copy of CommunityPostListResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? content = null,Object? cursor = null,}) {
  return _then(_CommunityPostListResponseModel(
content: null == content ? _self._content : content // ignore: cast_nullable_to_non_nullable
as List<CommunityPostResponseModel>,cursor: null == cursor ? _self.cursor : cursor // ignore: cast_nullable_to_non_nullable
as CursorInfoModel,
  ));
}

/// Create a copy of CommunityPostListResponseModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CursorInfoModelCopyWith<$Res> get cursor {
  
  return $CursorInfoModelCopyWith<$Res>(_self.cursor, (value) {
    return _then(_self.copyWith(cursor: value));
  });
}
}


/// @nodoc
mixin _$CommunityScrapListResponseModel {

 List<CommunityPostResponseModel> get content; bool get hasNext; int? get nextCursor;
/// Create a copy of CommunityScrapListResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommunityScrapListResponseModelCopyWith<CommunityScrapListResponseModel> get copyWith => _$CommunityScrapListResponseModelCopyWithImpl<CommunityScrapListResponseModel>(this as CommunityScrapListResponseModel, _$identity);

  /// Serializes this CommunityScrapListResponseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CommunityScrapListResponseModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CommunityScrapListResponseModel&&const DeepCollectionEquality().equals(other.content, _this.content)&&(identical(other.hasNext, _this.hasNext) || other.hasNext == _this.hasNext)&&(identical(other.nextCursor, _this.nextCursor) || other.nextCursor == _this.nextCursor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CommunityScrapListResponseModel;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.content),_this.hasNext,_this.nextCursor);
}

@override
String toString() {
  final _this = this as CommunityScrapListResponseModel;
  return 'CommunityScrapListResponseModel(content: ${_this.content}, hasNext: ${_this.hasNext}, nextCursor: ${_this.nextCursor})';
}


}

/// @nodoc
abstract mixin class $CommunityScrapListResponseModelCopyWith<$Res>  {
  factory $CommunityScrapListResponseModelCopyWith(CommunityScrapListResponseModel value, $Res Function(CommunityScrapListResponseModel) _then) = _$CommunityScrapListResponseModelCopyWithImpl;
@useResult
$Res call({
 List<CommunityPostResponseModel> content, bool hasNext, int? nextCursor
});




}
/// @nodoc
class _$CommunityScrapListResponseModelCopyWithImpl<$Res>
    implements $CommunityScrapListResponseModelCopyWith<$Res> {
  _$CommunityScrapListResponseModelCopyWithImpl(this._self, this._then);

  final CommunityScrapListResponseModel _self;
  final $Res Function(CommunityScrapListResponseModel) _then;

/// Create a copy of CommunityScrapListResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? content = null,Object? hasNext = null,Object? nextCursor = freezed,}) {
  return _then(CommunityScrapListResponseModel(
content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as List<CommunityPostResponseModel>,hasNext: null == hasNext ? _self.hasNext : hasNext // ignore: cast_nullable_to_non_nullable
as bool,nextCursor: freezed == nextCursor ? _self.nextCursor : nextCursor // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [CommunityScrapListResponseModel].
extension CommunityScrapListResponseModelPatterns on CommunityScrapListResponseModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CommunityScrapListResponseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CommunityScrapListResponseModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CommunityScrapListResponseModel value)  $default,){
final _that = this;
switch (_that) {
case _CommunityScrapListResponseModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CommunityScrapListResponseModel value)?  $default,){
final _that = this;
switch (_that) {
case _CommunityScrapListResponseModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<CommunityPostResponseModel> content,  bool hasNext,  int? nextCursor)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CommunityScrapListResponseModel() when $default != null:
return $default(_that.content,_that.hasNext,_that.nextCursor);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<CommunityPostResponseModel> content,  bool hasNext,  int? nextCursor)  $default,) {final _that = this;
switch (_that) {
case _CommunityScrapListResponseModel():
return $default(_that.content,_that.hasNext,_that.nextCursor);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<CommunityPostResponseModel> content,  bool hasNext,  int? nextCursor)?  $default,) {final _that = this;
switch (_that) {
case _CommunityScrapListResponseModel() when $default != null:
return $default(_that.content,_that.hasNext,_that.nextCursor);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CommunityScrapListResponseModel implements CommunityScrapListResponseModel {
  const _CommunityScrapListResponseModel({required  List<CommunityPostResponseModel> content, required this.hasNext, this.nextCursor}): _content = content;
  factory _CommunityScrapListResponseModel.fromJson(Map<String, dynamic> json) => _$CommunityScrapListResponseModelFromJson(json);

 final  List<CommunityPostResponseModel> _content;
@override List<CommunityPostResponseModel> get content {
  if (_content is EqualUnmodifiableListView) return _content;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_content);
}

@override final  bool hasNext;
@override final  int? nextCursor;

/// Create a copy of CommunityScrapListResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CommunityScrapListResponseModelCopyWith<_CommunityScrapListResponseModel> get copyWith => __$CommunityScrapListResponseModelCopyWithImpl<_CommunityScrapListResponseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CommunityScrapListResponseModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CommunityScrapListResponseModel&&const DeepCollectionEquality().equals(other.content, _content)&&(identical(other.hasNext, hasNext) || other.hasNext == hasNext)&&(identical(other.nextCursor, nextCursor) || other.nextCursor == nextCursor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_content),hasNext,nextCursor);
}

@override
String toString() {
    return 'CommunityScrapListResponseModel(content: $content, hasNext: $hasNext, nextCursor: $nextCursor)';
}


}

/// @nodoc
abstract mixin class _$CommunityScrapListResponseModelCopyWith<$Res> implements $CommunityScrapListResponseModelCopyWith<$Res> {
  factory _$CommunityScrapListResponseModelCopyWith(_CommunityScrapListResponseModel value, $Res Function(_CommunityScrapListResponseModel) _then) = __$CommunityScrapListResponseModelCopyWithImpl;
@override @useResult
$Res call({
 List<CommunityPostResponseModel> content, bool hasNext, int? nextCursor
});




}
/// @nodoc
class __$CommunityScrapListResponseModelCopyWithImpl<$Res>
    implements _$CommunityScrapListResponseModelCopyWith<$Res> {
  __$CommunityScrapListResponseModelCopyWithImpl(this._self, this._then);

  final _CommunityScrapListResponseModel _self;
  final $Res Function(_CommunityScrapListResponseModel) _then;

/// Create a copy of CommunityScrapListResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? content = null,Object? hasNext = null,Object? nextCursor = freezed,}) {
  return _then(_CommunityScrapListResponseModel(
content: null == content ? _self._content : content // ignore: cast_nullable_to_non_nullable
as List<CommunityPostResponseModel>,hasNext: null == hasNext ? _self.hasNext : hasNext // ignore: cast_nullable_to_non_nullable
as bool,nextCursor: freezed == nextCursor ? _self.nextCursor : nextCursor // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$CommunityCountryResponseModel {

 String? get countryCode;
/// Create a copy of CommunityCountryResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommunityCountryResponseModelCopyWith<CommunityCountryResponseModel> get copyWith => _$CommunityCountryResponseModelCopyWithImpl<CommunityCountryResponseModel>(this as CommunityCountryResponseModel, _$identity);

  /// Serializes this CommunityCountryResponseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CommunityCountryResponseModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CommunityCountryResponseModel&&(identical(other.countryCode, _this.countryCode) || other.countryCode == _this.countryCode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CommunityCountryResponseModel;
  return Object.hash(runtimeType,_this.countryCode);
}

@override
String toString() {
  final _this = this as CommunityCountryResponseModel;
  return 'CommunityCountryResponseModel(countryCode: ${_this.countryCode})';
}


}

/// @nodoc
abstract mixin class $CommunityCountryResponseModelCopyWith<$Res>  {
  factory $CommunityCountryResponseModelCopyWith(CommunityCountryResponseModel value, $Res Function(CommunityCountryResponseModel) _then) = _$CommunityCountryResponseModelCopyWithImpl;
@useResult
$Res call({
 String? countryCode
});




}
/// @nodoc
class _$CommunityCountryResponseModelCopyWithImpl<$Res>
    implements $CommunityCountryResponseModelCopyWith<$Res> {
  _$CommunityCountryResponseModelCopyWithImpl(this._self, this._then);

  final CommunityCountryResponseModel _self;
  final $Res Function(CommunityCountryResponseModel) _then;

/// Create a copy of CommunityCountryResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? countryCode = freezed,}) {
  return _then(CommunityCountryResponseModel(
countryCode: freezed == countryCode ? _self.countryCode : countryCode // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CommunityCountryResponseModel].
extension CommunityCountryResponseModelPatterns on CommunityCountryResponseModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CommunityCountryResponseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CommunityCountryResponseModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CommunityCountryResponseModel value)  $default,){
final _that = this;
switch (_that) {
case _CommunityCountryResponseModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CommunityCountryResponseModel value)?  $default,){
final _that = this;
switch (_that) {
case _CommunityCountryResponseModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? countryCode)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CommunityCountryResponseModel() when $default != null:
return $default(_that.countryCode);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? countryCode)  $default,) {final _that = this;
switch (_that) {
case _CommunityCountryResponseModel():
return $default(_that.countryCode);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? countryCode)?  $default,) {final _that = this;
switch (_that) {
case _CommunityCountryResponseModel() when $default != null:
return $default(_that.countryCode);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CommunityCountryResponseModel implements CommunityCountryResponseModel {
  const _CommunityCountryResponseModel({this.countryCode});
  factory _CommunityCountryResponseModel.fromJson(Map<String, dynamic> json) => _$CommunityCountryResponseModelFromJson(json);

@override final  String? countryCode;

/// Create a copy of CommunityCountryResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CommunityCountryResponseModelCopyWith<_CommunityCountryResponseModel> get copyWith => __$CommunityCountryResponseModelCopyWithImpl<_CommunityCountryResponseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CommunityCountryResponseModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CommunityCountryResponseModel&&(identical(other.countryCode, countryCode) || other.countryCode == countryCode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,countryCode);
}

@override
String toString() {
    return 'CommunityCountryResponseModel(countryCode: $countryCode)';
}


}

/// @nodoc
abstract mixin class _$CommunityCountryResponseModelCopyWith<$Res> implements $CommunityCountryResponseModelCopyWith<$Res> {
  factory _$CommunityCountryResponseModelCopyWith(_CommunityCountryResponseModel value, $Res Function(_CommunityCountryResponseModel) _then) = __$CommunityCountryResponseModelCopyWithImpl;
@override @useResult
$Res call({
 String? countryCode
});




}
/// @nodoc
class __$CommunityCountryResponseModelCopyWithImpl<$Res>
    implements _$CommunityCountryResponseModelCopyWith<$Res> {
  __$CommunityCountryResponseModelCopyWithImpl(this._self, this._then);

  final _CommunityCountryResponseModel _self;
  final $Res Function(_CommunityCountryResponseModel) _then;

/// Create a copy of CommunityCountryResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? countryCode = freezed,}) {
  return _then(_CommunityCountryResponseModel(
countryCode: freezed == countryCode ? _self.countryCode : countryCode // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$CommunityLocationRequestModel {

 double get latitude; double get longitude;/// 만나는 곳 — 최대 50자. 예: `어린이대공원 정문`
 String get placeName;
/// Create a copy of CommunityLocationRequestModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommunityLocationRequestModelCopyWith<CommunityLocationRequestModel> get copyWith => _$CommunityLocationRequestModelCopyWithImpl<CommunityLocationRequestModel>(this as CommunityLocationRequestModel, _$identity);

  /// Serializes this CommunityLocationRequestModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CommunityLocationRequestModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CommunityLocationRequestModel&&(identical(other.latitude, _this.latitude) || other.latitude == _this.latitude)&&(identical(other.longitude, _this.longitude) || other.longitude == _this.longitude)&&(identical(other.placeName, _this.placeName) || other.placeName == _this.placeName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CommunityLocationRequestModel;
  return Object.hash(runtimeType,_this.latitude,_this.longitude,_this.placeName);
}

@override
String toString() {
  final _this = this as CommunityLocationRequestModel;
  return 'CommunityLocationRequestModel(latitude: ${_this.latitude}, longitude: ${_this.longitude}, placeName: ${_this.placeName})';
}


}

/// @nodoc
abstract mixin class $CommunityLocationRequestModelCopyWith<$Res>  {
  factory $CommunityLocationRequestModelCopyWith(CommunityLocationRequestModel value, $Res Function(CommunityLocationRequestModel) _then) = _$CommunityLocationRequestModelCopyWithImpl;
@useResult
$Res call({
 double latitude, double longitude, String placeName
});




}
/// @nodoc
class _$CommunityLocationRequestModelCopyWithImpl<$Res>
    implements $CommunityLocationRequestModelCopyWith<$Res> {
  _$CommunityLocationRequestModelCopyWithImpl(this._self, this._then);

  final CommunityLocationRequestModel _self;
  final $Res Function(CommunityLocationRequestModel) _then;

/// Create a copy of CommunityLocationRequestModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? latitude = null,Object? longitude = null,Object? placeName = null,}) {
  return _then(CommunityLocationRequestModel(
latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,placeName: null == placeName ? _self.placeName : placeName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [CommunityLocationRequestModel].
extension CommunityLocationRequestModelPatterns on CommunityLocationRequestModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CommunityLocationRequestModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CommunityLocationRequestModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CommunityLocationRequestModel value)  $default,){
final _that = this;
switch (_that) {
case _CommunityLocationRequestModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CommunityLocationRequestModel value)?  $default,){
final _that = this;
switch (_that) {
case _CommunityLocationRequestModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double latitude,  double longitude,  String placeName)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CommunityLocationRequestModel() when $default != null:
return $default(_that.latitude,_that.longitude,_that.placeName);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double latitude,  double longitude,  String placeName)  $default,) {final _that = this;
switch (_that) {
case _CommunityLocationRequestModel():
return $default(_that.latitude,_that.longitude,_that.placeName);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double latitude,  double longitude,  String placeName)?  $default,) {final _that = this;
switch (_that) {
case _CommunityLocationRequestModel() when $default != null:
return $default(_that.latitude,_that.longitude,_that.placeName);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CommunityLocationRequestModel implements CommunityLocationRequestModel {
  const _CommunityLocationRequestModel({required this.latitude, required this.longitude, required this.placeName});
  factory _CommunityLocationRequestModel.fromJson(Map<String, dynamic> json) => _$CommunityLocationRequestModelFromJson(json);

@override final  double latitude;
@override final  double longitude;
/// 만나는 곳 — 최대 50자. 예: `어린이대공원 정문`
@override final  String placeName;

/// Create a copy of CommunityLocationRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CommunityLocationRequestModelCopyWith<_CommunityLocationRequestModel> get copyWith => __$CommunityLocationRequestModelCopyWithImpl<_CommunityLocationRequestModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CommunityLocationRequestModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CommunityLocationRequestModel&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.placeName, placeName) || other.placeName == placeName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,latitude,longitude,placeName);
}

@override
String toString() {
    return 'CommunityLocationRequestModel(latitude: $latitude, longitude: $longitude, placeName: $placeName)';
}


}

/// @nodoc
abstract mixin class _$CommunityLocationRequestModelCopyWith<$Res> implements $CommunityLocationRequestModelCopyWith<$Res> {
  factory _$CommunityLocationRequestModelCopyWith(_CommunityLocationRequestModel value, $Res Function(_CommunityLocationRequestModel) _then) = __$CommunityLocationRequestModelCopyWithImpl;
@override @useResult
$Res call({
 double latitude, double longitude, String placeName
});




}
/// @nodoc
class __$CommunityLocationRequestModelCopyWithImpl<$Res>
    implements _$CommunityLocationRequestModelCopyWith<$Res> {
  __$CommunityLocationRequestModelCopyWithImpl(this._self, this._then);

  final _CommunityLocationRequestModel _self;
  final $Res Function(_CommunityLocationRequestModel) _then;

/// Create a copy of CommunityLocationRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? latitude = null,Object? longitude = null,Object? placeName = null,}) {
  return _then(_CommunityLocationRequestModel(
latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,placeName: null == placeName ? _self.placeName : placeName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$CommunityPostWriteRequestModel {

 String get title; String get content;/// 서버는 timezone suffix가 붙은 ISO 8601을 기대한다. 로컬 DateTime을 그냥
/// 직렬화하면 suffix가 빠져 서버 로컬 시각으로 읽히므로 UTC로 정규화한다
/// (`create_session_response.dart`와 같은 판단).
@JsonKey(toJson: _dateTimeToIso) DateTime get meetingAt; CommunityLocationRequestModel get location; int get maxParticipants;
/// Create a copy of CommunityPostWriteRequestModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommunityPostWriteRequestModelCopyWith<CommunityPostWriteRequestModel> get copyWith => _$CommunityPostWriteRequestModelCopyWithImpl<CommunityPostWriteRequestModel>(this as CommunityPostWriteRequestModel, _$identity);

  /// Serializes this CommunityPostWriteRequestModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CommunityPostWriteRequestModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CommunityPostWriteRequestModel&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.content, _this.content) || other.content == _this.content)&&(identical(other.meetingAt, _this.meetingAt) || other.meetingAt == _this.meetingAt)&&(identical(other.location, _this.location) || other.location == _this.location)&&(identical(other.maxParticipants, _this.maxParticipants) || other.maxParticipants == _this.maxParticipants));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CommunityPostWriteRequestModel;
  return Object.hash(runtimeType,_this.title,_this.content,_this.meetingAt,_this.location,_this.maxParticipants);
}

@override
String toString() {
  final _this = this as CommunityPostWriteRequestModel;
  return 'CommunityPostWriteRequestModel(title: ${_this.title}, content: ${_this.content}, meetingAt: ${_this.meetingAt}, location: ${_this.location}, maxParticipants: ${_this.maxParticipants})';
}


}

/// @nodoc
abstract mixin class $CommunityPostWriteRequestModelCopyWith<$Res>  {
  factory $CommunityPostWriteRequestModelCopyWith(CommunityPostWriteRequestModel value, $Res Function(CommunityPostWriteRequestModel) _then) = _$CommunityPostWriteRequestModelCopyWithImpl;
@useResult
$Res call({
 String title, String content,@JsonKey(toJson: _dateTimeToIso) DateTime meetingAt, CommunityLocationRequestModel location, int maxParticipants
});


$CommunityLocationRequestModelCopyWith<$Res> get location;

}
/// @nodoc
class _$CommunityPostWriteRequestModelCopyWithImpl<$Res>
    implements $CommunityPostWriteRequestModelCopyWith<$Res> {
  _$CommunityPostWriteRequestModelCopyWithImpl(this._self, this._then);

  final CommunityPostWriteRequestModel _self;
  final $Res Function(CommunityPostWriteRequestModel) _then;

/// Create a copy of CommunityPostWriteRequestModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = null,Object? content = null,Object? meetingAt = null,Object? location = null,Object? maxParticipants = null,}) {
  return _then(CommunityPostWriteRequestModel(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,meetingAt: null == meetingAt ? _self.meetingAt : meetingAt // ignore: cast_nullable_to_non_nullable
as DateTime,location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as CommunityLocationRequestModel,maxParticipants: null == maxParticipants ? _self.maxParticipants : maxParticipants // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of CommunityPostWriteRequestModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CommunityLocationRequestModelCopyWith<$Res> get location {
  
  return $CommunityLocationRequestModelCopyWith<$Res>(_self.location, (value) {
    return _then(_self.copyWith(location: value));
  });
}
}


/// Adds pattern-matching-related methods to [CommunityPostWriteRequestModel].
extension CommunityPostWriteRequestModelPatterns on CommunityPostWriteRequestModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CommunityPostWriteRequestModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CommunityPostWriteRequestModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CommunityPostWriteRequestModel value)  $default,){
final _that = this;
switch (_that) {
case _CommunityPostWriteRequestModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CommunityPostWriteRequestModel value)?  $default,){
final _that = this;
switch (_that) {
case _CommunityPostWriteRequestModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String title,  String content, @JsonKey(toJson: _dateTimeToIso)  DateTime meetingAt,  CommunityLocationRequestModel location,  int maxParticipants)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CommunityPostWriteRequestModel() when $default != null:
return $default(_that.title,_that.content,_that.meetingAt,_that.location,_that.maxParticipants);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String title,  String content, @JsonKey(toJson: _dateTimeToIso)  DateTime meetingAt,  CommunityLocationRequestModel location,  int maxParticipants)  $default,) {final _that = this;
switch (_that) {
case _CommunityPostWriteRequestModel():
return $default(_that.title,_that.content,_that.meetingAt,_that.location,_that.maxParticipants);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String title,  String content, @JsonKey(toJson: _dateTimeToIso)  DateTime meetingAt,  CommunityLocationRequestModel location,  int maxParticipants)?  $default,) {final _that = this;
switch (_that) {
case _CommunityPostWriteRequestModel() when $default != null:
return $default(_that.title,_that.content,_that.meetingAt,_that.location,_that.maxParticipants);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CommunityPostWriteRequestModel implements CommunityPostWriteRequestModel {
  const _CommunityPostWriteRequestModel({required this.title, required this.content, @JsonKey(toJson: _dateTimeToIso) required this.meetingAt, required this.location, required this.maxParticipants});
  factory _CommunityPostWriteRequestModel.fromJson(Map<String, dynamic> json) => _$CommunityPostWriteRequestModelFromJson(json);

@override final  String title;
@override final  String content;
/// 서버는 timezone suffix가 붙은 ISO 8601을 기대한다. 로컬 DateTime을 그냥
/// 직렬화하면 suffix가 빠져 서버 로컬 시각으로 읽히므로 UTC로 정규화한다
/// (`create_session_response.dart`와 같은 판단).
@override@JsonKey(toJson: _dateTimeToIso) final  DateTime meetingAt;
@override final  CommunityLocationRequestModel location;
@override final  int maxParticipants;

/// Create a copy of CommunityPostWriteRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CommunityPostWriteRequestModelCopyWith<_CommunityPostWriteRequestModel> get copyWith => __$CommunityPostWriteRequestModelCopyWithImpl<_CommunityPostWriteRequestModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CommunityPostWriteRequestModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CommunityPostWriteRequestModel&&(identical(other.title, title) || other.title == title)&&(identical(other.content, content) || other.content == content)&&(identical(other.meetingAt, meetingAt) || other.meetingAt == meetingAt)&&(identical(other.location, location) || other.location == location)&&(identical(other.maxParticipants, maxParticipants) || other.maxParticipants == maxParticipants));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,title,content,meetingAt,location,maxParticipants);
}

@override
String toString() {
    return 'CommunityPostWriteRequestModel(title: $title, content: $content, meetingAt: $meetingAt, location: $location, maxParticipants: $maxParticipants)';
}


}

/// @nodoc
abstract mixin class _$CommunityPostWriteRequestModelCopyWith<$Res> implements $CommunityPostWriteRequestModelCopyWith<$Res> {
  factory _$CommunityPostWriteRequestModelCopyWith(_CommunityPostWriteRequestModel value, $Res Function(_CommunityPostWriteRequestModel) _then) = __$CommunityPostWriteRequestModelCopyWithImpl;
@override @useResult
$Res call({
 String title, String content,@JsonKey(toJson: _dateTimeToIso) DateTime meetingAt, CommunityLocationRequestModel location, int maxParticipants
});


@override $CommunityLocationRequestModelCopyWith<$Res> get location;

}
/// @nodoc
class __$CommunityPostWriteRequestModelCopyWithImpl<$Res>
    implements _$CommunityPostWriteRequestModelCopyWith<$Res> {
  __$CommunityPostWriteRequestModelCopyWithImpl(this._self, this._then);

  final _CommunityPostWriteRequestModel _self;
  final $Res Function(_CommunityPostWriteRequestModel) _then;

/// Create a copy of CommunityPostWriteRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = null,Object? content = null,Object? meetingAt = null,Object? location = null,Object? maxParticipants = null,}) {
  return _then(_CommunityPostWriteRequestModel(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,meetingAt: null == meetingAt ? _self.meetingAt : meetingAt // ignore: cast_nullable_to_non_nullable
as DateTime,location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as CommunityLocationRequestModel,maxParticipants: null == maxParticipants ? _self.maxParticipants : maxParticipants // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of CommunityPostWriteRequestModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CommunityLocationRequestModelCopyWith<$Res> get location {
  
  return $CommunityLocationRequestModelCopyWith<$Res>(_self.location, (value) {
    return _then(_self.copyWith(location: value));
  });
}
}


/// @nodoc
mixin _$CommunityPostStatusRequestModel {

 String get status;
/// Create a copy of CommunityPostStatusRequestModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommunityPostStatusRequestModelCopyWith<CommunityPostStatusRequestModel> get copyWith => _$CommunityPostStatusRequestModelCopyWithImpl<CommunityPostStatusRequestModel>(this as CommunityPostStatusRequestModel, _$identity);

  /// Serializes this CommunityPostStatusRequestModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CommunityPostStatusRequestModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CommunityPostStatusRequestModel&&(identical(other.status, _this.status) || other.status == _this.status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CommunityPostStatusRequestModel;
  return Object.hash(runtimeType,_this.status);
}

@override
String toString() {
  final _this = this as CommunityPostStatusRequestModel;
  return 'CommunityPostStatusRequestModel(status: ${_this.status})';
}


}

/// @nodoc
abstract mixin class $CommunityPostStatusRequestModelCopyWith<$Res>  {
  factory $CommunityPostStatusRequestModelCopyWith(CommunityPostStatusRequestModel value, $Res Function(CommunityPostStatusRequestModel) _then) = _$CommunityPostStatusRequestModelCopyWithImpl;
@useResult
$Res call({
 String status
});




}
/// @nodoc
class _$CommunityPostStatusRequestModelCopyWithImpl<$Res>
    implements $CommunityPostStatusRequestModelCopyWith<$Res> {
  _$CommunityPostStatusRequestModelCopyWithImpl(this._self, this._then);

  final CommunityPostStatusRequestModel _self;
  final $Res Function(CommunityPostStatusRequestModel) _then;

/// Create a copy of CommunityPostStatusRequestModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,}) {
  return _then(CommunityPostStatusRequestModel(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [CommunityPostStatusRequestModel].
extension CommunityPostStatusRequestModelPatterns on CommunityPostStatusRequestModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CommunityPostStatusRequestModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CommunityPostStatusRequestModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CommunityPostStatusRequestModel value)  $default,){
final _that = this;
switch (_that) {
case _CommunityPostStatusRequestModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CommunityPostStatusRequestModel value)?  $default,){
final _that = this;
switch (_that) {
case _CommunityPostStatusRequestModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CommunityPostStatusRequestModel() when $default != null:
return $default(_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String status)  $default,) {final _that = this;
switch (_that) {
case _CommunityPostStatusRequestModel():
return $default(_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String status)?  $default,) {final _that = this;
switch (_that) {
case _CommunityPostStatusRequestModel() when $default != null:
return $default(_that.status);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CommunityPostStatusRequestModel implements CommunityPostStatusRequestModel {
  const _CommunityPostStatusRequestModel({required this.status});
  factory _CommunityPostStatusRequestModel.fromJson(Map<String, dynamic> json) => _$CommunityPostStatusRequestModelFromJson(json);

@override final  String status;

/// Create a copy of CommunityPostStatusRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CommunityPostStatusRequestModelCopyWith<_CommunityPostStatusRequestModel> get copyWith => __$CommunityPostStatusRequestModelCopyWithImpl<_CommunityPostStatusRequestModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CommunityPostStatusRequestModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CommunityPostStatusRequestModel&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,status);
}

@override
String toString() {
    return 'CommunityPostStatusRequestModel(status: $status)';
}


}

/// @nodoc
abstract mixin class _$CommunityPostStatusRequestModelCopyWith<$Res> implements $CommunityPostStatusRequestModelCopyWith<$Res> {
  factory _$CommunityPostStatusRequestModelCopyWith(_CommunityPostStatusRequestModel value, $Res Function(_CommunityPostStatusRequestModel) _then) = __$CommunityPostStatusRequestModelCopyWithImpl;
@override @useResult
$Res call({
 String status
});




}
/// @nodoc
class __$CommunityPostStatusRequestModelCopyWithImpl<$Res>
    implements _$CommunityPostStatusRequestModelCopyWith<$Res> {
  __$CommunityPostStatusRequestModelCopyWithImpl(this._self, this._then);

  final _CommunityPostStatusRequestModel _self;
  final $Res Function(_CommunityPostStatusRequestModel) _then;

/// Create a copy of CommunityPostStatusRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,}) {
  return _then(_CommunityPostStatusRequestModel(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
