// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'area_shape.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$GeoPoint {

 double get latitude; double get longitude;
/// Create a copy of GeoPoint
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GeoPointCopyWith<GeoPoint> get copyWith => _$GeoPointCopyWithImpl<GeoPoint>(this as GeoPoint, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as GeoPoint;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GeoPoint&&(identical(other.latitude, _this.latitude) || other.latitude == _this.latitude)&&(identical(other.longitude, _this.longitude) || other.longitude == _this.longitude));
}


@override
int get hashCode {
  final _this = this as GeoPoint;
  return Object.hash(runtimeType,_this.latitude,_this.longitude);
}

@override
String toString() {
  final _this = this as GeoPoint;
  return 'GeoPoint(latitude: ${_this.latitude}, longitude: ${_this.longitude})';
}


}

/// @nodoc
abstract mixin class $GeoPointCopyWith<$Res>  {
  factory $GeoPointCopyWith(GeoPoint value, $Res Function(GeoPoint) _then) = _$GeoPointCopyWithImpl;
@useResult
$Res call({
 double latitude, double longitude
});




}
/// @nodoc
class _$GeoPointCopyWithImpl<$Res>
    implements $GeoPointCopyWith<$Res> {
  _$GeoPointCopyWithImpl(this._self, this._then);

  final GeoPoint _self;
  final $Res Function(GeoPoint) _then;

/// Create a copy of GeoPoint
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? latitude = null,Object? longitude = null,}) {
  return _then(GeoPoint(
latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [GeoPoint].
extension GeoPointPatterns on GeoPoint {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GeoPoint value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GeoPoint() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GeoPoint value)  $default,){
final _that = this;
switch (_that) {
case _GeoPoint():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GeoPoint value)?  $default,){
final _that = this;
switch (_that) {
case _GeoPoint() when $default != null:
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
case _GeoPoint() when $default != null:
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
case _GeoPoint():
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
case _GeoPoint() when $default != null:
return $default(_that.latitude,_that.longitude);case _:
  return null;

}
}

}

/// @nodoc


class _GeoPoint implements GeoPoint {
  const _GeoPoint({required this.latitude, required this.longitude});
  

@override final  double latitude;
@override final  double longitude;

/// Create a copy of GeoPoint
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GeoPointCopyWith<_GeoPoint> get copyWith => __$GeoPointCopyWithImpl<_GeoPoint>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GeoPoint&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude));
}


@override
int get hashCode {
    return Object.hash(runtimeType,latitude,longitude);
}

@override
String toString() {
    return 'GeoPoint(latitude: $latitude, longitude: $longitude)';
}


}

/// @nodoc
abstract mixin class _$GeoPointCopyWith<$Res> implements $GeoPointCopyWith<$Res> {
  factory _$GeoPointCopyWith(_GeoPoint value, $Res Function(_GeoPoint) _then) = __$GeoPointCopyWithImpl;
@override @useResult
$Res call({
 double latitude, double longitude
});




}
/// @nodoc
class __$GeoPointCopyWithImpl<$Res>
    implements _$GeoPointCopyWith<$Res> {
  __$GeoPointCopyWithImpl(this._self, this._then);

  final _GeoPoint _self;
  final $Res Function(_GeoPoint) _then;

/// Create a copy of GeoPoint
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? latitude = null,Object? longitude = null,}) {
  return _then(_GeoPoint(
latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

/// @nodoc
mixin _$AreaShape {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AreaShape);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AreaShape()';
}


}

/// @nodoc
class $AreaShapeCopyWith<$Res>  {
$AreaShapeCopyWith(AreaShape _, $Res Function(AreaShape) __);
}


/// Adds pattern-matching-related methods to [AreaShape].
extension AreaShapePatterns on AreaShape {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( CircleShape value)?  circle,TResult Function( PolygonShape value)?  polygon,required TResult orElse(),}){
final _that = this;
switch (_that) {
case CircleShape() when circle != null:
return circle(_that);case PolygonShape() when polygon != null:
return polygon(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( CircleShape value)  circle,required TResult Function( PolygonShape value)  polygon,}){
final _that = this;
switch (_that) {
case CircleShape():
return circle(_that);case PolygonShape():
return polygon(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( CircleShape value)?  circle,TResult? Function( PolygonShape value)?  polygon,}){
final _that = this;
switch (_that) {
case CircleShape() when circle != null:
return circle(_that);case PolygonShape() when polygon != null:
return polygon(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( GeoPoint center,  double radiusInMeters)?  circle,TResult Function( List<GeoPoint> points)?  polygon,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CircleShape() when circle != null:
return circle(_that.center,_that.radiusInMeters);case PolygonShape() when polygon != null:
return polygon(_that.points);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( GeoPoint center,  double radiusInMeters)  circle,required TResult Function( List<GeoPoint> points)  polygon,}) {final _that = this;
switch (_that) {
case CircleShape():
return circle(_that.center,_that.radiusInMeters);case PolygonShape():
return polygon(_that.points);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( GeoPoint center,  double radiusInMeters)?  circle,TResult? Function( List<GeoPoint> points)?  polygon,}) {final _that = this;
switch (_that) {
case CircleShape() when circle != null:
return circle(_that.center,_that.radiusInMeters);case PolygonShape() when polygon != null:
return polygon(_that.points);case _:
  return null;

}
}

}

/// @nodoc


class CircleShape extends AreaShape {
  const CircleShape({required this.center, required this.radiusInMeters}): super._();
  

 final  GeoPoint center;
 final  double radiusInMeters;

/// Create a copy of AreaShape
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CircleShapeCopyWith<CircleShape> get copyWith => _$CircleShapeCopyWithImpl<CircleShape>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CircleShape&&(identical(other.center, center) || other.center == center)&&(identical(other.radiusInMeters, radiusInMeters) || other.radiusInMeters == radiusInMeters));
}


@override
int get hashCode {
    return Object.hash(runtimeType,center,radiusInMeters);
}

@override
String toString() {
    return 'AreaShape.circle(center: $center, radiusInMeters: $radiusInMeters)';
}


}

