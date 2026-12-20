// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ping.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Ping {

/// 로컬 임시 id (마커/타이머 식별용, 'ping_<counter>').
/// 서버 핑 API 도입 시 서버가 부여하는 id로 대체된다.
 String get id; PingType get type; double get latitude; double get longitude; DateTime get createdAt;
/// Create a copy of Ping
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PingCopyWith<Ping> get copyWith => _$PingCopyWithImpl<Ping>(this as Ping, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Ping;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Ping&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.latitude, _this.latitude) || other.latitude == _this.latitude)&&(identical(other.longitude, _this.longitude) || other.longitude == _this.longitude)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}


@override
int get hashCode {
  final _this = this as Ping;
  return Object.hash(runtimeType,_this.id,_this.type,_this.latitude,_this.longitude,_this.createdAt);
}

@override
String toString() {
  final _this = this as Ping;
  return 'Ping(id: ${_this.id}, type: ${_this.type}, latitude: ${_this.latitude}, longitude: ${_this.longitude}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $PingCopyWith<$Res>  {
  factory $PingCopyWith(Ping value, $Res Function(Ping) _then) = _$PingCopyWithImpl;
@useResult
$Res call({
 String id, PingType type, double latitude, double longitude, DateTime createdAt
});




}
/// @nodoc
class _$PingCopyWithImpl<$Res>
    implements $PingCopyWith<$Res> {
  _$PingCopyWithImpl(this._self, this._then);

  final Ping _self;
  final $Res Function(Ping) _then;

/// Create a copy of Ping
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? type = null,Object? latitude = null,Object? longitude = null,Object? createdAt = null,}) {
  return _then(Ping(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as PingType,latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [Ping].
extension PingPatterns on Ping {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Ping value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Ping() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Ping value)  $default,){
final _that = this;
switch (_that) {
case _Ping():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Ping value)?  $default,){
final _that = this;
switch (_that) {
case _Ping() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  PingType type,  double latitude,  double longitude,  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Ping() when $default != null:
return $default(_that.id,_that.type,_that.latitude,_that.longitude,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  PingType type,  double latitude,  double longitude,  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _Ping():
return $default(_that.id,_that.type,_that.latitude,_that.longitude,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  PingType type,  double latitude,  double longitude,  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _Ping() when $default != null:
return $default(_that.id,_that.type,_that.latitude,_that.longitude,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc


class _Ping implements Ping {
  const _Ping({required this.id, required this.type, required this.latitude, required this.longitude, required this.createdAt});
  

/// 로컬 임시 id (마커/타이머 식별용, 'ping_<counter>').
/// 서버 핑 API 도입 시 서버가 부여하는 id로 대체된다.
@override final  String id;
@override final  PingType type;
@override final  double latitude;
@override final  double longitude;
@override final  DateTime createdAt;

/// Create a copy of Ping
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PingCopyWith<_Ping> get copyWith => __$PingCopyWithImpl<_Ping>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Ping&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,type,latitude,longitude,createdAt);
}

@override
String toString() {
    return 'Ping(id: $id, type: $type, latitude: $latitude, longitude: $longitude, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$PingCopyWith<$Res> implements $PingCopyWith<$Res> {
  factory _$PingCopyWith(_Ping value, $Res Function(_Ping) _then) = __$PingCopyWithImpl;
@override @useResult
$Res call({
 String id, PingType type, double latitude, double longitude, DateTime createdAt
});




}
/// @nodoc
class __$PingCopyWithImpl<$Res>
    implements _$PingCopyWith<$Res> {
  __$PingCopyWithImpl(this._self, this._then);

  final _Ping _self;
  final $Res Function(_Ping) _then;

/// Create a copy of Ping
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? type = null,Object? latitude = null,Object? longitude = null,Object? createdAt = null,}) {
  return _then(_Ping(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as PingType,latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
