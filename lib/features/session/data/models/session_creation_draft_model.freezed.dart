// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'session_creation_draft_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SessionCreationDraftModel {

/// 게임 모드 서버 값(COPS_AND_ROBBERS / TAG). 모드 도입 전 초안에는 없어
/// null이며, 복원할 때 경찰과 도둑으로 본다.
 String? get gameMode;/// 플레이그라운드 중심 좌표
@LatLngConverter() LatLng? get playgroundCenter;/// 플레이그라운드 반경 (미터)
 double? get playgroundRadiusInMeters;/// 감옥 중심 좌표
@LatLngConverter() LatLng? get jailCenter;/// 감옥 반경 (미터)
 double? get jailRadiusInMeters;/// 구역 타입 (거리로 설정 = circle / 핀으로 설정 = polygon)
 GameAreaType get areaType;/// 플레이그라운드 핀 목록 (찍은 순서 그대로 — 정렬은 표시·전송 시점에)
@LatLngListConverter() List<LatLng>? get playgroundPinPoints;/// 감옥 핀 목록 (찍은 순서 그대로)
@LatLngListConverter() List<LatLng>? get jailPinPoints;/// 라운드 시간 (분)
 int? get roundDurationMinutes;/// 위치 공유 간격 (분)
 int? get locationShareMinutes;/// 경찰 대기 시간 (분)
 int? get policeWaitMinutes;/// 구역 축소 켬 여부 (#668). 구버전 초안에는 없으므로 꺼짐으로 시작한다.
 bool get shrinkEnabled;/// 무전 켬 여부 (#723). 구버전 초안에는 없으므로 꺼짐으로 시작한다.
 bool get radioEnabled;/// 최대 참가자 수
 int? get maxParticipants;/// 시작 좀비 수 (좀비 모드). 구버전 초안에는 없어 null이다.
 int? get startChaserCount;
/// Create a copy of SessionCreationDraftModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SessionCreationDraftModelCopyWith<SessionCreationDraftModel> get copyWith => _$SessionCreationDraftModelCopyWithImpl<SessionCreationDraftModel>(this as SessionCreationDraftModel, _$identity);

  /// Serializes this SessionCreationDraftModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SessionCreationDraftModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionCreationDraftModel&&(identical(other.gameMode, _this.gameMode) || other.gameMode == _this.gameMode)&&(identical(other.playgroundCenter, _this.playgroundCenter) || other.playgroundCenter == _this.playgroundCenter)&&(identical(other.playgroundRadiusInMeters, _this.playgroundRadiusInMeters) || other.playgroundRadiusInMeters == _this.playgroundRadiusInMeters)&&(identical(other.jailCenter, _this.jailCenter) || other.jailCenter == _this.jailCenter)&&(identical(other.jailRadiusInMeters, _this.jailRadiusInMeters) || other.jailRadiusInMeters == _this.jailRadiusInMeters)&&(identical(other.areaType, _this.areaType) || other.areaType == _this.areaType)&&const DeepCollectionEquality().equals(other.playgroundPinPoints, _this.playgroundPinPoints)&&const DeepCollectionEquality().equals(other.jailPinPoints, _this.jailPinPoints)&&(identical(other.roundDurationMinutes, _this.roundDurationMinutes) || other.roundDurationMinutes == _this.roundDurationMinutes)&&(identical(other.locationShareMinutes, _this.locationShareMinutes) || other.locationShareMinutes == _this.locationShareMinutes)&&(identical(other.policeWaitMinutes, _this.policeWaitMinutes) || other.policeWaitMinutes == _this.policeWaitMinutes)&&(identical(other.shrinkEnabled, _this.shrinkEnabled) || other.shrinkEnabled == _this.shrinkEnabled)&&(identical(other.radioEnabled, _this.radioEnabled) || other.radioEnabled == _this.radioEnabled)&&(identical(other.maxParticipants, _this.maxParticipants) || other.maxParticipants == _this.maxParticipants)&&(identical(other.startChaserCount, _this.startChaserCount) || other.startChaserCount == _this.startChaserCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SessionCreationDraftModel;
  return Object.hash(runtimeType,_this.gameMode,_this.playgroundCenter,_this.playgroundRadiusInMeters,_this.jailCenter,_this.jailRadiusInMeters,_this.areaType,const DeepCollectionEquality().hash(_this.playgroundPinPoints),const DeepCollectionEquality().hash(_this.jailPinPoints),_this.roundDurationMinutes,_this.locationShareMinutes,_this.policeWaitMinutes,_this.shrinkEnabled,_this.radioEnabled,_this.maxParticipants,_this.startChaserCount);
}

