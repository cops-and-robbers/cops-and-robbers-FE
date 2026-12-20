// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'player_game_record.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PlayerGameRecord {

/// 누적 이동 경로 (2m 미만 이동은 노이즈로 제외)
 List<LatLngModel> get route;/// [route]에서 새 구간이 시작되는 인덱스 — 앱이 꺼져 있던 구간은 선으로 잇지 않는다
 List<int> get segmentStarts;/// 누적 이동 거리(미터)
 double get distanceMeters;/// 경찰: 내가 도둑을 잡은 위치들 (체포 확정 순간의 내 위치)
 List<LatLngModel> get arrestLocations;/// 도둑: 내가 잡힌 위치들 (내가 체포 확정된 순간의 내 위치)
 List<LatLngModel> get caughtLocations;/// 게임 종료 시각 (날짜·시간 헤더용)
 DateTime? get endedAt;
/// Create a copy of PlayerGameRecord
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlayerGameRecordCopyWith<PlayerGameRecord> get copyWith => _$PlayerGameRecordCopyWithImpl<PlayerGameRecord>(this as PlayerGameRecord, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PlayerGameRecord;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlayerGameRecord&&const DeepCollectionEquality().equals(other.route, _this.route)&&const DeepCollectionEquality().equals(other.segmentStarts, _this.segmentStarts)&&(identical(other.distanceMeters, _this.distanceMeters) || other.distanceMeters == _this.distanceMeters)&&const DeepCollectionEquality().equals(other.arrestLocations, _this.arrestLocations)&&const DeepCollectionEquality().equals(other.caughtLocations, _this.caughtLocations)&&(identical(other.endedAt, _this.endedAt) || other.endedAt == _this.endedAt));
}


@override
int get hashCode {
  final _this = this as PlayerGameRecord;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.route),const DeepCollectionEquality().hash(_this.segmentStarts),_this.distanceMeters,const DeepCollectionEquality().hash(_this.arrestLocations),const DeepCollectionEquality().hash(_this.caughtLocations),_this.endedAt);
}

@override
String toString() {
  final _this = this as PlayerGameRecord;
  return 'PlayerGameRecord(route: ${_this.route}, segmentStarts: ${_this.segmentStarts}, distanceMeters: ${_this.distanceMeters}, arrestLocations: ${_this.arrestLocations}, caughtLocations: ${_this.caughtLocations}, endedAt: ${_this.endedAt})';
}


}

/// @nodoc
abstract mixin class $PlayerGameRecordCopyWith<$Res>  {
  factory $PlayerGameRecordCopyWith(PlayerGameRecord value, $Res Function(PlayerGameRecord) _then) = _$PlayerGameRecordCopyWithImpl;
@useResult
$Res call({
 List<LatLngModel> route, List<int> segmentStarts, double distanceMeters, List<LatLngModel> arrestLocations, List<LatLngModel> caughtLocations, DateTime? endedAt
});




}
/// @nodoc
class _$PlayerGameRecordCopyWithImpl<$Res>
    implements $PlayerGameRecordCopyWith<$Res> {
  _$PlayerGameRecordCopyWithImpl(this._self, this._then);

  final PlayerGameRecord _self;
  final $Res Function(PlayerGameRecord) _then;

/// Create a copy of PlayerGameRecord
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? route = null,Object? segmentStarts = null,Object? distanceMeters = null,Object? arrestLocations = null,Object? caughtLocations = null,Object? endedAt = freezed,}) {
  return _then(PlayerGameRecord(
route: null == route ? _self.route : route // ignore: cast_nullable_to_non_nullable
as List<LatLngModel>,segmentStarts: null == segmentStarts ? _self.segmentStarts : segmentStarts // ignore: cast_nullable_to_non_nullable
as List<int>,distanceMeters: null == distanceMeters ? _self.distanceMeters : distanceMeters // ignore: cast_nullable_to_non_nullable
as double,arrestLocations: null == arrestLocations ? _self.arrestLocations : arrestLocations // ignore: cast_nullable_to_non_nullable
as List<LatLngModel>,caughtLocations: null == caughtLocations ? _self.caughtLocations : caughtLocations // ignore: cast_nullable_to_non_nullable
as List<LatLngModel>,endedAt: freezed == endedAt ? _self.endedAt : endedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [PlayerGameRecord].
extension PlayerGameRecordPatterns on PlayerGameRecord {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PlayerGameRecord value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PlayerGameRecord() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PlayerGameRecord value)  $default,){
final _that = this;
switch (_that) {
case _PlayerGameRecord():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PlayerGameRecord value)?  $default,){
final _that = this;
switch (_that) {
case _PlayerGameRecord() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<LatLngModel> route,  List<int> segmentStarts,  double distanceMeters,  List<LatLngModel> arrestLocations,  List<LatLngModel> caughtLocations,  DateTime? endedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PlayerGameRecord() when $default != null:
return $default(_that.route,_that.segmentStarts,_that.distanceMeters,_that.arrestLocations,_that.caughtLocations,_that.endedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<LatLngModel> route,  List<int> segmentStarts,  double distanceMeters,  List<LatLngModel> arrestLocations,  List<LatLngModel> caughtLocations,  DateTime? endedAt)  $default,) {final _that = this;
switch (_that) {
case _PlayerGameRecord():
return $default(_that.route,_that.segmentStarts,_that.distanceMeters,_that.arrestLocations,_that.caughtLocations,_that.endedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<LatLngModel> route,  List<int> segmentStarts,  double distanceMeters,  List<LatLngModel> arrestLocations,  List<LatLngModel> caughtLocations,  DateTime? endedAt)?  $default,) {final _that = this;
switch (_that) {
case _PlayerGameRecord() when $default != null:
return $default(_that.route,_that.segmentStarts,_that.distanceMeters,_that.arrestLocations,_that.caughtLocations,_that.endedAt);case _:
  return null;

}
}

}

/// @nodoc


class _PlayerGameRecord implements PlayerGameRecord {
  const _PlayerGameRecord({ List<LatLngModel> route = const <LatLngModel>[],  List<int> segmentStarts = const <int>[], this.distanceMeters = 0.0,  List<LatLngModel> arrestLocations = const <LatLngModel>[],  List<LatLngModel> caughtLocations = const <LatLngModel>[], this.endedAt}): _route = route,_segmentStarts = segmentStarts,_arrestLocations = arrestLocations,_caughtLocations = caughtLocations;
  

/// 누적 이동 경로 (2m 미만 이동은 노이즈로 제외)
 final  List<LatLngModel> _route;
/// 누적 이동 경로 (2m 미만 이동은 노이즈로 제외)
@override@JsonKey() List<LatLngModel> get route {
  if (_route is EqualUnmodifiableListView) return _route;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_route);
}

/// [route]에서 새 구간이 시작되는 인덱스 — 앱이 꺼져 있던 구간은 선으로 잇지 않는다
 final  List<int> _segmentStarts;
/// [route]에서 새 구간이 시작되는 인덱스 — 앱이 꺼져 있던 구간은 선으로 잇지 않는다
@override@JsonKey() List<int> get segmentStarts {
  if (_segmentStarts is EqualUnmodifiableListView) return _segmentStarts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_segmentStarts);
}

/// 누적 이동 거리(미터)
@override@JsonKey() final  double distanceMeters;
/// 경찰: 내가 도둑을 잡은 위치들 (체포 확정 순간의 내 위치)
 final  List<LatLngModel> _arrestLocations;
/// 경찰: 내가 도둑을 잡은 위치들 (체포 확정 순간의 내 위치)
@override@JsonKey() List<LatLngModel> get arrestLocations {
  if (_arrestLocations is EqualUnmodifiableListView) return _arrestLocations;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_arrestLocations);
}

/// 도둑: 내가 잡힌 위치들 (내가 체포 확정된 순간의 내 위치)
 final  List<LatLngModel> _caughtLocations;
/// 도둑: 내가 잡힌 위치들 (내가 체포 확정된 순간의 내 위치)
@override@JsonKey() List<LatLngModel> get caughtLocations {
  if (_caughtLocations is EqualUnmodifiableListView) return _caughtLocations;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_caughtLocations);
}

