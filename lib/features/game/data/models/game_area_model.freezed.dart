// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'game_area_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LatLngModel {

 double get latitude; double get longitude;
/// Create a copy of LatLngModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LatLngModelCopyWith<LatLngModel> get copyWith => _$LatLngModelCopyWithImpl<LatLngModel>(this as LatLngModel, _$identity);

  /// Serializes this LatLngModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LatLngModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LatLngModel&&(identical(other.latitude, _this.latitude) || other.latitude == _this.latitude)&&(identical(other.longitude, _this.longitude) || other.longitude == _this.longitude));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LatLngModel;
  return Object.hash(runtimeType,_this.latitude,_this.longitude);
}

@override
String toString() {
  final _this = this as LatLngModel;
  return 'LatLngModel(latitude: ${_this.latitude}, longitude: ${_this.longitude})';
}


}

/// @nodoc
abstract mixin class $LatLngModelCopyWith<$Res>  {
  factory $LatLngModelCopyWith(LatLngModel value, $Res Function(LatLngModel) _then) = _$LatLngModelCopyWithImpl;
@useResult
$Res call({
 double latitude, double longitude
});




}
/// @nodoc
class _$LatLngModelCopyWithImpl<$Res>
    implements $LatLngModelCopyWith<$Res> {
  _$LatLngModelCopyWithImpl(this._self, this._then);

  final LatLngModel _self;
  final $Res Function(LatLngModel) _then;

/// Create a copy of LatLngModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? latitude = null,Object? longitude = null,}) {
  return _then(LatLngModel(
latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [LatLngModel].
extension LatLngModelPatterns on LatLngModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LatLngModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LatLngModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LatLngModel value)  $default,){
final _that = this;
switch (_that) {
case _LatLngModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LatLngModel value)?  $default,){
final _that = this;
switch (_that) {
case _LatLngModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double latitude,  double longitude)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LatLngModel() when $default != null:
return $default(_that.latitude,_that.longitude);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double latitude,  double longitude)  $default,) {final _that = this;
switch (_that) {
case _LatLngModel():
return $default(_that.latitude,_that.longitude);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double latitude,  double longitude)?  $default,) {final _that = this;
switch (_that) {
case _LatLngModel() when $default != null:
return $default(_that.latitude,_that.longitude);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LatLngModel implements LatLngModel {
  const _LatLngModel({required this.latitude, required this.longitude});
  factory _LatLngModel.fromJson(Map<String, dynamic> json) => _$LatLngModelFromJson(json);

@override final  double latitude;
@override final  double longitude;

/// Create a copy of LatLngModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LatLngModelCopyWith<_LatLngModel> get copyWith => __$LatLngModelCopyWithImpl<_LatLngModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LatLngModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LatLngModel&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,latitude,longitude);
}

@override
String toString() {
    return 'LatLngModel(latitude: $latitude, longitude: $longitude)';
}


}

/// @nodoc
abstract mixin class _$LatLngModelCopyWith<$Res> implements $LatLngModelCopyWith<$Res> {
  factory _$LatLngModelCopyWith(_LatLngModel value, $Res Function(_LatLngModel) _then) = __$LatLngModelCopyWithImpl;
@override @useResult
$Res call({
 double latitude, double longitude
});




}
/// @nodoc
class __$LatLngModelCopyWithImpl<$Res>
    implements _$LatLngModelCopyWith<$Res> {
  __$LatLngModelCopyWithImpl(this._self, this._then);

  final _LatLngModel _self;
  final $Res Function(_LatLngModel) _then;

/// Create a copy of LatLngModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? latitude = null,Object? longitude = null,}) {
  return _then(_LatLngModel(
latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$CircleAreaModel {

 LatLngModel get playgroundCenter; double get playgroundRadiusInMeters; LatLngModel? get jailCenter; double? get jailRadiusInMeters;
/// Create a copy of CircleAreaModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CircleAreaModelCopyWith<CircleAreaModel> get copyWith => _$CircleAreaModelCopyWithImpl<CircleAreaModel>(this as CircleAreaModel, _$identity);

  /// Serializes this CircleAreaModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CircleAreaModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CircleAreaModel&&(identical(other.playgroundCenter, _this.playgroundCenter) || other.playgroundCenter == _this.playgroundCenter)&&(identical(other.playgroundRadiusInMeters, _this.playgroundRadiusInMeters) || other.playgroundRadiusInMeters == _this.playgroundRadiusInMeters)&&(identical(other.jailCenter, _this.jailCenter) || other.jailCenter == _this.jailCenter)&&(identical(other.jailRadiusInMeters, _this.jailRadiusInMeters) || other.jailRadiusInMeters == _this.jailRadiusInMeters));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CircleAreaModel;
  return Object.hash(runtimeType,_this.playgroundCenter,_this.playgroundRadiusInMeters,_this.jailCenter,_this.jailRadiusInMeters);
}

@override
String toString() {
  final _this = this as CircleAreaModel;
  return 'CircleAreaModel(playgroundCenter: ${_this.playgroundCenter}, playgroundRadiusInMeters: ${_this.playgroundRadiusInMeters}, jailCenter: ${_this.jailCenter}, jailRadiusInMeters: ${_this.jailRadiusInMeters})';
}


}

/// @nodoc
abstract mixin class $CircleAreaModelCopyWith<$Res>  {
  factory $CircleAreaModelCopyWith(CircleAreaModel value, $Res Function(CircleAreaModel) _then) = _$CircleAreaModelCopyWithImpl;
@useResult
$Res call({
 LatLngModel playgroundCenter, double playgroundRadiusInMeters, LatLngModel? jailCenter, double? jailRadiusInMeters
});


$LatLngModelCopyWith<$Res> get playgroundCenter;$LatLngModelCopyWith<$Res>? get jailCenter;

}
/// @nodoc
class _$CircleAreaModelCopyWithImpl<$Res>
    implements $CircleAreaModelCopyWith<$Res> {
  _$CircleAreaModelCopyWithImpl(this._self, this._then);

  final CircleAreaModel _self;
  final $Res Function(CircleAreaModel) _then;

/// Create a copy of CircleAreaModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? playgroundCenter = null,Object? playgroundRadiusInMeters = null,Object? jailCenter = freezed,Object? jailRadiusInMeters = freezed,}) {
  return _then(CircleAreaModel(
playgroundCenter: null == playgroundCenter ? _self.playgroundCenter : playgroundCenter // ignore: cast_nullable_to_non_nullable
as LatLngModel,playgroundRadiusInMeters: null == playgroundRadiusInMeters ? _self.playgroundRadiusInMeters : playgroundRadiusInMeters // ignore: cast_nullable_to_non_nullable
as double,jailCenter: freezed == jailCenter ? _self.jailCenter : jailCenter // ignore: cast_nullable_to_non_nullable
as LatLngModel?,jailRadiusInMeters: freezed == jailRadiusInMeters ? _self.jailRadiusInMeters : jailRadiusInMeters // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}
/// Create a copy of CircleAreaModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LatLngModelCopyWith<$Res> get playgroundCenter {
  
  return $LatLngModelCopyWith<$Res>(_self.playgroundCenter, (value) {
    return _then(_self.copyWith(playgroundCenter: value));
  });
}/// Create a copy of CircleAreaModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LatLngModelCopyWith<$Res>? get jailCenter {
    if (_self.jailCenter == null) {
    return null;
  }

  return $LatLngModelCopyWith<$Res>(_self.jailCenter!, (value) {
    return _then(_self.copyWith(jailCenter: value));
  });
}
}


/// Adds pattern-matching-related methods to [CircleAreaModel].
extension CircleAreaModelPatterns on CircleAreaModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CircleAreaModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CircleAreaModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CircleAreaModel value)  $default,){
final _that = this;
switch (_that) {
case _CircleAreaModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CircleAreaModel value)?  $default,){
final _that = this;
switch (_that) {
case _CircleAreaModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( LatLngModel playgroundCenter,  double playgroundRadiusInMeters,  LatLngModel? jailCenter,  double? jailRadiusInMeters)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CircleAreaModel() when $default != null:
return $default(_that.playgroundCenter,_that.playgroundRadiusInMeters,_that.jailCenter,_that.jailRadiusInMeters);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( LatLngModel playgroundCenter,  double playgroundRadiusInMeters,  LatLngModel? jailCenter,  double? jailRadiusInMeters)  $default,) {final _that = this;
switch (_that) {
case _CircleAreaModel():
return $default(_that.playgroundCenter,_that.playgroundRadiusInMeters,_that.jailCenter,_that.jailRadiusInMeters);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( LatLngModel playgroundCenter,  double playgroundRadiusInMeters,  LatLngModel? jailCenter,  double? jailRadiusInMeters)?  $default,) {final _that = this;
switch (_that) {
case _CircleAreaModel() when $default != null:
return $default(_that.playgroundCenter,_that.playgroundRadiusInMeters,_that.jailCenter,_that.jailRadiusInMeters);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CircleAreaModel implements CircleAreaModel {
  const _CircleAreaModel({required this.playgroundCenter, required this.playgroundRadiusInMeters, this.jailCenter, this.jailRadiusInMeters});
  factory _CircleAreaModel.fromJson(Map<String, dynamic> json) => _$CircleAreaModelFromJson(json);

@override final  LatLngModel playgroundCenter;
@override final  double playgroundRadiusInMeters;
@override final  LatLngModel? jailCenter;
@override final  double? jailRadiusInMeters;

/// Create a copy of CircleAreaModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CircleAreaModelCopyWith<_CircleAreaModel> get copyWith => __$CircleAreaModelCopyWithImpl<_CircleAreaModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CircleAreaModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CircleAreaModel&&(identical(other.playgroundCenter, playgroundCenter) || other.playgroundCenter == playgroundCenter)&&(identical(other.playgroundRadiusInMeters, playgroundRadiusInMeters) || other.playgroundRadiusInMeters == playgroundRadiusInMeters)&&(identical(other.jailCenter, jailCenter) || other.jailCenter == jailCenter)&&(identical(other.jailRadiusInMeters, jailRadiusInMeters) || other.jailRadiusInMeters == jailRadiusInMeters));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,playgroundCenter,playgroundRadiusInMeters,jailCenter,jailRadiusInMeters);
}

@override
String toString() {
    return 'CircleAreaModel(playgroundCenter: $playgroundCenter, playgroundRadiusInMeters: $playgroundRadiusInMeters, jailCenter: $jailCenter, jailRadiusInMeters: $jailRadiusInMeters)';
}


}

/// @nodoc
abstract mixin class _$CircleAreaModelCopyWith<$Res> implements $CircleAreaModelCopyWith<$Res> {
  factory _$CircleAreaModelCopyWith(_CircleAreaModel value, $Res Function(_CircleAreaModel) _then) = __$CircleAreaModelCopyWithImpl;
@override @useResult
$Res call({
 LatLngModel playgroundCenter, double playgroundRadiusInMeters, LatLngModel? jailCenter, double? jailRadiusInMeters
});


@override $LatLngModelCopyWith<$Res> get playgroundCenter;@override $LatLngModelCopyWith<$Res>? get jailCenter;

}
/// @nodoc
class __$CircleAreaModelCopyWithImpl<$Res>
    implements _$CircleAreaModelCopyWith<$Res> {
  __$CircleAreaModelCopyWithImpl(this._self, this._then);

  final _CircleAreaModel _self;
  final $Res Function(_CircleAreaModel) _then;

/// Create a copy of CircleAreaModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? playgroundCenter = null,Object? playgroundRadiusInMeters = null,Object? jailCenter = freezed,Object? jailRadiusInMeters = freezed,}) {
  return _then(_CircleAreaModel(
playgroundCenter: null == playgroundCenter ? _self.playgroundCenter : playgroundCenter // ignore: cast_nullable_to_non_nullable
as LatLngModel,playgroundRadiusInMeters: null == playgroundRadiusInMeters ? _self.playgroundRadiusInMeters : playgroundRadiusInMeters // ignore: cast_nullable_to_non_nullable
as double,jailCenter: freezed == jailCenter ? _self.jailCenter : jailCenter // ignore: cast_nullable_to_non_nullable
as LatLngModel?,jailRadiusInMeters: freezed == jailRadiusInMeters ? _self.jailRadiusInMeters : jailRadiusInMeters // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

/// Create a copy of CircleAreaModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LatLngModelCopyWith<$Res> get playgroundCenter {
  
  return $LatLngModelCopyWith<$Res>(_self.playgroundCenter, (value) {
    return _then(_self.copyWith(playgroundCenter: value));
  });
}/// Create a copy of CircleAreaModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LatLngModelCopyWith<$Res>? get jailCenter {
    if (_self.jailCenter == null) {
    return null;
  }

  return $LatLngModelCopyWith<$Res>(_self.jailCenter!, (value) {
    return _then(_self.copyWith(jailCenter: value));
  });
}
}


/// @nodoc
mixin _$PolygonAreaModel {

 List<LatLngModel> get playgroundPolygon; List<LatLngModel>? get jailPolygon;
/// Create a copy of PolygonAreaModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PolygonAreaModelCopyWith<PolygonAreaModel> get copyWith => _$PolygonAreaModelCopyWithImpl<PolygonAreaModel>(this as PolygonAreaModel, _$identity);

  /// Serializes this PolygonAreaModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PolygonAreaModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PolygonAreaModel&&const DeepCollectionEquality().equals(other.playgroundPolygon, _this.playgroundPolygon)&&const DeepCollectionEquality().equals(other.jailPolygon, _this.jailPolygon));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PolygonAreaModel;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.playgroundPolygon),const DeepCollectionEquality().hash(_this.jailPolygon));
}

@override
String toString() {
  final _this = this as PolygonAreaModel;
  return 'PolygonAreaModel(playgroundPolygon: ${_this.playgroundPolygon}, jailPolygon: ${_this.jailPolygon})';
}


}

/// @nodoc
abstract mixin class $PolygonAreaModelCopyWith<$Res>  {
  factory $PolygonAreaModelCopyWith(PolygonAreaModel value, $Res Function(PolygonAreaModel) _then) = _$PolygonAreaModelCopyWithImpl;
@useResult
$Res call({
 List<LatLngModel> playgroundPolygon, List<LatLngModel>? jailPolygon
});




}
/// @nodoc
class _$PolygonAreaModelCopyWithImpl<$Res>
    implements $PolygonAreaModelCopyWith<$Res> {
  _$PolygonAreaModelCopyWithImpl(this._self, this._then);

  final PolygonAreaModel _self;
  final $Res Function(PolygonAreaModel) _then;

/// Create a copy of PolygonAreaModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? playgroundPolygon = null,Object? jailPolygon = freezed,}) {
  return _then(PolygonAreaModel(
playgroundPolygon: null == playgroundPolygon ? _self.playgroundPolygon : playgroundPolygon // ignore: cast_nullable_to_non_nullable
as List<LatLngModel>,jailPolygon: freezed == jailPolygon ? _self.jailPolygon : jailPolygon // ignore: cast_nullable_to_non_nullable
as List<LatLngModel>?,
  ));
}

}


/// Adds pattern-matching-related methods to [PolygonAreaModel].
extension PolygonAreaModelPatterns on PolygonAreaModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PolygonAreaModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PolygonAreaModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PolygonAreaModel value)  $default,){
final _that = this;
switch (_that) {
case _PolygonAreaModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PolygonAreaModel value)?  $default,){
final _that = this;
switch (_that) {
case _PolygonAreaModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<LatLngModel> playgroundPolygon,  List<LatLngModel>? jailPolygon)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PolygonAreaModel() when $default != null:
return $default(_that.playgroundPolygon,_that.jailPolygon);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<LatLngModel> playgroundPolygon,  List<LatLngModel>? jailPolygon)  $default,) {final _that = this;
switch (_that) {
case _PolygonAreaModel():
return $default(_that.playgroundPolygon,_that.jailPolygon);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<LatLngModel> playgroundPolygon,  List<LatLngModel>? jailPolygon)?  $default,) {final _that = this;
switch (_that) {
case _PolygonAreaModel() when $default != null:
return $default(_that.playgroundPolygon,_that.jailPolygon);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PolygonAreaModel implements PolygonAreaModel {
  const _PolygonAreaModel({required  List<LatLngModel> playgroundPolygon,  List<LatLngModel>? jailPolygon}): _playgroundPolygon = playgroundPolygon,_jailPolygon = jailPolygon;
  factory _PolygonAreaModel.fromJson(Map<String, dynamic> json) => _$PolygonAreaModelFromJson(json);

 final  List<LatLngModel> _playgroundPolygon;
@override List<LatLngModel> get playgroundPolygon {
  if (_playgroundPolygon is EqualUnmodifiableListView) return _playgroundPolygon;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_playgroundPolygon);
}

 final  List<LatLngModel>? _jailPolygon;
@override List<LatLngModel>? get jailPolygon {
  final value = _jailPolygon;
  if (value == null) return null;
  if (_jailPolygon is EqualUnmodifiableListView) return _jailPolygon;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of PolygonAreaModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PolygonAreaModelCopyWith<_PolygonAreaModel> get copyWith => __$PolygonAreaModelCopyWithImpl<_PolygonAreaModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PolygonAreaModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PolygonAreaModel&&const DeepCollectionEquality().equals(other.playgroundPolygon, _playgroundPolygon)&&const DeepCollectionEquality().equals(other.jailPolygon, _jailPolygon));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_playgroundPolygon),const DeepCollectionEquality().hash(_jailPolygon));
}