@override
String toString() {
  final _this = this as SessionCreationDraftModel;
  return 'SessionCreationDraftModel(gameMode: ${_this.gameMode}, playgroundCenter: ${_this.playgroundCenter}, playgroundRadiusInMeters: ${_this.playgroundRadiusInMeters}, jailCenter: ${_this.jailCenter}, jailRadiusInMeters: ${_this.jailRadiusInMeters}, areaType: ${_this.areaType}, playgroundPinPoints: ${_this.playgroundPinPoints}, jailPinPoints: ${_this.jailPinPoints}, roundDurationMinutes: ${_this.roundDurationMinutes}, locationShareMinutes: ${_this.locationShareMinutes}, policeWaitMinutes: ${_this.policeWaitMinutes}, shrinkEnabled: ${_this.shrinkEnabled}, radioEnabled: ${_this.radioEnabled}, maxParticipants: ${_this.maxParticipants}, startChaserCount: ${_this.startChaserCount})';
}


}

/// @nodoc
abstract mixin class $SessionCreationDraftModelCopyWith<$Res>  {
  factory $SessionCreationDraftModelCopyWith(SessionCreationDraftModel value, $Res Function(SessionCreationDraftModel) _then) = _$SessionCreationDraftModelCopyWithImpl;
@useResult
$Res call({
 String? gameMode,@LatLngConverter() LatLng? playgroundCenter, double? playgroundRadiusInMeters,@LatLngConverter() LatLng? jailCenter, double? jailRadiusInMeters, GameAreaType areaType,@LatLngListConverter() List<LatLng>? playgroundPinPoints,@LatLngListConverter() List<LatLng>? jailPinPoints, int? roundDurationMinutes, int? locationShareMinutes, int? policeWaitMinutes, bool shrinkEnabled, bool radioEnabled, int? maxParticipants, int? startChaserCount
});




}
/// @nodoc
class _$SessionCreationDraftModelCopyWithImpl<$Res>
    implements $SessionCreationDraftModelCopyWith<$Res> {
  _$SessionCreationDraftModelCopyWithImpl(this._self, this._then);

  final SessionCreationDraftModel _self;
  final $Res Function(SessionCreationDraftModel) _then;

/// Create a copy of SessionCreationDraftModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? gameMode = freezed,Object? playgroundCenter = freezed,Object? playgroundRadiusInMeters = freezed,Object? jailCenter = freezed,Object? jailRadiusInMeters = freezed,Object? areaType = null,Object? playgroundPinPoints = freezed,Object? jailPinPoints = freezed,Object? roundDurationMinutes = freezed,Object? locationShareMinutes = freezed,Object? policeWaitMinutes = freezed,Object? shrinkEnabled = null,Object? radioEnabled = null,Object? maxParticipants = freezed,Object? startChaserCount = freezed,}) {
  return _then(SessionCreationDraftModel(
gameMode: freezed == gameMode ? _self.gameMode : gameMode // ignore: cast_nullable_to_non_nullable
as String?,playgroundCenter: freezed == playgroundCenter ? _self.playgroundCenter : playgroundCenter // ignore: cast_nullable_to_non_nullable
as LatLng?,playgroundRadiusInMeters: freezed == playgroundRadiusInMeters ? _self.playgroundRadiusInMeters : playgroundRadiusInMeters // ignore: cast_nullable_to_non_nullable
as double?,jailCenter: freezed == jailCenter ? _self.jailCenter : jailCenter // ignore: cast_nullable_to_non_nullable
as LatLng?,jailRadiusInMeters: freezed == jailRadiusInMeters ? _self.jailRadiusInMeters : jailRadiusInMeters // ignore: cast_nullable_to_non_nullable
as double?,areaType: null == areaType ? _self.areaType : areaType // ignore: cast_nullable_to_non_nullable
as GameAreaType,playgroundPinPoints: freezed == playgroundPinPoints ? _self.playgroundPinPoints : playgroundPinPoints // ignore: cast_nullable_to_non_nullable
as List<LatLng>?,jailPinPoints: freezed == jailPinPoints ? _self.jailPinPoints : jailPinPoints // ignore: cast_nullable_to_non_nullable
as List<LatLng>?,roundDurationMinutes: freezed == roundDurationMinutes ? _self.roundDurationMinutes : roundDurationMinutes // ignore: cast_nullable_to_non_nullable
as int?,locationShareMinutes: freezed == locationShareMinutes ? _self.locationShareMinutes : locationShareMinutes // ignore: cast_nullable_to_non_nullable
as int?,policeWaitMinutes: freezed == policeWaitMinutes ? _self.policeWaitMinutes : policeWaitMinutes // ignore: cast_nullable_to_non_nullable
as int?,shrinkEnabled: null == shrinkEnabled ? _self.shrinkEnabled : shrinkEnabled // ignore: cast_nullable_to_non_nullable
as bool,radioEnabled: null == radioEnabled ? _self.radioEnabled : radioEnabled // ignore: cast_nullable_to_non_nullable
as bool,maxParticipants: freezed == maxParticipants ? _self.maxParticipants : maxParticipants // ignore: cast_nullable_to_non_nullable
as int?,startChaserCount: freezed == startChaserCount ? _self.startChaserCount : startChaserCount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [SessionCreationDraftModel].
extension SessionCreationDraftModelPatterns on SessionCreationDraftModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SessionCreationDraftModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SessionCreationDraftModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SessionCreationDraftModel value)  $default,){
final _that = this;
switch (_that) {
case _SessionCreationDraftModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SessionCreationDraftModel value)?  $default,){
final _that = this;
switch (_that) {
case _SessionCreationDraftModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? gameMode, @LatLngConverter()  LatLng? playgroundCenter,  double? playgroundRadiusInMeters, @LatLngConverter()  LatLng? jailCenter,  double? jailRadiusInMeters,  GameAreaType areaType, @LatLngListConverter()  List<LatLng>? playgroundPinPoints, @LatLngListConverter()  List<LatLng>? jailPinPoints,  int? roundDurationMinutes,  int? locationShareMinutes,  int? policeWaitMinutes,  bool shrinkEnabled,  bool radioEnabled,  int? maxParticipants,  int? startChaserCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SessionCreationDraftModel() when $default != null:
return $default(_that.gameMode,_that.playgroundCenter,_that.playgroundRadiusInMeters,_that.jailCenter,_that.jailRadiusInMeters,_that.areaType,_that.playgroundPinPoints,_that.jailPinPoints,_that.roundDurationMinutes,_that.locationShareMinutes,_that.policeWaitMinutes,_that.shrinkEnabled,_that.radioEnabled,_that.maxParticipants,_that.startChaserCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? gameMode, @LatLngConverter()  LatLng? playgroundCenter,  double? playgroundRadiusInMeters, @LatLngConverter()  LatLng? jailCenter,  double? jailRadiusInMeters,  GameAreaType areaType, @LatLngListConverter()  List<LatLng>? playgroundPinPoints, @LatLngListConverter()  List<LatLng>? jailPinPoints,  int? roundDurationMinutes,  int? locationShareMinutes,  int? policeWaitMinutes,  bool shrinkEnabled,  bool radioEnabled,  int? maxParticipants,  int? startChaserCount)  $default,) {final _that = this;
switch (_that) {
case _SessionCreationDraftModel():
return $default(_that.gameMode,_that.playgroundCenter,_that.playgroundRadiusInMeters,_that.jailCenter,_that.jailRadiusInMeters,_that.areaType,_that.playgroundPinPoints,_that.jailPinPoints,_that.roundDurationMinutes,_that.locationShareMinutes,_that.policeWaitMinutes,_that.shrinkEnabled,_that.radioEnabled,_that.maxParticipants,_that.startChaserCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? gameMode, @LatLngConverter()  LatLng? playgroundCenter,  double? playgroundRadiusInMeters, @LatLngConverter()  LatLng? jailCenter,  double? jailRadiusInMeters,  GameAreaType areaType, @LatLngListConverter()  List<LatLng>? playgroundPinPoints, @LatLngListConverter()  List<LatLng>? jailPinPoints,  int? roundDurationMinutes,  int? locationShareMinutes,  int? policeWaitMinutes,  bool shrinkEnabled,  bool radioEnabled,  int? maxParticipants,  int? startChaserCount)?  $default,) {final _that = this;
switch (_that) {
case _SessionCreationDraftModel() when $default != null:
return $default(_that.gameMode,_that.playgroundCenter,_that.playgroundRadiusInMeters,_that.jailCenter,_that.jailRadiusInMeters,_that.areaType,_that.playgroundPinPoints,_that.jailPinPoints,_that.roundDurationMinutes,_that.locationShareMinutes,_that.policeWaitMinutes,_that.shrinkEnabled,_that.radioEnabled,_that.maxParticipants,_that.startChaserCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SessionCreationDraftModel implements SessionCreationDraftModel {
  const _SessionCreationDraftModel({this.gameMode, @LatLngConverter() this.playgroundCenter, this.playgroundRadiusInMeters, @LatLngConverter() this.jailCenter, this.jailRadiusInMeters, this.areaType = GameAreaType.circle, @LatLngListConverter()  List<LatLng>? playgroundPinPoints, @LatLngListConverter()  List<LatLng>? jailPinPoints, this.roundDurationMinutes, this.locationShareMinutes, this.policeWaitMinutes, this.shrinkEnabled = false, this.radioEnabled = false, this.maxParticipants, this.startChaserCount}): _playgroundPinPoints = playgroundPinPoints,_jailPinPoints = jailPinPoints;
  factory _SessionCreationDraftModel.fromJson(Map<String, dynamic> json) => _$SessionCreationDraftModelFromJson(json);

/// 게임 모드 서버 값(COPS_AND_ROBBERS / TAG). 모드 도입 전 초안에는 없어
/// null이며, 복원할 때 경찰과 도둑으로 본다.
@override final  String? gameMode;
/// 플레이그라운드 중심 좌표
@override@LatLngConverter() final  LatLng? playgroundCenter;
/// 플레이그라운드 반경 (미터)
@override final  double? playgroundRadiusInMeters;
/// 감옥 중심 좌표
@override@LatLngConverter() final  LatLng? jailCenter;
/// 감옥 반경 (미터)
@override final  double? jailRadiusInMeters;
/// 구역 타입 (거리로 설정 = circle / 핀으로 설정 = polygon)
@override@JsonKey() final  GameAreaType areaType;
/// 플레이그라운드 핀 목록 (찍은 순서 그대로 — 정렬은 표시·전송 시점에)
 final  List<LatLng>? _playgroundPinPoints;
/// 플레이그라운드 핀 목록 (찍은 순서 그대로 — 정렬은 표시·전송 시점에)
@override@LatLngListConverter() List<LatLng>? get playgroundPinPoints {
  final value = _playgroundPinPoints;
  if (value == null) return null;
  if (_playgroundPinPoints is EqualUnmodifiableListView) return _playgroundPinPoints;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

/// 감옥 핀 목록 (찍은 순서 그대로)
 final  List<LatLng>? _jailPinPoints;
/// 감옥 핀 목록 (찍은 순서 그대로)
@override@LatLngListConverter() List<LatLng>? get jailPinPoints {
  final value = _jailPinPoints;
  if (value == null) return null;
  if (_jailPinPoints is EqualUnmodifiableListView) return _jailPinPoints;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

/// 라운드 시간 (분)
@override final  int? roundDurationMinutes;
/// 위치 공유 간격 (분)
@override final  int? locationShareMinutes;
/// 경찰 대기 시간 (분)
@override final  int? policeWaitMinutes;
/// 구역 축소 켬 여부 (#668). 구버전 초안에는 없으므로 꺼짐으로 시작한다.
@override@JsonKey() final  bool shrinkEnabled;
/// 무전 켬 여부 (#723). 구버전 초안에는 없으므로 꺼짐으로 시작한다.
@override@JsonKey() final  bool radioEnabled;
/// 최대 참가자 수
@override final  int? maxParticipants;
/// 시작 좀비 수 (좀비 모드). 구버전 초안에는 없어 null이다.
@override final  int? startChaserCount;

/// Create a copy of SessionCreationDraftModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SessionCreationDraftModelCopyWith<_SessionCreationDraftModel> get copyWith => __$SessionCreationDraftModelCopyWithImpl<_SessionCreationDraftModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SessionCreationDraftModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SessionCreationDraftModel&&(identical(other.gameMode, gameMode) || other.gameMode == gameMode)&&(identical(other.playgroundCenter, playgroundCenter) || other.playgroundCenter == playgroundCenter)&&(identical(other.playgroundRadiusInMeters, playgroundRadiusInMeters) || other.playgroundRadiusInMeters == playgroundRadiusInMeters)&&(identical(other.jailCenter, jailCenter) || other.jailCenter == jailCenter)&&(identical(other.jailRadiusInMeters, jailRadiusInMeters) || other.jailRadiusInMeters == jailRadiusInMeters)&&(identical(other.areaType, areaType) || other.areaType == areaType)&&const DeepCollectionEquality().equals(other.playgroundPinPoints, _playgroundPinPoints)&&const DeepCollectionEquality().equals(other.jailPinPoints, _jailPinPoints)&&(identical(other.roundDurationMinutes, roundDurationMinutes) || other.roundDurationMinutes == roundDurationMinutes)&&(identical(other.locationShareMinutes, locationShareMinutes) || other.locationShareMinutes == locationShareMinutes)&&(identical(other.policeWaitMinutes, policeWaitMinutes) || other.policeWaitMinutes == policeWaitMinutes)&&(identical(other.shrinkEnabled, shrinkEnabled) || other.shrinkEnabled == shrinkEnabled)&&(identical(other.radioEnabled, radioEnabled) || other.radioEnabled == radioEnabled)&&(identical(other.maxParticipants, maxParticipants) || other.maxParticipants == maxParticipants)&&(identical(other.startChaserCount, startChaserCount) || other.startChaserCount == startChaserCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,gameMode,playgroundCenter,playgroundRadiusInMeters,jailCenter,jailRadiusInMeters,areaType,const DeepCollectionEquality().hash(_playgroundPinPoints),const DeepCollectionEquality().hash(_jailPinPoints),roundDurationMinutes,locationShareMinutes,policeWaitMinutes,shrinkEnabled,radioEnabled,maxParticipants,startChaserCount);
}

@override
String toString() {
    return 'SessionCreationDraftModel(gameMode: $gameMode, playgroundCenter: $playgroundCenter, playgroundRadiusInMeters: $playgroundRadiusInMeters, jailCenter: $jailCenter, jailRadiusInMeters: $jailRadiusInMeters, areaType: $areaType, playgroundPinPoints: $playgroundPinPoints, jailPinPoints: $jailPinPoints, roundDurationMinutes: $roundDurationMinutes, locationShareMinutes: $locationShareMinutes, policeWaitMinutes: $policeWaitMinutes, shrinkEnabled: $shrinkEnabled, radioEnabled: $radioEnabled, maxParticipants: $maxParticipants, startChaserCount: $startChaserCount)';
}


}

/// @nodoc
abstract mixin class _$SessionCreationDraftModelCopyWith<$Res> implements $SessionCreationDraftModelCopyWith<$Res> {
  factory _$SessionCreationDraftModelCopyWith(_SessionCreationDraftModel value, $Res Function(_SessionCreationDraftModel) _then) = __$SessionCreationDraftModelCopyWithImpl;
@override @useResult
$Res call({
 String? gameMode,@LatLngConverter() LatLng? playgroundCenter, double? playgroundRadiusInMeters,@LatLngConverter() LatLng? jailCenter, double? jailRadiusInMeters, GameAreaType areaType,@LatLngListConverter() List<LatLng>? playgroundPinPoints,@LatLngListConverter() List<LatLng>? jailPinPoints, int? roundDurationMinutes, int? locationShareMinutes, int? policeWaitMinutes, bool shrinkEnabled, bool radioEnabled, int? maxParticipants, int? startChaserCount
});




}
/// @nodoc
class __$SessionCreationDraftModelCopyWithImpl<$Res>
    implements _$SessionCreationDraftModelCopyWith<$Res> {
  __$SessionCreationDraftModelCopyWithImpl(this._self, this._then);

  final _SessionCreationDraftModel _self;
  final $Res Function(_SessionCreationDraftModel) _then;

/// Create a copy of SessionCreationDraftModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? gameMode = freezed,Object? playgroundCenter = freezed,Object? playgroundRadiusInMeters = freezed,Object? jailCenter = freezed,Object? jailRadiusInMeters = freezed,Object? areaType = null,Object? playgroundPinPoints = freezed,Object? jailPinPoints = freezed,Object? roundDurationMinutes = freezed,Object? locationShareMinutes = freezed,Object? policeWaitMinutes = freezed,Object? shrinkEnabled = null,Object? radioEnabled = null,Object? maxParticipants = freezed,Object? startChaserCount = freezed,}) {
  return _then(_SessionCreationDraftModel(
gameMode: freezed == gameMode ? _self.gameMode : gameMode // ignore: cast_nullable_to_non_nullable
as String?,playgroundCenter: freezed == playgroundCenter ? _self.playgroundCenter : playgroundCenter // ignore: cast_nullable_to_non_nullable
as LatLng?,playgroundRadiusInMeters: freezed == playgroundRadiusInMeters ? _self.playgroundRadiusInMeters : playgroundRadiusInMeters // ignore: cast_nullable_to_non_nullable
as double?,jailCenter: freezed == jailCenter ? _self.jailCenter : jailCenter // ignore: cast_nullable_to_non_nullable
as LatLng?,jailRadiusInMeters: freezed == jailRadiusInMeters ? _self.jailRadiusInMeters : jailRadiusInMeters // ignore: cast_nullable_to_non_nullable
as double?,areaType: null == areaType ? _self.areaType : areaType // ignore: cast_nullable_to_non_nullable
as GameAreaType,playgroundPinPoints: freezed == playgroundPinPoints ? _self._playgroundPinPoints : playgroundPinPoints // ignore: cast_nullable_to_non_nullable
as List<LatLng>?,jailPinPoints: freezed == jailPinPoints ? _self._jailPinPoints : jailPinPoints // ignore: cast_nullable_to_non_nullable
as List<LatLng>?,roundDurationMinutes: freezed == roundDurationMinutes ? _self.roundDurationMinutes : roundDurationMinutes // ignore: cast_nullable_to_non_nullable
as int?,locationShareMinutes: freezed == locationShareMinutes ? _self.locationShareMinutes : locationShareMinutes // ignore: cast_nullable_to_non_nullable
as int?,policeWaitMinutes: freezed == policeWaitMinutes ? _self.policeWaitMinutes : policeWaitMinutes // ignore: cast_nullable_to_non_nullable
as int?,shrinkEnabled: null == shrinkEnabled ? _self.shrinkEnabled : shrinkEnabled // ignore: cast_nullable_to_non_nullable
as bool,radioEnabled: null == radioEnabled ? _self.radioEnabled : radioEnabled // ignore: cast_nullable_to_non_nullable
as bool,maxParticipants: freezed == maxParticipants ? _self.maxParticipants : maxParticipants // ignore: cast_nullable_to_non_nullable
as int?,startChaserCount: freezed == startChaserCount ? _self.startChaserCount : startChaserCount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