/// 게임 종료 시각 (날짜·시간 헤더용)
@override final  DateTime? endedAt;

/// Create a copy of PlayerGameRecord
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlayerGameRecordCopyWith<_PlayerGameRecord> get copyWith => __$PlayerGameRecordCopyWithImpl<_PlayerGameRecord>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlayerGameRecord&&const DeepCollectionEquality().equals(other.route, _route)&&const DeepCollectionEquality().equals(other.segmentStarts, _segmentStarts)&&(identical(other.distanceMeters, distanceMeters) || other.distanceMeters == distanceMeters)&&const DeepCollectionEquality().equals(other.arrestLocations, _arrestLocations)&&const DeepCollectionEquality().equals(other.caughtLocations, _caughtLocations)&&(identical(other.endedAt, endedAt) || other.endedAt == endedAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_route),const DeepCollectionEquality().hash(_segmentStarts),distanceMeters,const DeepCollectionEquality().hash(_arrestLocations),const DeepCollectionEquality().hash(_caughtLocations),endedAt);
}

@override
String toString() {
    return 'PlayerGameRecord(route: $route, segmentStarts: $segmentStarts, distanceMeters: $distanceMeters, arrestLocations: $arrestLocations, caughtLocations: $caughtLocations, endedAt: $endedAt)';
}


}

/// @nodoc
abstract mixin class _$PlayerGameRecordCopyWith<$Res> implements $PlayerGameRecordCopyWith<$Res> {
  factory _$PlayerGameRecordCopyWith(_PlayerGameRecord value, $Res Function(_PlayerGameRecord) _then) = __$PlayerGameRecordCopyWithImpl;
@override @useResult
$Res call({
 List<LatLngModel> route, List<int> segmentStarts, double distanceMeters, List<LatLngModel> arrestLocations, List<LatLngModel> caughtLocations, DateTime? endedAt
});




}
/// @nodoc
class __$PlayerGameRecordCopyWithImpl<$Res>
    implements _$PlayerGameRecordCopyWith<$Res> {
  __$PlayerGameRecordCopyWithImpl(this._self, this._then);

  final _PlayerGameRecord _self;
  final $Res Function(_PlayerGameRecord) _then;

/// Create a copy of PlayerGameRecord
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? route = null,Object? segmentStarts = null,Object? distanceMeters = null,Object? arrestLocations = null,Object? caughtLocations = null,Object? endedAt = freezed,}) {
  return _then(_PlayerGameRecord(
route: null == route ? _self._route : route // ignore: cast_nullable_to_non_nullable
as List<LatLngModel>,segmentStarts: null == segmentStarts ? _self._segmentStarts : segmentStarts // ignore: cast_nullable_to_non_nullable
as List<int>,distanceMeters: null == distanceMeters ? _self.distanceMeters : distanceMeters // ignore: cast_nullable_to_non_nullable
as double,arrestLocations: null == arrestLocations ? _self._arrestLocations : arrestLocations // ignore: cast_nullable_to_non_nullable
as List<LatLngModel>,caughtLocations: null == caughtLocations ? _self._caughtLocations : caughtLocations // ignore: cast_nullable_to_non_nullable
as List<LatLngModel>,endedAt: freezed == endedAt ? _self.endedAt : endedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
