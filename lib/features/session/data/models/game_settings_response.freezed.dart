// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'game_settings_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GameSettingsResponse {

/// 라운드 시간 (분)
 int get roundDurationMinutes;/// 위치 공개 주기 (분)
 int get locationRevealIntervalMinutes;/// 경찰 대기 시간 (분)
 int get policeWaitMinutes;/// 최대 참가자 수
 int get maxParticipants;/// 게임 시작 시각 (ISO 8601, IN_PROGRESS 상태일 때만 non-null)
///
/// v2.7.0부터 `+09:00` timezone suffix 포함. 소비 시 `IsoTimestampParser`
/// 또는 `DateTime.parse(...).toLocal()`로 단말 local 시간 정규화.
 String? get gameStartTime;/// 이벤트 게임 여부 (백엔드 신규 필드, 미포함 시 false) — 콜드 재진입 복원용
 bool get isEventGame;/// 구역 축소 최종 반경(m). null이면 꺼짐 (#668, BE v3.1.0)
 int? get shrinkFinalRadiusInMeters;/// 방장이 무전을 켰는지. 키가 없는 응답(구버전 서버·예전 방)은 꺼짐 (#723)
 bool get radioEnabled;/// 게임 모드. 키가 없는 구버전 응답은 경찰과 도둑, 모르는 값은 unknown
@JsonKey(fromJson: GameMode.fromJson, toJson: _modeToJson) GameMode get gameMode;/// 시작 좀비 수. 키가 없는 응답은 1
 int get startChaserCount;/// 현상수배 설정. 다른 모드와 구버전 응답은 null
 WantedSettings? get wanted;
/// Create a copy of GameSettingsResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GameSettingsResponseCopyWith<GameSettingsResponse> get copyWith => _$GameSettingsResponseCopyWithImpl<GameSettingsResponse>(this as GameSettingsResponse, _$identity);

  /// Serializes this GameSettingsResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as GameSettingsResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GameSettingsResponse&&(identical(other.roundDurationMinutes, _this.roundDurationMinutes) || other.roundDurationMinutes == _this.roundDurationMinutes)&&(identical(other.locationRevealIntervalMinutes, _this.locationRevealIntervalMinutes) || other.locationRevealIntervalMinutes == _this.locationRevealIntervalMinutes)&&(identical(other.policeWaitMinutes, _this.policeWaitMinutes) || other.policeWaitMinutes == _this.policeWaitMinutes)&&(identical(other.maxParticipants, _this.maxParticipants) || other.maxParticipants == _this.maxParticipants)&&(identical(other.gameStartTime, _this.gameStartTime) || other.gameStartTime == _this.gameStartTime)&&(identical(other.isEventGame, _this.isEventGame) || other.isEventGame == _this.isEventGame)&&(identical(other.shrinkFinalRadiusInMeters, _this.shrinkFinalRadiusInMeters) || other.shrinkFinalRadiusInMeters == _this.shrinkFinalRadiusInMeters)&&(identical(other.radioEnabled, _this.radioEnabled) || other.radioEnabled == _this.radioEnabled)&&(identical(other.gameMode, _this.gameMode) || other.gameMode == _this.gameMode)&&(identical(other.startChaserCount, _this.startChaserCount) || other.startChaserCount == _this.startChaserCount)&&(identical(other.wanted, _this.wanted) || other.wanted == _this.wanted));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as GameSettingsResponse;
  return Object.hash(runtimeType,_this.roundDurationMinutes,_this.locationRevealIntervalMinutes,_this.policeWaitMinutes,_this.maxParticipants,_this.gameStartTime,_this.isEventGame,_this.shrinkFinalRadiusInMeters,_this.radioEnabled,_this.gameMode,_this.startChaserCount,_this.wanted);
}

@override
String toString() {
  final _this = this as GameSettingsResponse;
  return 'GameSettingsResponse(roundDurationMinutes: ${_this.roundDurationMinutes}, locationRevealIntervalMinutes: ${_this.locationRevealIntervalMinutes}, policeWaitMinutes: ${_this.policeWaitMinutes}, maxParticipants: ${_this.maxParticipants}, gameStartTime: ${_this.gameStartTime}, isEventGame: ${_this.isEventGame}, shrinkFinalRadiusInMeters: ${_this.shrinkFinalRadiusInMeters}, radioEnabled: ${_this.radioEnabled}, gameMode: ${_this.gameMode}, startChaserCount: ${_this.startChaserCount}, wanted: ${_this.wanted})';
}


}