@override
String toString() {
    return 'PolygonAreaModel(playgroundPolygon: $playgroundPolygon, jailPolygon: $jailPolygon)';
}


}

/// @nodoc
abstract mixin class _$PolygonAreaModelCopyWith<$Res> implements $PolygonAreaModelCopyWith<$Res> {
  factory _$PolygonAreaModelCopyWith(_PolygonAreaModel value, $Res Function(_PolygonAreaModel) _then) = __$PolygonAreaModelCopyWithImpl;
@override @useResult
$Res call({
 List<LatLngModel> playgroundPolygon, List<LatLngModel>? jailPolygon
});




}
/// @nodoc
class __$PolygonAreaModelCopyWithImpl<$Res>
    implements _$PolygonAreaModelCopyWith<$Res> {
  __$PolygonAreaModelCopyWithImpl(this._self, this._then);

  final _PolygonAreaModel _self;
  final $Res Function(_PolygonAreaModel) _then;

/// Create a copy of PolygonAreaModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? playgroundPolygon = null,Object? jailPolygon = freezed,}) {
  return _then(_PolygonAreaModel(
playgroundPolygon: null == playgroundPolygon ? _self._playgroundPolygon : playgroundPolygon // ignore: cast_nullable_to_non_nullable
as List<LatLngModel>,jailPolygon: freezed == jailPolygon ? _self._jailPolygon : jailPolygon // ignore: cast_nullable_to_non_nullable
as List<LatLngModel>?,
  ));
}


}