/// @nodoc
abstract mixin class $CircleShapeCopyWith<$Res> implements $AreaShapeCopyWith<$Res> {
  factory $CircleShapeCopyWith(CircleShape value, $Res Function(CircleShape) _then) = _$CircleShapeCopyWithImpl;
@useResult
$Res call({
 GeoPoint center, double radiusInMeters
});


$GeoPointCopyWith<$Res> get center;

}
/// @nodoc
class _$CircleShapeCopyWithImpl<$Res>
    implements $CircleShapeCopyWith<$Res> {
  _$CircleShapeCopyWithImpl(this._self, this._then);

  final CircleShape _self;
  final $Res Function(CircleShape) _then;

/// Create a copy of AreaShape
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? center = null,Object? radiusInMeters = null,}) {
  return _then(CircleShape(
center: null == center ? _self.center : center // ignore: cast_nullable_to_non_nullable
as GeoPoint,radiusInMeters: null == radiusInMeters ? _self.radiusInMeters : radiusInMeters // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

/// Create a copy of AreaShape
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GeoPointCopyWith<$Res> get center {
  
  return $GeoPointCopyWith<$Res>(_self.center, (value) {
    return _then(_self.copyWith(center: value));
  });
}
}

/// @nodoc


class PolygonShape extends AreaShape {
  const PolygonShape({required  List<GeoPoint> points}): _points = points,super._();
  

 final  List<GeoPoint> _points;
 List<GeoPoint> get points {
  if (_points is EqualUnmodifiableListView) return _points;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_points);
}


/// Create a copy of AreaShape
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PolygonShapeCopyWith<PolygonShape> get copyWith => _$PolygonShapeCopyWithImpl<PolygonShape>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PolygonShape&&const DeepCollectionEquality().equals(other.points, _points));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_points));
}

@override
String toString() {
    return 'AreaShape.polygon(points: $points)';
}


}

/// @nodoc
abstract mixin class $PolygonShapeCopyWith<$Res> implements $AreaShapeCopyWith<$Res> {
  factory $PolygonShapeCopyWith(PolygonShape value, $Res Function(PolygonShape) _then) = _$PolygonShapeCopyWithImpl;
@useResult
$Res call({
 List<GeoPoint> points
});




}
/// @nodoc
class _$PolygonShapeCopyWithImpl<$Res>
    implements $PolygonShapeCopyWith<$Res> {
  _$PolygonShapeCopyWithImpl(this._self, this._then);

  final PolygonShape _self;
  final $Res Function(PolygonShape) _then;

/// Create a copy of AreaShape
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? points = null,}) {
  return _then(PolygonShape(
points: null == points ? _self._points : points // ignore: cast_nullable_to_non_nullable
as List<GeoPoint>,
  ));
}


}

/// @nodoc
mixin _$GameAreaEntity {

 AreaShape get playground; AreaShape? get jail;
/// Create a copy of GameAreaEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GameAreaEntityCopyWith<GameAreaEntity> get copyWith => _$GameAreaEntityCopyWithImpl<GameAreaEntity>(this as GameAreaEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as GameAreaEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GameAreaEntity&&(identical(other.playground, _this.playground) || other.playground == _this.playground)&&(identical(other.jail, _this.jail) || other.jail == _this.jail));
}


@override
int get hashCode {
  final _this = this as GameAreaEntity;
  return Object.hash(runtimeType,_this.playground,_this.jail);
}

@override
String toString() {
  final _this = this as GameAreaEntity;
  return 'GameAreaEntity(playground: ${_this.playground}, jail: ${_this.jail})';
}


}