/// @nodoc
abstract mixin class $GameSettingsResponseCopyWith<$Res>  {
  factory $GameSettingsResponseCopyWith(GameSettingsResponse value, $Res Function(GameSettingsResponse) _then) = _$GameSettingsResponseCopyWithImpl;
@useResult
$Res call({
 int roundDurationMinutes, int locationRevealIntervalMinutes, int policeWaitMinutes, int maxParticipants, String? gameStartTime, bool isEventGame, int? shrinkFinalRadiusInMeters, bool radioEnabled,@JsonKey(fromJson: GameMode.fromJson, toJson: _modeToJson) GameMode gameMode, int startChaserCount, WantedSettings? wanted
});


$WantedSettingsCopyWith<$Res>? get wanted;

}
/// @nodoc
class _$GameSettingsResponseCopyWithImpl<$Res>
    implements $GameSettingsResponseCopyWith<$Res> {
  _$GameSettingsResponseCopyWithImpl(this._self, this._then);

  final GameSettingsResponse _self;
  final $Res Function(GameSettingsResponse) _then;

/// Create a copy of GameSettingsResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? roundDurationMinutes = null,Object? locationRevealIntervalMinutes = null,Object? policeWaitMinutes = null,Object? maxParticipants = null,Object? gameStartTime = freezed,Object? isEventGame = null,Object? shrinkFinalRadiusInMeters = freezed,Object? radioEnabled = null,Object? gameMode = null,Object? startChaserCount = null,Object? wanted = freezed,}) {
  return _then(GameSettingsResponse(
roundDurationMinutes: null == roundDurationMinutes ? _self.roundDurationMinutes : roundDurationMinutes // ignore: cast_nullable_to_non_nullable
as int,locationRevealIntervalMinutes: null == locationRevealIntervalMinutes ? _self.locationRevealIntervalMinutes : locationRevealIntervalMinutes // ignore: cast_nullable_to_non_nullable
as int,policeWaitMinutes: null == policeWaitMinutes ? _self.policeWaitMinutes : policeWaitMinutes // ignore: cast_nullable_to_non_nullable
as int,maxParticipants: null == maxParticipants ? _self.maxParticipants : maxParticipants // ignore: cast_nullable_to_non_nullable
as int,gameStartTime: freezed == gameStartTime ? _self.gameStartTime : gameStartTime // ignore: cast_nullable_to_non_nullable
as String?,isEventGame: null == isEventGame ? _self.isEventGame : isEventGame // ignore: cast_nullable_to_non_nullable
as bool,shrinkFinalRadiusInMeters: freezed == shrinkFinalRadiusInMeters ? _self.shrinkFinalRadiusInMeters : shrinkFinalRadiusInMeters // ignore: cast_nullable_to_non_nullable
as int?,radioEnabled: null == radioEnabled ? _self.radioEnabled : radioEnabled // ignore: cast_nullable_to_non_nullable
as bool,gameMode: null == gameMode ? _self.gameMode : gameMode // ignore: cast_nullable_to_non_nullable
as GameMode,startChaserCount: null == startChaserCount ? _self.startChaserCount : startChaserCount // ignore: cast_nullable_to_non_nullable
as int,wanted: freezed == wanted ? _self.wanted : wanted // ignore: cast_nullable_to_non_nullable
as WantedSettings?,
  ));
}
/// Create a copy of GameSettingsResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WantedSettingsCopyWith<$Res>? get wanted {
    if (_self.wanted == null) {
    return null;
  }

  return $WantedSettingsCopyWith<$Res>(_self.wanted!, (value) {
    return _then(_self.copyWith(wanted: value));
  });
}
}