/// @nodoc
mixin _$GameAreaModel {

 GameAreaType get areaType; CircleAreaModel? get circle; PolygonAreaModel? get polygon;
/// Create a copy of GameAreaModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GameAreaModelCopyWith<GameAreaModel> get copyWith => _$GameAreaModelCopyWithImpl<GameAreaModel>(this as GameAreaModel, _$identity);

  /// Serializes this GameAreaModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as GameAreaModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GameAreaModel&&(identical(other.areaType, _this.areaType) || other.areaType == _this.areaType)&&(identical(other.circle, _this.circle) || other.circle == _this.circle)&&(identical(other.polygon, _this.polygon) || other.polygon == _this.polygon));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as GameAreaModel;
  return Object.hash(runtimeType,_this.areaType,_this.circle,_this.polygon);
}

@override
String toString() {
  final _this = this as GameAreaModel;
  return 'GameAreaModel(areaType: ${_this.areaType}, circle: ${_this.circle}, polygon: ${_this.polygon})';
}


}

/// @nodoc
abstract mixin class $GameAreaModelCopyWith<$Res>  {
  factory $GameAreaModelCopyWith(GameAreaModel value, $Res Function(GameAreaModel) _then) = _$GameAreaModelCopyWithImpl;
@useResult
$Res call({
 GameAreaType areaType, CircleAreaModel? circle, PolygonAreaModel? polygon
});


$CircleAreaModelCopyWith<$Res>? get circle;$PolygonAreaModelCopyWith<$Res>? get polygon;

}
/// @nodoc
class _$GameAreaModelCopyWithImpl<$Res>
    implements $GameAreaModelCopyWith<$Res> {
  _$GameAreaModelCopyWithImpl(this._self, this._then);

  final GameAreaModel _self;
  final $Res Function(GameAreaModel) _then;

/// Create a copy of GameAreaModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? areaType = null,Object? circle = freezed,Object? polygon = freezed,}) {
  return _then(GameAreaModel(
areaType: null == areaType ? _self.areaType : areaType // ignore: cast_nullable_to_non_nullable
as GameAreaType,circle: freezed == circle ? _self.circle : circle // ignore: cast_nullable_to_non_nullable
as CircleAreaModel?,polygon: freezed == polygon ? _self.polygon : polygon // ignore: cast_nullable_to_non_nullable
as PolygonAreaModel?,
  ));
}
/// Create a copy of GameAreaModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CircleAreaModelCopyWith<$Res>? get circle {
    if (_self.circle == null) {
    return null;
  }

  return $CircleAreaModelCopyWith<$Res>(_self.circle!, (value) {
    return _then(_self.copyWith(circle: value));
  });
}/// Create a copy of GameAreaModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PolygonAreaModelCopyWith<$Res>? get polygon {
    if (_self.polygon == null) {
    return null;
  }

  return $PolygonAreaModelCopyWith<$Res>(_self.polygon!, (value) {
    return _then(_self.copyWith(polygon: value));
  });
}
}