/// @nodoc
abstract mixin class $GameAreaEntityCopyWith<$Res>  {
  factory $GameAreaEntityCopyWith(GameAreaEntity value, $Res Function(GameAreaEntity) _then) = _$GameAreaEntityCopyWithImpl;
@useResult
$Res call({
 AreaShape playground, AreaShape? jail
});


$AreaShapeCopyWith<$Res> get playground;$AreaShapeCopyWith<$Res>? get jail;

}
/// @nodoc
class _$GameAreaEntityCopyWithImpl<$Res>
    implements $GameAreaEntityCopyWith<$Res> {
  _$GameAreaEntityCopyWithImpl(this._self, this._then);

  final GameAreaEntity _self;
  final $Res Function(GameAreaEntity) _then;

/// Create a copy of GameAreaEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? playground = null,Object? jail = freezed,}) {
  return _then(GameAreaEntity(
playground: null == playground ? _self.playground : playground // ignore: cast_nullable_to_non_nullable
as AreaShape,jail: freezed == jail ? _self.jail : jail // ignore: cast_nullable_to_non_nullable
as AreaShape?,
  ));
}
/// Create a copy of GameAreaEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AreaShapeCopyWith<$Res> get playground {
  
  return $AreaShapeCopyWith<$Res>(_self.playground, (value) {
    return _then(_self.copyWith(playground: value));
  });
}/// Create a copy of GameAreaEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AreaShapeCopyWith<$Res>? get jail {
    if (_self.jail == null) {
    return null;
  }

  return $AreaShapeCopyWith<$Res>(_self.jail!, (value) {
    return _then(_self.copyWith(jail: value));
  });
}
}


/// Adds pattern-matching-related methods to [GameAreaEntity].
extension GameAreaEntityPatterns on GameAreaEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GameAreaEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GameAreaEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GameAreaEntity value)  $default,){
final _that = this;
switch (_that) {
case _GameAreaEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GameAreaEntity value)?  $default,){
final _that = this;
switch (_that) {
case _GameAreaEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AreaShape playground,  AreaShape? jail)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GameAreaEntity() when $default != null:
return $default(_that.playground,_that.jail);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AreaShape playground,  AreaShape? jail)  $default,) {final _that = this;
switch (_that) {
case _GameAreaEntity():
return $default(_that.playground,_that.jail);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AreaShape playground,  AreaShape? jail)?  $default,) {final _that = this;
switch (_that) {
case _GameAreaEntity() when $default != null:
return $default(_that.playground,_that.jail);case _:
  return null;

}
}

}

/// @nodoc


class _GameAreaEntity implements GameAreaEntity {
  const _GameAreaEntity({required this.playground, this.jail});
  

@override final  AreaShape playground;
@override final  AreaShape? jail;

/// Create a copy of GameAreaEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GameAreaEntityCopyWith<_GameAreaEntity> get copyWith => __$GameAreaEntityCopyWithImpl<_GameAreaEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GameAreaEntity&&(identical(other.playground, playground) || other.playground == playground)&&(identical(other.jail, jail) || other.jail == jail));
}


@override
int get hashCode {
    return Object.hash(runtimeType,playground,jail);
}

@override
String toString() {
    return 'GameAreaEntity(playground: $playground, jail: $jail)';
}


}

/// @nodoc
abstract mixin class _$GameAreaEntityCopyWith<$Res> implements $GameAreaEntityCopyWith<$Res> {
  factory _$GameAreaEntityCopyWith(_GameAreaEntity value, $Res Function(_GameAreaEntity) _then) = __$GameAreaEntityCopyWithImpl;
@override @useResult
$Res call({
 AreaShape playground, AreaShape? jail
});


@override $AreaShapeCopyWith<$Res> get playground;@override $AreaShapeCopyWith<$Res>? get jail;

}
/// @nodoc
class __$GameAreaEntityCopyWithImpl<$Res>
    implements _$GameAreaEntityCopyWith<$Res> {
  __$GameAreaEntityCopyWithImpl(this._self, this._then);

  final _GameAreaEntity _self;
  final $Res Function(_GameAreaEntity) _then;

/// Create a copy of GameAreaEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? playground = null,Object? jail = freezed,}) {
  return _then(_GameAreaEntity(
playground: null == playground ? _self.playground : playground // ignore: cast_nullable_to_non_nullable
as AreaShape,jail: freezed == jail ? _self.jail : jail // ignore: cast_nullable_to_non_nullable
as AreaShape?,
  ));
}

/// Create a copy of GameAreaEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AreaShapeCopyWith<$Res> get playground {
  
  return $AreaShapeCopyWith<$Res>(_self.playground, (value) {
    return _then(_self.copyWith(playground: value));
  });
}/// Create a copy of GameAreaEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AreaShapeCopyWith<$Res>? get jail {
    if (_self.jail == null) {
    return null;
  }

  return $AreaShapeCopyWith<$Res>(_self.jail!, (value) {
    return _then(_self.copyWith(jail: value));
  });
}
}

// dart format on