/// Adds pattern-matching-related methods to [GameSettingsResponse].
extension GameSettingsResponsePatterns on GameSettingsResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GameSettingsResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GameSettingsResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GameSettingsResponse value)  $default,){
final _that = this;
switch (_that) {
case _GameSettingsResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GameSettingsResponse value)?  $default,){
final _that = this;
switch (_that) {
case _GameSettingsResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int roundDurationMinutes,  int locationRevealIntervalMinutes,  int policeWaitMinutes,  int maxParticipants,  String? gameStartTime,  bool isEventGame,  int? shrinkFinalRadiusInMeters,  bool radioEnabled, @JsonKey(fromJson: GameMode.fromJson, toJson: _modeToJson)  GameMode gameMode,  int startChaserCount,  WantedSettings? wanted)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GameSettingsResponse() when $default != null:
return $default(_that.roundDurationMinutes,_that.locationRevealIntervalMinutes,_that.policeWaitMinutes,_that.maxParticipants,_that.gameStartTime,_that.isEventGame,_that.shrinkFinalRadiusInMeters,_that.radioEnabled,_that.gameMode,_that.startChaserCount,_that.wanted);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int roundDurationMinutes,  int locationRevealIntervalMinutes,  int policeWaitMinutes,  int maxParticipants,  String? gameStartTime,  bool isEventGame,  int? shrinkFinalRadiusInMeters,  bool radioEnabled, @JsonKey(fromJson: GameMode.fromJson, toJson: _modeToJson)  GameMode gameMode,  int startChaserCount,  WantedSettings? wanted)  $default,) {final _that = this;
switch (_that) {
case _GameSettingsResponse():
return $default(_that.roundDurationMinutes,_that.locationRevealIntervalMinutes,_that.policeWaitMinutes,_that.maxParticipants,_that.gameStartTime,_that.isEventGame,_that.shrinkFinalRadiusInMeters,_that.radioEnabled,_that.gameMode,_that.startChaserCount,_that.wanted);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int roundDurationMinutes,  int locationRevealIntervalMinutes,  int policeWaitMinutes,  int maxParticipants,  String? gameStartTime,  bool isEventGame,  int? shrinkFinalRadiusInMeters,  bool radioEnabled, @JsonKey(fromJson: GameMode.fromJson, toJson: _modeToJson)  GameMode gameMode,  int startChaserCount,  WantedSettings? wanted)?  $default,) {final _that = this;
switch (_that) {
case _GameSettingsResponse() when $default != null:
return $default(_that.roundDurationMinutes,_that.locationRevealIntervalMinutes,_that.policeWaitMinutes,_that.maxParticipants,_that.gameStartTime,_that.isEventGame,_that.shrinkFinalRadiusInMeters,_that.radioEnabled,_that.gameMode,_that.startChaserCount,_that.wanted);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GameSettingsResponse implements GameSettingsResponse {
  const _GameSettingsResponse({required this.roundDurationMinutes, required this.locationRevealIntervalMinutes, required this.policeWaitMinutes, required this.maxParticipants, this.gameStartTime, this.isEventGame = false, this.shrinkFinalRadiusInMeters, this.radioEnabled = false, @JsonKey(fromJson: GameMode.fromJson, toJson: _modeToJson) this.gameMode = GameMode.copsAndRobbers, this.startChaserCount = 1, this.wanted});
  factory _GameSettingsResponse.fromJson(Map<String, dynamic> json) => _$GameSettingsResponseFromJson(json);

/// 라운드 시간 (분)
@override final  int roundDurationMinutes;
/// 위치 공개 주기 (분)
@override final  int locationRevealIntervalMinutes;
/// 경찰 대기 시간 (분)
@override final  int policeWaitMinutes;
/// 최대 참가자 수
@override final  int maxParticipants;
/// 게임 시작 시각 (ISO 8601, IN_PROGRESS 상태일 때만 non-null)
///
/// v2.7.0부터 `+09:00` timezone suffix 포함. 소비 시 `IsoTimestampParser`
/// 또는 `DateTime.parse(...).toLocal()`로 단말 local 시간 정규화.
@override final  String? gameStartTime;
/// 이벤트 게임 여부 (백엔드 신규 필드, 미포함 시 false) — 콜드 재진입 복원용
@override@JsonKey() final  bool isEventGame;
/// 구역 축소 최종 반경(m). null이면 꺼짐 (#668, BE v3.1.0)
@override final  int? shrinkFinalRadiusInMeters;
/// 방장이 무전을 켰는지. 키가 없는 응답(구버전 서버·예전 방)은 꺼짐 (#723)
@override@JsonKey() final  bool radioEnabled;
/// 게임 모드. 키가 없는 구버전 응답은 경찰과 도둑, 모르는 값은 unknown
@override@JsonKey(fromJson: GameMode.fromJson, toJson: _modeToJson) final  GameMode gameMode;
/// 시작 좀비 수. 키가 없는 응답은 1
@override@JsonKey() final  int startChaserCount;
/// 현상수배 설정. 다른 모드와 구버전 응답은 null
@override final  WantedSettings? wanted;

/// Create a copy of GameSettingsResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GameSettingsResponseCopyWith<_GameSettingsResponse> get copyWith => __$GameSettingsResponseCopyWithImpl<_GameSettingsResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GameSettingsResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GameSettingsResponse&&(identical(other.roundDurationMinutes, roundDurationMinutes) || other.roundDurationMinutes == roundDurationMinutes)&&(identical(other.locationRevealIntervalMinutes, locationRevealIntervalMinutes) || other.locationRevealIntervalMinutes == locationRevealIntervalMinutes)&&(identical(other.policeWaitMinutes, policeWaitMinutes) || other.policeWaitMinutes == policeWaitMinutes)&&(identical(other.maxParticipants, maxParticipants) || other.maxParticipants == maxParticipants)&&(identical(other.gameStartTime, gameStartTime) || other.gameStartTime == gameStartTime)&&(identical(other.isEventGame, isEventGame) || other.isEventGame == isEventGame)&&(identical(other.shrinkFinalRadiusInMeters, shrinkFinalRadiusInMeters) || other.shrinkFinalRadiusInMeters == shrinkFinalRadiusInMeters)&&(identical(other.radioEnabled, radioEnabled) || other.radioEnabled == radioEnabled)&&(identical(other.gameMode, gameMode) || other.gameMode == gameMode)&&(identical(other.startChaserCount, startChaserCount) || other.startChaserCount == startChaserCount)&&(identical(other.wanted, wanted) || other.wanted == wanted));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,roundDurationMinutes,locationRevealIntervalMinutes,policeWaitMinutes,maxParticipants,gameStartTime,isEventGame,shrinkFinalRadiusInMeters,radioEnabled,gameMode,startChaserCount,wanted);
}

@override
String toString() {
    return 'GameSettingsResponse(roundDurationMinutes: $roundDurationMinutes, locationRevealIntervalMinutes: $locationRevealIntervalMinutes, policeWaitMinutes: $policeWaitMinutes, maxParticipants: $maxParticipants, gameStartTime: $gameStartTime, isEventGame: $isEventGame, shrinkFinalRadiusInMeters: $shrinkFinalRadiusInMeters, radioEnabled: $radioEnabled, gameMode: $gameMode, startChaserCount: $startChaserCount, wanted: $wanted)';
}


}

/// @nodoc
abstract mixin class _$GameSettingsResponseCopyWith<$Res> implements $GameSettingsResponseCopyWith<$Res> {
  factory _$GameSettingsResponseCopyWith(_GameSettingsResponse value, $Res Function(_GameSettingsResponse) _then) = __$GameSettingsResponseCopyWithImpl;
@override @useResult
$Res call({
 int roundDurationMinutes, int locationRevealIntervalMinutes, int policeWaitMinutes, int maxParticipants, String? gameStartTime, bool isEventGame, int? shrinkFinalRadiusInMeters, bool radioEnabled,@JsonKey(fromJson: GameMode.fromJson, toJson: _modeToJson) GameMode gameMode, int startChaserCount, WantedSettings? wanted
});


@override $WantedSettingsCopyWith<$Res>? get wanted;

}
/// @nodoc
class __$GameSettingsResponseCopyWithImpl<$Res>
    implements _$GameSettingsResponseCopyWith<$Res> {
  __$GameSettingsResponseCopyWithImpl(this._self, this._then);

  final _GameSettingsResponse _self;
  final $Res Function(_GameSettingsResponse) _then;

/// Create a copy of GameSettingsResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? roundDurationMinutes = null,Object? locationRevealIntervalMinutes = null,Object? policeWaitMinutes = null,Object? maxParticipants = null,Object? gameStartTime = freezed,Object? isEventGame = null,Object? shrinkFinalRadiusInMeters = freezed,Object? radioEnabled = null,Object? gameMode = null,Object? startChaserCount = null,Object? wanted = freezed,}) {
  return _then(_GameSettingsResponse(
roundDurationMinutes: null == roundDurationMinutes ? _self.roundDurationMinutes : roundDurationMinutes // ignore: cast_nullable_to_non_nullable
as int,locationRevealIntervalMinutes: null == locationRevealIntervalMinutes ? _self.locationRevealIntervalMinutes : locationRevealIntervalMinutes // ignore: cast_nullable_to_non_nullable
as int,policeWaitMinutes: null == policeWaitMinutes ? _self.policeWaitMinutes : policeWaitMinutes // ignore: cast_nullable_to_non_nullable
as int,maxParticipants: null == maxParticipants ? _self.maxParticipants : maxParticipants // ignore: cast_nullable_to_non_nullable
as int,gameStartTime: freezed == gameStartTime ? _self.gameStartTime : gameStartTime // ignore: cast_nullable_to_non_nullable
as String?,isEventGame: null == isEventGame ? _self.isEventGame : isEventGame // ignore: cast_nullable_to_non_nullable
as bool,shrinkFinalRadiusInMeters: freezed == shrinkFinalRadiusInMeters ? _self.shrinkFinalRadiusInMeters : shrinkFinalRadiusInMeters // ignore: cast_nullable_to_non_nullable
as int?,radioEnabled: null == radioEnabled ? _self.radioEnabled : radioEnabled // ignore: cast_nullable_to_non_nullable
as bool,gameMode: null == gameMode ? _self.gameMode : gameMode // ignore: cast_nullable_to_non_nullable
as GameMode,startChaserCount: null == startChaserCount ? _self.startChaserCount : startChaserCount // ignore: cast_nullable_to_non_nullable
as int,wanted: freezed == wanted ? _self.wanted : wanted // ignore: cast_nullable_to_non_nullable
as WantedSettings?,
  ));
}

/// Create a copy of GameSettingsResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WantedSettingsCopyWith<$Res>? get wanted {
    if (_self.wanted == null) {
    return null;
  }

  return $WantedSettingsCopyWith<$Res>(_self.wanted!, (value) {
    return _then(_self.copyWith(wanted: value));
  });
}
}

// dart format on