/// Adds pattern-matching-related methods to [GameAreaModel].
extension GameAreaModelPatterns on GameAreaModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GameAreaModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GameAreaModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GameAreaModel value)  $default,){
final _that = this;
switch (_that) {
case _GameAreaModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GameAreaModel value)?  $default,){
final _that = this;
switch (_that) {
case _GameAreaModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( GameAreaType areaType,  CircleAreaModel? circle,  PolygonAreaModel? polygon)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GameAreaModel() when $default != null:
return $default(_that.areaType,_that.circle,_that.polygon);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( GameAreaType areaType,  CircleAreaModel? circle,  PolygonAreaModel? polygon)  $default,) {final _that = this;
switch (_that) {
case _GameAreaModel():
return $default(_that.areaType,_that.circle,_that.polygon);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( GameAreaType areaType,  CircleAreaModel? circle,  PolygonAreaModel? polygon)?  $default,) {final _that = this;
switch (_that) {
case _GameAreaModel() when $default != null:
return $default(_that.areaType,_that.circle,_that.polygon);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GameAreaModel implements GameAreaModel {
  const _GameAreaModel({required this.areaType, this.circle, this.polygon});
  factory _GameAreaModel.fromJson(Map<String, dynamic> json) => _$GameAreaModelFromJson(json);

@override final  GameAreaType areaType;
@override final  CircleAreaModel? circle;
@override final  PolygonAreaModel? polygon;

/// Create a copy of GameAreaModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GameAreaModelCopyWith<_GameAreaModel> get copyWith => __$GameAreaModelCopyWithImpl<_GameAreaModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GameAreaModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GameAreaModel&&(identical(other.areaType, areaType) || other.areaType == areaType)&&(identical(other.circle, circle) || other.circle == circle)&&(identical(other.polygon, polygon) || other.polygon == polygon));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,areaType,circle,polygon);
}

@override
String toString() {
    return 'GameAreaModel(areaType: $areaType, circle: $circle, polygon: $polygon)';
}


}

/// @nodoc
abstract mixin class _$GameAreaModelCopyWith<$Res> implements $GameAreaModelCopyWith<$Res> {
  factory _$GameAreaModelCopyWith(_GameAreaModel value, $Res Function(_GameAreaModel) _then) = __$GameAreaModelCopyWithImpl;
@override @useResult
$Res call({
 GameAreaType areaType, CircleAreaModel? circle, PolygonAreaModel? polygon
});


@override $CircleAreaModelCopyWith<$Res>? get circle;@override $PolygonAreaModelCopyWith<$Res>? get polygon;

}
/// @nodoc
class __$GameAreaModelCopyWithImpl<$Res>
    implements _$GameAreaModelCopyWith<$Res> {
  __$GameAreaModelCopyWithImpl(this._self, this._then);

  final _GameAreaModel _self;
  final $Res Function(_GameAreaModel) _then;

/// Create a copy of GameAreaModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? areaType = null,Object? circle = freezed,Object? polygon = freezed,}) {
  return _then(_GameAreaModel(
areaType: null == areaType ? _self.areaType : areaType // ignore: cast_nullable_to_non_nullable
as GameAreaType,circle: freezed == circle ? _self.circle : circle // ignore: cast_nullable_to_non_nullable
as CircleAreaModel?,polygon: freezed == polygon ? _self.polygon : polygon // ignore: cast_nullable_to_non_nullable
as PolygonAreaModel?,
  ));
}

/// Create a copy of GameAreaModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CircleAreaModelCopyWith<$Res>? get circle {
    if (_self.circle == null) {
    return null;
  }

  return $CircleAreaModelCopyWith<$Res>(_self.circle!, (value) {
    return _then(_self.copyWith(circle: value));
  });
}/// Create a copy of GameAreaModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PolygonAreaModelCopyWith<$Res>? get polygon {
    if (_self.polygon == null) {
    return null;
  }

  return $PolygonAreaModelCopyWith<$Res>(_self.polygon!, (value) {
    return _then(_self.copyWith(polygon: value));
  });
}
}

// dart format on
