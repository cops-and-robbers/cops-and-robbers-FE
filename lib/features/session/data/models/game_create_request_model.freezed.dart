// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'game_create_request_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GameCreateRequestModel {

/// 게임 모드 (최상위 키, 서버 값 COPS_AND_ROBBERS / TAG)
@JsonKey(fromJson: GameMode.fromJson, toJson: gameModeToJson) GameMode get gameMode;/// 영역 설정 (areaType + circle/polygon)
 GameAreaRequestModel get area;/// 게임 규칙 설정
 GameSettingsRequestModel get settings;/// 이 앱이 현상수배를 지원한다는 표시 — 서버가 구버전 앱을 거르는 데 쓴다
 bool get supportsWanted;
/// Create a copy of GameCreateRequestModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GameCreateRequestModelCopyWith<GameCreateRequestModel> get copyWith => _$GameCreateRequestModelCopyWithImpl<GameCreateRequestModel>(this as GameCreateRequestModel, _$identity);

  /// Serializes this GameCreateRequestModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as GameCreateRequestModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GameCreateRequestModel&&(identical(other.gameMode, _this.gameMode) || other.gameMode == _this.gameMode)&&(identical(other.area, _this.area) || other.area == _this.area)&&(identical(other.settings, _this.settings) || other.settings == _this.settings)&&(identical(other.supportsWanted, _this.supportsWanted) || other.supportsWanted == _this.supportsWanted));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as GameCreateRequestModel;
  return Object.hash(runtimeType,_this.gameMode,_this.area,_this.settings,_this.supportsWanted);
}

@override
String toString() {
  final _this = this as GameCreateRequestModel;
  return 'GameCreateRequestModel(gameMode: ${_this.gameMode}, area: ${_this.area}, settings: ${_this.settings}, supportsWanted: ${_this.supportsWanted})';
}


}

/// @nodoc
abstract mixin class $GameCreateRequestModelCopyWith<$Res>  {
  factory $GameCreateRequestModelCopyWith(GameCreateRequestModel value, $Res Function(GameCreateRequestModel) _then) = _$GameCreateRequestModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: GameMode.fromJson, toJson: gameModeToJson) GameMode gameMode, GameAreaRequestModel area, GameSettingsRequestModel settings, bool supportsWanted
});


$GameAreaRequestModelCopyWith<$Res> get area;$GameSettingsRequestModelCopyWith<$Res> get settings;

}
/// @nodoc
class _$GameCreateRequestModelCopyWithImpl<$Res>
    implements $GameCreateRequestModelCopyWith<$Res> {
  _$GameCreateRequestModelCopyWithImpl(this._self, this._then);

  final GameCreateRequestModel _self;
  final $Res Function(GameCreateRequestModel) _then;

/// Create a copy of GameCreateRequestModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? gameMode = null,Object? area = null,Object? settings = null,Object? supportsWanted = null,}) {
  return _then(GameCreateRequestModel(
gameMode: null == gameMode ? _self.gameMode : gameMode // ignore: cast_nullable_to_non_nullable
as GameMode,area: null == area ? _self.area : area // ignore: cast_nullable_to_non_nullable
as GameAreaRequestModel,settings: null == settings ? _self.settings : settings // ignore: cast_nullable_to_non_nullable
as GameSettingsRequestModel,supportsWanted: null == supportsWanted ? _self.supportsWanted : supportsWanted // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of GameCreateRequestModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GameAreaRequestModelCopyWith<$Res> get area {
  
  return $GameAreaRequestModelCopyWith<$Res>(_self.area, (value) {
    return _then(_self.copyWith(area: value));
  });
}/// Create a copy of GameCreateRequestModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GameSettingsRequestModelCopyWith<$Res> get settings {
  
  return $GameSettingsRequestModelCopyWith<$Res>(_self.settings, (value) {
    return _then(_self.copyWith(settings: value));
  });
}
}


/// Adds pattern-matching-related methods to [GameCreateRequestModel].
extension GameCreateRequestModelPatterns on GameCreateRequestModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GameCreateRequestModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GameCreateRequestModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GameCreateRequestModel value)  $default,){
final _that = this;
switch (_that) {
case _GameCreateRequestModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GameCreateRequestModel value)?  $default,){
final _that = this;
switch (_that) {
case _GameCreateRequestModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: GameMode.fromJson, toJson: gameModeToJson)  GameMode gameMode,  GameAreaRequestModel area,  GameSettingsRequestModel settings,  bool supportsWanted)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GameCreateRequestModel() when $default != null:
return $default(_that.gameMode,_that.area,_that.settings,_that.supportsWanted);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: GameMode.fromJson, toJson: gameModeToJson)  GameMode gameMode,  GameAreaRequestModel area,  GameSettingsRequestModel settings,  bool supportsWanted)  $default,) {final _that = this;
switch (_that) {
case _GameCreateRequestModel():
return $default(_that.gameMode,_that.area,_that.settings,_that.supportsWanted);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: GameMode.fromJson, toJson: gameModeToJson)  GameMode gameMode,  GameAreaRequestModel area,  GameSettingsRequestModel settings,  bool supportsWanted)?  $default,) {final _that = this;
switch (_that) {
case _GameCreateRequestModel() when $default != null:
return $default(_that.gameMode,_that.area,_that.settings,_that.supportsWanted);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GameCreateRequestModel implements GameCreateRequestModel {
  const _GameCreateRequestModel({@JsonKey(fromJson: GameMode.fromJson, toJson: gameModeToJson) required this.gameMode, required this.area, required this.settings, this.supportsWanted = true});
  factory _GameCreateRequestModel.fromJson(Map<String, dynamic> json) => _$GameCreateRequestModelFromJson(json);

/// 게임 모드 (최상위 키, 서버 값 COPS_AND_ROBBERS / TAG)
@override@JsonKey(fromJson: GameMode.fromJson, toJson: gameModeToJson) final  GameMode gameMode;
/// 영역 설정 (areaType + circle/polygon)
@override final  GameAreaRequestModel area;
/// 게임 규칙 설정
@override final  GameSettingsRequestModel settings;
/// 이 앱이 현상수배를 지원한다는 표시 — 서버가 구버전 앱을 거르는 데 쓴다
@override@JsonKey() final  bool supportsWanted;

/// Create a copy of GameCreateRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GameCreateRequestModelCopyWith<_GameCreateRequestModel> get copyWith => __$GameCreateRequestModelCopyWithImpl<_GameCreateRequestModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GameCreateRequestModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GameCreateRequestModel&&(identical(other.gameMode, gameMode) || other.gameMode == gameMode)&&(identical(other.area, area) || other.area == area)&&(identical(other.settings, settings) || other.settings == settings)&&(identical(other.supportsWanted, supportsWanted) || other.supportsWanted == supportsWanted));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,gameMode,area,settings,supportsWanted);
}

@override
String toString() {
    return 'GameCreateRequestModel(gameMode: $gameMode, area: $area, settings: $settings, supportsWanted: $supportsWanted)';
}


}

/// @nodoc
abstract mixin class _$GameCreateRequestModelCopyWith<$Res> implements $GameCreateRequestModelCopyWith<$Res> {
  factory _$GameCreateRequestModelCopyWith(_GameCreateRequestModel value, $Res Function(_GameCreateRequestModel) _then) = __$GameCreateRequestModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: GameMode.fromJson, toJson: gameModeToJson) GameMode gameMode, GameAreaRequestModel area, GameSettingsRequestModel settings, bool supportsWanted
});


@override $GameAreaRequestModelCopyWith<$Res> get area;@override $GameSettingsRequestModelCopyWith<$Res> get settings;

}
/// @nodoc
class __$GameCreateRequestModelCopyWithImpl<$Res>
    implements _$GameCreateRequestModelCopyWith<$Res> {
  __$GameCreateRequestModelCopyWithImpl(this._self, this._then);

  final _GameCreateRequestModel _self;
  final $Res Function(_GameCreateRequestModel) _then;

/// Create a copy of GameCreateRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? gameMode = null,Object? area = null,Object? settings = null,Object? supportsWanted = null,}) {
  return _then(_GameCreateRequestModel(
gameMode: null == gameMode ? _self.gameMode : gameMode // ignore: cast_nullable_to_non_nullable
as GameMode,area: null == area ? _self.area : area // ignore: cast_nullable_to_non_nullable
as GameAreaRequestModel,settings: null == settings ? _self.settings : settings // ignore: cast_nullable_to_non_nullable
as GameSettingsRequestModel,supportsWanted: null == supportsWanted ? _self.supportsWanted : supportsWanted // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of GameCreateRequestModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GameAreaRequestModelCopyWith<$Res> get area {
  
  return $GameAreaRequestModelCopyWith<$Res>(_self.area, (value) {
    return _then(_self.copyWith(area: value));
  });
}/// Create a copy of GameCreateRequestModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GameSettingsRequestModelCopyWith<$Res> get settings {
  
  return $GameSettingsRequestModelCopyWith<$Res>(_self.settings, (value) {
    return _then(_self.copyWith(settings: value));
  });
}
}


/// @nodoc
mixin _$GameAreaRequestModel {

 GameAreaType get areaType;@JsonKey(includeIfNull: false) CircleAreaRequestModel? get circle;@JsonKey(includeIfNull: false) PolygonAreaRequestModel? get polygon;
/// Create a copy of GameAreaRequestModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GameAreaRequestModelCopyWith<GameAreaRequestModel> get copyWith => _$GameAreaRequestModelCopyWithImpl<GameAreaRequestModel>(this as GameAreaRequestModel, _$identity);

  /// Serializes this GameAreaRequestModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as GameAreaRequestModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GameAreaRequestModel&&(identical(other.areaType, _this.areaType) || other.areaType == _this.areaType)&&(identical(other.circle, _this.circle) || other.circle == _this.circle)&&(identical(other.polygon, _this.polygon) || other.polygon == _this.polygon));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as GameAreaRequestModel;
  return Object.hash(runtimeType,_this.areaType,_this.circle,_this.polygon);
}

@override
String toString() {
  final _this = this as GameAreaRequestModel;
  return 'GameAreaRequestModel(areaType: ${_this.areaType}, circle: ${_this.circle}, polygon: ${_this.polygon})';
}


}

/// @nodoc
abstract mixin class $GameAreaRequestModelCopyWith<$Res>  {
  factory $GameAreaRequestModelCopyWith(GameAreaRequestModel value, $Res Function(GameAreaRequestModel) _then) = _$GameAreaRequestModelCopyWithImpl;
@useResult
$Res call({
 GameAreaType areaType,@JsonKey(includeIfNull: false) CircleAreaRequestModel? circle,@JsonKey(includeIfNull: false) PolygonAreaRequestModel? polygon
});


$CircleAreaRequestModelCopyWith<$Res>? get circle;$PolygonAreaRequestModelCopyWith<$Res>? get polygon;

}
/// @nodoc
class _$GameAreaRequestModelCopyWithImpl<$Res>
    implements $GameAreaRequestModelCopyWith<$Res> {
  _$GameAreaRequestModelCopyWithImpl(this._self, this._then);

  final GameAreaRequestModel _self;
  final $Res Function(GameAreaRequestModel) _then;

/// Create a copy of GameAreaRequestModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? areaType = null,Object? circle = freezed,Object? polygon = freezed,}) {
  return _then(GameAreaRequestModel(
areaType: null == areaType ? _self.areaType : areaType // ignore: cast_nullable_to_non_nullable
as GameAreaType,circle: freezed == circle ? _self.circle : circle // ignore: cast_nullable_to_non_nullable
as CircleAreaRequestModel?,polygon: freezed == polygon ? _self.polygon : polygon // ignore: cast_nullable_to_non_nullable
as PolygonAreaRequestModel?,
  ));
}
/// Create a copy of GameAreaRequestModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CircleAreaRequestModelCopyWith<$Res>? get circle {
    if (_self.circle == null) {
    return null;
  }

  return $CircleAreaRequestModelCopyWith<$Res>(_self.circle!, (value) {
    return _then(_self.copyWith(circle: value));
  });
}/// Create a copy of GameAreaRequestModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PolygonAreaRequestModelCopyWith<$Res>? get polygon {
    if (_self.polygon == null) {
    return null;
  }

  return $PolygonAreaRequestModelCopyWith<$Res>(_self.polygon!, (value) {
    return _then(_self.copyWith(polygon: value));
  });
}
}


/// Adds pattern-matching-related methods to [GameAreaRequestModel].
extension GameAreaRequestModelPatterns on GameAreaRequestModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GameAreaRequestModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GameAreaRequestModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GameAreaRequestModel value)  $default,){
final _that = this;
switch (_that) {
case _GameAreaRequestModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GameAreaRequestModel value)?  $default,){
final _that = this;
switch (_that) {
case _GameAreaRequestModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( GameAreaType areaType, @JsonKey(includeIfNull: false)  CircleAreaRequestModel? circle, @JsonKey(includeIfNull: false)  PolygonAreaRequestModel? polygon)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GameAreaRequestModel() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( GameAreaType areaType, @JsonKey(includeIfNull: false)  CircleAreaRequestModel? circle, @JsonKey(includeIfNull: false)  PolygonAreaRequestModel? polygon)  $default,) {final _that = this;
switch (_that) {
case _GameAreaRequestModel():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( GameAreaType areaType, @JsonKey(includeIfNull: false)  CircleAreaRequestModel? circle, @JsonKey(includeIfNull: false)  PolygonAreaRequestModel? polygon)?  $default,) {final _that = this;
switch (_that) {
case _GameAreaRequestModel() when $default != null:
return $default(_that.areaType,_that.circle,_that.polygon);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GameAreaRequestModel implements GameAreaRequestModel {
  const _GameAreaRequestModel({required this.areaType, @JsonKey(includeIfNull: false) this.circle, @JsonKey(includeIfNull: false) this.polygon});
  factory _GameAreaRequestModel.fromJson(Map<String, dynamic> json) => _$GameAreaRequestModelFromJson(json);

@override final  GameAreaType areaType;
@override@JsonKey(includeIfNull: false) final  CircleAreaRequestModel? circle;
@override@JsonKey(includeIfNull: false) final  PolygonAreaRequestModel? polygon;

/// Create a copy of GameAreaRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GameAreaRequestModelCopyWith<_GameAreaRequestModel> get copyWith => __$GameAreaRequestModelCopyWithImpl<_GameAreaRequestModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GameAreaRequestModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GameAreaRequestModel&&(identical(other.areaType, areaType) || other.areaType == areaType)&&(identical(other.circle, circle) || other.circle == circle)&&(identical(other.polygon, polygon) || other.polygon == polygon));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,areaType,circle,polygon);
}

@override
String toString() {
    return 'GameAreaRequestModel(areaType: $areaType, circle: $circle, polygon: $polygon)';
}


}

/// @nodoc
abstract mixin class _$GameAreaRequestModelCopyWith<$Res> implements $GameAreaRequestModelCopyWith<$Res> {
  factory _$GameAreaRequestModelCopyWith(_GameAreaRequestModel value, $Res Function(_GameAreaRequestModel) _then) = __$GameAreaRequestModelCopyWithImpl;
@override @useResult
$Res call({
 GameAreaType areaType,@JsonKey(includeIfNull: false) CircleAreaRequestModel? circle,@JsonKey(includeIfNull: false) PolygonAreaRequestModel? polygon
});


@override $CircleAreaRequestModelCopyWith<$Res>? get circle;@override $PolygonAreaRequestModelCopyWith<$Res>? get polygon;

}
/// @nodoc
class __$GameAreaRequestModelCopyWithImpl<$Res>
    implements _$GameAreaRequestModelCopyWith<$Res> {
  __$GameAreaRequestModelCopyWithImpl(this._self, this._then);

  final _GameAreaRequestModel _self;
  final $Res Function(_GameAreaRequestModel) _then;

/// Create a copy of GameAreaRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? areaType = null,Object? circle = freezed,Object? polygon = freezed,}) {
  return _then(_GameAreaRequestModel(
areaType: null == areaType ? _self.areaType : areaType // ignore: cast_nullable_to_non_nullable
as GameAreaType,circle: freezed == circle ? _self.circle : circle // ignore: cast_nullable_to_non_nullable
as CircleAreaRequestModel?,polygon: freezed == polygon ? _self.polygon : polygon // ignore: cast_nullable_to_non_nullable
as PolygonAreaRequestModel?,
  ));
}

/// Create a copy of GameAreaRequestModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CircleAreaRequestModelCopyWith<$Res>? get circle {
    if (_self.circle == null) {
    return null;
  }

  return $CircleAreaRequestModelCopyWith<$Res>(_self.circle!, (value) {
    return _then(_self.copyWith(circle: value));
  });
}/// Create a copy of GameAreaRequestModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PolygonAreaRequestModelCopyWith<$Res>? get polygon {
    if (_self.polygon == null) {
    return null;
  }

  return $PolygonAreaRequestModelCopyWith<$Res>(_self.polygon!, (value) {
    return _then(_self.copyWith(polygon: value));
  });
}
}


/// @nodoc
mixin _$CircleAreaRequestModel {

/// 플레이그라운드 중심 좌표
 CoordinatesRequestModel get playgroundCenter;/// 플레이그라운드 반경 (미터, 최소 10m, 정수)
 int get playgroundRadiusInMeters;/// 감옥 중심 좌표
@JsonKey(includeIfNull: false) CoordinatesRequestModel? get jailCenter;/// 감옥 반경 (미터, 최소 5m, 정수)
@JsonKey(includeIfNull: false) int? get jailRadiusInMeters;
/// Create a copy of CircleAreaRequestModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CircleAreaRequestModelCopyWith<CircleAreaRequestModel> get copyWith => _$CircleAreaRequestModelCopyWithImpl<CircleAreaRequestModel>(this as CircleAreaRequestModel, _$identity);

  /// Serializes this CircleAreaRequestModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CircleAreaRequestModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CircleAreaRequestModel&&(identical(other.playgroundCenter, _this.playgroundCenter) || other.playgroundCenter == _this.playgroundCenter)&&(identical(other.playgroundRadiusInMeters, _this.playgroundRadiusInMeters) || other.playgroundRadiusInMeters == _this.playgroundRadiusInMeters)&&(identical(other.jailCenter, _this.jailCenter) || other.jailCenter == _this.jailCenter)&&(identical(other.jailRadiusInMeters, _this.jailRadiusInMeters) || other.jailRadiusInMeters == _this.jailRadiusInMeters));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CircleAreaRequestModel;
  return Object.hash(runtimeType,_this.playgroundCenter,_this.playgroundRadiusInMeters,_this.jailCenter,_this.jailRadiusInMeters);
}

@override
String toString() {
  final _this = this as CircleAreaRequestModel;
  return 'CircleAreaRequestModel(playgroundCenter: ${_this.playgroundCenter}, playgroundRadiusInMeters: ${_this.playgroundRadiusInMeters}, jailCenter: ${_this.jailCenter}, jailRadiusInMeters: ${_this.jailRadiusInMeters})';
}


}

/// @nodoc
abstract mixin class $CircleAreaRequestModelCopyWith<$Res>  {
  factory $CircleAreaRequestModelCopyWith(CircleAreaRequestModel value, $Res Function(CircleAreaRequestModel) _then) = _$CircleAreaRequestModelCopyWithImpl;
@useResult
$Res call({
 CoordinatesRequestModel playgroundCenter, int playgroundRadiusInMeters,@JsonKey(includeIfNull: false) CoordinatesRequestModel? jailCenter,@JsonKey(includeIfNull: false) int? jailRadiusInMeters
});


$CoordinatesRequestModelCopyWith<$Res> get playgroundCenter;$CoordinatesRequestModelCopyWith<$Res>? get jailCenter;

}
/// @nodoc
class _$CircleAreaRequestModelCopyWithImpl<$Res>
    implements $CircleAreaRequestModelCopyWith<$Res> {
  _$CircleAreaRequestModelCopyWithImpl(this._self, this._then);

  final CircleAreaRequestModel _self;
  final $Res Function(CircleAreaRequestModel) _then;

/// Create a copy of CircleAreaRequestModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? playgroundCenter = null,Object? playgroundRadiusInMeters = null,Object? jailCenter = freezed,Object? jailRadiusInMeters = freezed,}) {
  return _then(CircleAreaRequestModel(
playgroundCenter: null == playgroundCenter ? _self.playgroundCenter : playgroundCenter // ignore: cast_nullable_to_non_nullable
as CoordinatesRequestModel,playgroundRadiusInMeters: null == playgroundRadiusInMeters ? _self.playgroundRadiusInMeters : playgroundRadiusInMeters // ignore: cast_nullable_to_non_nullable
as int,jailCenter: freezed == jailCenter ? _self.jailCenter : jailCenter // ignore: cast_nullable_to_non_nullable
as CoordinatesRequestModel?,jailRadiusInMeters: freezed == jailRadiusInMeters ? _self.jailRadiusInMeters : jailRadiusInMeters // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
/// Create a copy of CircleAreaRequestModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CoordinatesRequestModelCopyWith<$Res> get playgroundCenter {
  
  return $CoordinatesRequestModelCopyWith<$Res>(_self.playgroundCenter, (value) {
    return _then(_self.copyWith(playgroundCenter: value));
  });
}/// Create a copy of CircleAreaRequestModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CoordinatesRequestModelCopyWith<$Res>? get jailCenter {
    if (_self.jailCenter == null) {
    return null;
  }

  return $CoordinatesRequestModelCopyWith<$Res>(_self.jailCenter!, (value) {
    return _then(_self.copyWith(jailCenter: value));
  });
}
}


/// Adds pattern-matching-related methods to [CircleAreaRequestModel].
extension CircleAreaRequestModelPatterns on CircleAreaRequestModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CircleAreaRequestModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CircleAreaRequestModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CircleAreaRequestModel value)  $default,){
final _that = this;
switch (_that) {
case _CircleAreaRequestModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CircleAreaRequestModel value)?  $default,){
final _that = this;
switch (_that) {
case _CircleAreaRequestModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CoordinatesRequestModel playgroundCenter,  int playgroundRadiusInMeters, @JsonKey(includeIfNull: false)  CoordinatesRequestModel? jailCenter, @JsonKey(includeIfNull: false)  int? jailRadiusInMeters)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CircleAreaRequestModel() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CoordinatesRequestModel playgroundCenter,  int playgroundRadiusInMeters, @JsonKey(includeIfNull: false)  CoordinatesRequestModel? jailCenter, @JsonKey(includeIfNull: false)  int? jailRadiusInMeters)  $default,) {final _that = this;
switch (_that) {
case _CircleAreaRequestModel():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CoordinatesRequestModel playgroundCenter,  int playgroundRadiusInMeters, @JsonKey(includeIfNull: false)  CoordinatesRequestModel? jailCenter, @JsonKey(includeIfNull: false)  int? jailRadiusInMeters)?  $default,) {final _that = this;
switch (_that) {
case _CircleAreaRequestModel() when $default != null:
return $default(_that.playgroundCenter,_that.playgroundRadiusInMeters,_that.jailCenter,_that.jailRadiusInMeters);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CircleAreaRequestModel implements CircleAreaRequestModel {
  const _CircleAreaRequestModel({required this.playgroundCenter, required this.playgroundRadiusInMeters, @JsonKey(includeIfNull: false) this.jailCenter, @JsonKey(includeIfNull: false) this.jailRadiusInMeters});
  factory _CircleAreaRequestModel.fromJson(Map<String, dynamic> json) => _$CircleAreaRequestModelFromJson(json);

/// 플레이그라운드 중심 좌표
@override final  CoordinatesRequestModel playgroundCenter;
/// 플레이그라운드 반경 (미터, 최소 10m, 정수)
@override final  int playgroundRadiusInMeters;
/// 감옥 중심 좌표
@override@JsonKey(includeIfNull: false) final  CoordinatesRequestModel? jailCenter;
/// 감옥 반경 (미터, 최소 5m, 정수)
@override@JsonKey(includeIfNull: false) final  int? jailRadiusInMeters;

/// Create a copy of CircleAreaRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CircleAreaRequestModelCopyWith<_CircleAreaRequestModel> get copyWith => __$CircleAreaRequestModelCopyWithImpl<_CircleAreaRequestModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CircleAreaRequestModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CircleAreaRequestModel&&(identical(other.playgroundCenter, playgroundCenter) || other.playgroundCenter == playgroundCenter)&&(identical(other.playgroundRadiusInMeters, playgroundRadiusInMeters) || other.playgroundRadiusInMeters == playgroundRadiusInMeters)&&(identical(other.jailCenter, jailCenter) || other.jailCenter == jailCenter)&&(identical(other.jailRadiusInMeters, jailRadiusInMeters) || other.jailRadiusInMeters == jailRadiusInMeters));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,playgroundCenter,playgroundRadiusInMeters,jailCenter,jailRadiusInMeters);
}

@override
String toString() {
    return 'CircleAreaRequestModel(playgroundCenter: $playgroundCenter, playgroundRadiusInMeters: $playgroundRadiusInMeters, jailCenter: $jailCenter, jailRadiusInMeters: $jailRadiusInMeters)';
}


}

/// @nodoc
abstract mixin class _$CircleAreaRequestModelCopyWith<$Res> implements $CircleAreaRequestModelCopyWith<$Res> {
  factory _$CircleAreaRequestModelCopyWith(_CircleAreaRequestModel value, $Res Function(_CircleAreaRequestModel) _then) = __$CircleAreaRequestModelCopyWithImpl;
@override @useResult
$Res call({
 CoordinatesRequestModel playgroundCenter, int playgroundRadiusInMeters,@JsonKey(includeIfNull: false) CoordinatesRequestModel? jailCenter,@JsonKey(includeIfNull: false) int? jailRadiusInMeters
});


@override $CoordinatesRequestModelCopyWith<$Res> get playgroundCenter;@override $CoordinatesRequestModelCopyWith<$Res>? get jailCenter;

}
/// @nodoc
class __$CircleAreaRequestModelCopyWithImpl<$Res>
    implements _$CircleAreaRequestModelCopyWith<$Res> {
  __$CircleAreaRequestModelCopyWithImpl(this._self, this._then);

  final _CircleAreaRequestModel _self;
  final $Res Function(_CircleAreaRequestModel) _then;

/// Create a copy of CircleAreaRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? playgroundCenter = null,Object? playgroundRadiusInMeters = null,Object? jailCenter = freezed,Object? jailRadiusInMeters = freezed,}) {
  return _then(_CircleAreaRequestModel(
playgroundCenter: null == playgroundCenter ? _self.playgroundCenter : playgroundCenter // ignore: cast_nullable_to_non_nullable
as CoordinatesRequestModel,playgroundRadiusInMeters: null == playgroundRadiusInMeters ? _self.playgroundRadiusInMeters : playgroundRadiusInMeters // ignore: cast_nullable_to_non_nullable
as int,jailCenter: freezed == jailCenter ? _self.jailCenter : jailCenter // ignore: cast_nullable_to_non_nullable
as CoordinatesRequestModel?,jailRadiusInMeters: freezed == jailRadiusInMeters ? _self.jailRadiusInMeters : jailRadiusInMeters // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

/// Create a copy of CircleAreaRequestModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CoordinatesRequestModelCopyWith<$Res> get playgroundCenter {
  
  return $CoordinatesRequestModelCopyWith<$Res>(_self.playgroundCenter, (value) {
    return _then(_self.copyWith(playgroundCenter: value));
  });
}/// Create a copy of CircleAreaRequestModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CoordinatesRequestModelCopyWith<$Res>? get jailCenter {
    if (_self.jailCenter == null) {
    return null;
  }

  return $CoordinatesRequestModelCopyWith<$Res>(_self.jailCenter!, (value) {
    return _then(_self.copyWith(jailCenter: value));
  });
}
}


/// @nodoc
mixin _$PolygonAreaRequestModel {

/// 플레이그라운드 꼭짓점 좌표 목록
 List<CoordinatesRequestModel> get playgroundPolygon;/// 감옥 꼭짓점 좌표 목록
@JsonKey(includeIfNull: false) List<CoordinatesRequestModel>? get jailPolygon;
/// Create a copy of PolygonAreaRequestModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PolygonAreaRequestModelCopyWith<PolygonAreaRequestModel> get copyWith => _$PolygonAreaRequestModelCopyWithImpl<PolygonAreaRequestModel>(this as PolygonAreaRequestModel, _$identity);

  /// Serializes this PolygonAreaRequestModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PolygonAreaRequestModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PolygonAreaRequestModel&&const DeepCollectionEquality().equals(other.playgroundPolygon, _this.playgroundPolygon)&&const DeepCollectionEquality().equals(other.jailPolygon, _this.jailPolygon));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PolygonAreaRequestModel;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.playgroundPolygon),const DeepCollectionEquality().hash(_this.jailPolygon));
}

@override
String toString() {
  final _this = this as PolygonAreaRequestModel;
  return 'PolygonAreaRequestModel(playgroundPolygon: ${_this.playgroundPolygon}, jailPolygon: ${_this.jailPolygon})';
}


}

/// @nodoc
abstract mixin class $PolygonAreaRequestModelCopyWith<$Res>  {
  factory $PolygonAreaRequestModelCopyWith(PolygonAreaRequestModel value, $Res Function(PolygonAreaRequestModel) _then) = _$PolygonAreaRequestModelCopyWithImpl;
@useResult
$Res call({
 List<CoordinatesRequestModel> playgroundPolygon,@JsonKey(includeIfNull: false) List<CoordinatesRequestModel>? jailPolygon
});




}
/// @nodoc
class _$PolygonAreaRequestModelCopyWithImpl<$Res>
    implements $PolygonAreaRequestModelCopyWith<$Res> {
  _$PolygonAreaRequestModelCopyWithImpl(this._self, this._then);

  final PolygonAreaRequestModel _self;
  final $Res Function(PolygonAreaRequestModel) _then;

/// Create a copy of PolygonAreaRequestModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? playgroundPolygon = null,Object? jailPolygon = freezed,}) {
  return _then(PolygonAreaRequestModel(
playgroundPolygon: null == playgroundPolygon ? _self.playgroundPolygon : playgroundPolygon // ignore: cast_nullable_to_non_nullable
as List<CoordinatesRequestModel>,jailPolygon: freezed == jailPolygon ? _self.jailPolygon : jailPolygon // ignore: cast_nullable_to_non_nullable
as List<CoordinatesRequestModel>?,
  ));
}

}


/// Adds pattern-matching-related methods to [PolygonAreaRequestModel].
extension PolygonAreaRequestModelPatterns on PolygonAreaRequestModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PolygonAreaRequestModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PolygonAreaRequestModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PolygonAreaRequestModel value)  $default,){
final _that = this;
switch (_that) {
case _PolygonAreaRequestModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PolygonAreaRequestModel value)?  $default,){
final _that = this;
switch (_that) {
case _PolygonAreaRequestModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<CoordinatesRequestModel> playgroundPolygon, @JsonKey(includeIfNull: false)  List<CoordinatesRequestModel>? jailPolygon)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PolygonAreaRequestModel() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<CoordinatesRequestModel> playgroundPolygon, @JsonKey(includeIfNull: false)  List<CoordinatesRequestModel>? jailPolygon)  $default,) {final _that = this;
switch (_that) {
case _PolygonAreaRequestModel():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<CoordinatesRequestModel> playgroundPolygon, @JsonKey(includeIfNull: false)  List<CoordinatesRequestModel>? jailPolygon)?  $default,) {final _that = this;
switch (_that) {
case _PolygonAreaRequestModel() when $default != null:
return $default(_that.playgroundPolygon,_that.jailPolygon);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PolygonAreaRequestModel implements PolygonAreaRequestModel {
  const _PolygonAreaRequestModel({required  List<CoordinatesRequestModel> playgroundPolygon, @JsonKey(includeIfNull: false)  List<CoordinatesRequestModel>? jailPolygon}): _playgroundPolygon = playgroundPolygon,_jailPolygon = jailPolygon;
  factory _PolygonAreaRequestModel.fromJson(Map<String, dynamic> json) => _$PolygonAreaRequestModelFromJson(json);

/// 플레이그라운드 꼭짓점 좌표 목록
 final  List<CoordinatesRequestModel> _playgroundPolygon;
/// 플레이그라운드 꼭짓점 좌표 목록
@override List<CoordinatesRequestModel> get playgroundPolygon {
  if (_playgroundPolygon is EqualUnmodifiableListView) return _playgroundPolygon;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_playgroundPolygon);
}

/// 감옥 꼭짓점 좌표 목록
 final  List<CoordinatesRequestModel>? _jailPolygon;
/// 감옥 꼭짓점 좌표 목록
@override@JsonKey(includeIfNull: false) List<CoordinatesRequestModel>? get jailPolygon {
  final value = _jailPolygon;
  if (value == null) return null;
  if (_jailPolygon is EqualUnmodifiableListView) return _jailPolygon;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of PolygonAreaRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PolygonAreaRequestModelCopyWith<_PolygonAreaRequestModel> get copyWith => __$PolygonAreaRequestModelCopyWithImpl<_PolygonAreaRequestModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PolygonAreaRequestModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PolygonAreaRequestModel&&const DeepCollectionEquality().equals(other.playgroundPolygon, _playgroundPolygon)&&const DeepCollectionEquality().equals(other.jailPolygon, _jailPolygon));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_playgroundPolygon),const DeepCollectionEquality().hash(_jailPolygon));
}

@override
String toString() {
    return 'PolygonAreaRequestModel(playgroundPolygon: $playgroundPolygon, jailPolygon: $jailPolygon)';
}


}

/// @nodoc
abstract mixin class _$PolygonAreaRequestModelCopyWith<$Res> implements $PolygonAreaRequestModelCopyWith<$Res> {
  factory _$PolygonAreaRequestModelCopyWith(_PolygonAreaRequestModel value, $Res Function(_PolygonAreaRequestModel) _then) = __$PolygonAreaRequestModelCopyWithImpl;
@override @useResult
$Res call({
 List<CoordinatesRequestModel> playgroundPolygon,@JsonKey(includeIfNull: false) List<CoordinatesRequestModel>? jailPolygon
});




}
/// @nodoc
class __$PolygonAreaRequestModelCopyWithImpl<$Res>
    implements _$PolygonAreaRequestModelCopyWith<$Res> {
  __$PolygonAreaRequestModelCopyWithImpl(this._self, this._then);

  final _PolygonAreaRequestModel _self;
  final $Res Function(_PolygonAreaRequestModel) _then;

/// Create a copy of PolygonAreaRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? playgroundPolygon = null,Object? jailPolygon = freezed,}) {
  return _then(_PolygonAreaRequestModel(
playgroundPolygon: null == playgroundPolygon ? _self._playgroundPolygon : playgroundPolygon // ignore: cast_nullable_to_non_nullable
as List<CoordinatesRequestModel>,jailPolygon: freezed == jailPolygon ? _self._jailPolygon : jailPolygon // ignore: cast_nullable_to_non_nullable
as List<CoordinatesRequestModel>?,
  ));
}


}


/// @nodoc
mixin _$CoordinatesRequestModel {

/// 위도
 double get latitude;/// 경도
 double get longitude;
/// Create a copy of CoordinatesRequestModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CoordinatesRequestModelCopyWith<CoordinatesRequestModel> get copyWith => _$CoordinatesRequestModelCopyWithImpl<CoordinatesRequestModel>(this as CoordinatesRequestModel, _$identity);

  /// Serializes this CoordinatesRequestModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CoordinatesRequestModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CoordinatesRequestModel&&(identical(other.latitude, _this.latitude) || other.latitude == _this.latitude)&&(identical(other.longitude, _this.longitude) || other.longitude == _this.longitude));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CoordinatesRequestModel;
  return Object.hash(runtimeType,_this.latitude,_this.longitude);
}

@override
String toString() {
  final _this = this as CoordinatesRequestModel;
  return 'CoordinatesRequestModel(latitude: ${_this.latitude}, longitude: ${_this.longitude})';
}


}

/// @nodoc
abstract mixin class $CoordinatesRequestModelCopyWith<$Res>  {
  factory $CoordinatesRequestModelCopyWith(CoordinatesRequestModel value, $Res Function(CoordinatesRequestModel) _then) = _$CoordinatesRequestModelCopyWithImpl;
@useResult
$Res call({
 double latitude, double longitude
});




}
/// @nodoc
class _$CoordinatesRequestModelCopyWithImpl<$Res>
    implements $CoordinatesRequestModelCopyWith<$Res> {
  _$CoordinatesRequestModelCopyWithImpl(this._self, this._then);

  final CoordinatesRequestModel _self;
  final $Res Function(CoordinatesRequestModel) _then;

/// Create a copy of CoordinatesRequestModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? latitude = null,Object? longitude = null,}) {
  return _then(CoordinatesRequestModel(
latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [CoordinatesRequestModel].
extension CoordinatesRequestModelPatterns on CoordinatesRequestModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CoordinatesRequestModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CoordinatesRequestModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CoordinatesRequestModel value)  $default,){
final _that = this;
switch (_that) {
case _CoordinatesRequestModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CoordinatesRequestModel value)?  $default,){
final _that = this;
switch (_that) {
case _CoordinatesRequestModel() when $default != null:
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
case _CoordinatesRequestModel() when $default != null:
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
case _CoordinatesRequestModel():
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
case _CoordinatesRequestModel() when $default != null:
return $default(_that.latitude,_that.longitude);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CoordinatesRequestModel implements CoordinatesRequestModel {
  const _CoordinatesRequestModel({required this.latitude, required this.longitude});
  factory _CoordinatesRequestModel.fromJson(Map<String, dynamic> json) => _$CoordinatesRequestModelFromJson(json);

/// 위도
@override final  double latitude;
/// 경도
@override final  double longitude;

/// Create a copy of CoordinatesRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CoordinatesRequestModelCopyWith<_CoordinatesRequestModel> get copyWith => __$CoordinatesRequestModelCopyWithImpl<_CoordinatesRequestModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CoordinatesRequestModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CoordinatesRequestModel&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,latitude,longitude);
}

@override
String toString() {
    return 'CoordinatesRequestModel(latitude: $latitude, longitude: $longitude)';
}


}

/// @nodoc
abstract mixin class _$CoordinatesRequestModelCopyWith<$Res> implements $CoordinatesRequestModelCopyWith<$Res> {
  factory _$CoordinatesRequestModelCopyWith(_CoordinatesRequestModel value, $Res Function(_CoordinatesRequestModel) _then) = __$CoordinatesRequestModelCopyWithImpl;
@override @useResult
$Res call({
 double latitude, double longitude
});




}
/// @nodoc
class __$CoordinatesRequestModelCopyWithImpl<$Res>
    implements _$CoordinatesRequestModelCopyWith<$Res> {
  __$CoordinatesRequestModelCopyWithImpl(this._self, this._then);

  final _CoordinatesRequestModel _self;
  final $Res Function(_CoordinatesRequestModel) _then;

/// Create a copy of CoordinatesRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? latitude = null,Object? longitude = null,}) {
  return _then(_CoordinatesRequestModel(
latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$GameSettingsRequestModel {

/// 라운드 시간 (10~180분)
 int get roundDurationMinutes;/// 위치 공개 주기 (최소 1분)
 int get locationRevealIntervalMinutes;/// 경찰 대기 시간 (최소 0분). 서버 키는 `chaserWaitMinutes` (BE #254)
@JsonKey(name: 'chaserWaitMinutes') int get policeWaitMinutes;/// 최대 참여 인원 (2~50명)
 int get maxParticipants;/// 구역 축소 최종 반경(m). null이면 꺼짐 (#668)
///
/// `PUT /settings`는 값을 통째로 덮어쓰므로 null이어도 키를 빼지 않는다.
 int? get shrinkFinalRadiusInMeters;/// 무전 켬 여부 (#723). `PUT /settings`가 통째로 덮어써 항상 싣는다 —
/// 빠지면 서버가 꺼짐으로 되돌린다.
 bool get radioEnabled;/// 시작 좀비 수. 좀비 모드 방만 싣는다 — null이면 키를 보내지 않는다
@JsonKey(includeIfNull: false) int? get startChaserCount;/// 현상수배 설정. 현상수배 방만 싣는다 — null이면 키를 보내지 않는다
@JsonKey(includeIfNull: false) WantedSettings? get wanted;
/// Create a copy of GameSettingsRequestModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GameSettingsRequestModelCopyWith<GameSettingsRequestModel> get copyWith => _$GameSettingsRequestModelCopyWithImpl<GameSettingsRequestModel>(this as GameSettingsRequestModel, _$identity);

  /// Serializes this GameSettingsRequestModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as GameSettingsRequestModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GameSettingsRequestModel&&(identical(other.roundDurationMinutes, _this.roundDurationMinutes) || other.roundDurationMinutes == _this.roundDurationMinutes)&&(identical(other.locationRevealIntervalMinutes, _this.locationRevealIntervalMinutes) || other.locationRevealIntervalMinutes == _this.locationRevealIntervalMinutes)&&(identical(other.policeWaitMinutes, _this.policeWaitMinutes) || other.policeWaitMinutes == _this.policeWaitMinutes)&&(identical(other.maxParticipants, _this.maxParticipants) || other.maxParticipants == _this.maxParticipants)&&(identical(other.shrinkFinalRadiusInMeters, _this.shrinkFinalRadiusInMeters) || other.shrinkFinalRadiusInMeters == _this.shrinkFinalRadiusInMeters)&&(identical(other.radioEnabled, _this.radioEnabled) || other.radioEnabled == _this.radioEnabled)&&(identical(other.startChaserCount, _this.startChaserCount) || other.startChaserCount == _this.startChaserCount)&&(identical(other.wanted, _this.wanted) || other.wanted == _this.wanted));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as GameSettingsRequestModel;
  return Object.hash(runtimeType,_this.roundDurationMinutes,_this.locationRevealIntervalMinutes,_this.policeWaitMinutes,_this.maxParticipants,_this.shrinkFinalRadiusInMeters,_this.radioEnabled,_this.startChaserCount,_this.wanted);
}

@override
String toString() {
  final _this = this as GameSettingsRequestModel;
  return 'GameSettingsRequestModel(roundDurationMinutes: ${_this.roundDurationMinutes}, locationRevealIntervalMinutes: ${_this.locationRevealIntervalMinutes}, policeWaitMinutes: ${_this.policeWaitMinutes}, maxParticipants: ${_this.maxParticipants}, shrinkFinalRadiusInMeters: ${_this.shrinkFinalRadiusInMeters}, radioEnabled: ${_this.radioEnabled}, startChaserCount: ${_this.startChaserCount}, wanted: ${_this.wanted})';
}


}

/// @nodoc
abstract mixin class $GameSettingsRequestModelCopyWith<$Res>  {
  factory $GameSettingsRequestModelCopyWith(GameSettingsRequestModel value, $Res Function(GameSettingsRequestModel) _then) = _$GameSettingsRequestModelCopyWithImpl;
@useResult
$Res call({
 int roundDurationMinutes, int locationRevealIntervalMinutes,@JsonKey(name: 'chaserWaitMinutes') int policeWaitMinutes, int maxParticipants, int? shrinkFinalRadiusInMeters, bool radioEnabled,@JsonKey(includeIfNull: false) int? startChaserCount,@JsonKey(includeIfNull: false) WantedSettings? wanted
});


$WantedSettingsCopyWith<$Res>? get wanted;

}
/// @nodoc
class _$GameSettingsRequestModelCopyWithImpl<$Res>
    implements $GameSettingsRequestModelCopyWith<$Res> {
  _$GameSettingsRequestModelCopyWithImpl(this._self, this._then);

  final GameSettingsRequestModel _self;
  final $Res Function(GameSettingsRequestModel) _then;

/// Create a copy of GameSettingsRequestModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? roundDurationMinutes = null,Object? locationRevealIntervalMinutes = null,Object? policeWaitMinutes = null,Object? maxParticipants = null,Object? shrinkFinalRadiusInMeters = freezed,Object? radioEnabled = null,Object? startChaserCount = freezed,Object? wanted = freezed,}) {
  return _then(GameSettingsRequestModel(
roundDurationMinutes: null == roundDurationMinutes ? _self.roundDurationMinutes : roundDurationMinutes // ignore: cast_nullable_to_non_nullable
as int,locationRevealIntervalMinutes: null == locationRevealIntervalMinutes ? _self.locationRevealIntervalMinutes : locationRevealIntervalMinutes // ignore: cast_nullable_to_non_nullable
as int,policeWaitMinutes: null == policeWaitMinutes ? _self.policeWaitMinutes : policeWaitMinutes // ignore: cast_nullable_to_non_nullable
as int,maxParticipants: null == maxParticipants ? _self.maxParticipants : maxParticipants // ignore: cast_nullable_to_non_nullable
as int,shrinkFinalRadiusInMeters: freezed == shrinkFinalRadiusInMeters ? _self.shrinkFinalRadiusInMeters : shrinkFinalRadiusInMeters // ignore: cast_nullable_to_non_nullable
as int?,radioEnabled: null == radioEnabled ? _self.radioEnabled : radioEnabled // ignore: cast_nullable_to_non_nullable
as bool,startChaserCount: freezed == startChaserCount ? _self.startChaserCount : startChaserCount // ignore: cast_nullable_to_non_nullable
as int?,wanted: freezed == wanted ? _self.wanted : wanted // ignore: cast_nullable_to_non_nullable
as WantedSettings?,
  ));
}
/// Create a copy of GameSettingsRequestModel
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


/// Adds pattern-matching-related methods to [GameSettingsRequestModel].
extension GameSettingsRequestModelPatterns on GameSettingsRequestModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GameSettingsRequestModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GameSettingsRequestModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GameSettingsRequestModel value)  $default,){
final _that = this;
switch (_that) {
case _GameSettingsRequestModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GameSettingsRequestModel value)?  $default,){
final _that = this;
switch (_that) {
case _GameSettingsRequestModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int roundDurationMinutes,  int locationRevealIntervalMinutes, @JsonKey(name: 'chaserWaitMinutes')  int policeWaitMinutes,  int maxParticipants,  int? shrinkFinalRadiusInMeters,  bool radioEnabled, @JsonKey(includeIfNull: false)  int? startChaserCount, @JsonKey(includeIfNull: false)  WantedSettings? wanted)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GameSettingsRequestModel() when $default != null:
return $default(_that.roundDurationMinutes,_that.locationRevealIntervalMinutes,_that.policeWaitMinutes,_that.maxParticipants,_that.shrinkFinalRadiusInMeters,_that.radioEnabled,_that.startChaserCount,_that.wanted);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int roundDurationMinutes,  int locationRevealIntervalMinutes, @JsonKey(name: 'chaserWaitMinutes')  int policeWaitMinutes,  int maxParticipants,  int? shrinkFinalRadiusInMeters,  bool radioEnabled, @JsonKey(includeIfNull: false)  int? startChaserCount, @JsonKey(includeIfNull: false)  WantedSettings? wanted)  $default,) {final _that = this;
switch (_that) {
case _GameSettingsRequestModel():
return $default(_that.roundDurationMinutes,_that.locationRevealIntervalMinutes,_that.policeWaitMinutes,_that.maxParticipants,_that.shrinkFinalRadiusInMeters,_that.radioEnabled,_that.startChaserCount,_that.wanted);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int roundDurationMinutes,  int locationRevealIntervalMinutes, @JsonKey(name: 'chaserWaitMinutes')  int policeWaitMinutes,  int maxParticipants,  int? shrinkFinalRadiusInMeters,  bool radioEnabled, @JsonKey(includeIfNull: false)  int? startChaserCount, @JsonKey(includeIfNull: false)  WantedSettings? wanted)?  $default,) {final _that = this;
switch (_that) {
case _GameSettingsRequestModel() when $default != null:
return $default(_that.roundDurationMinutes,_that.locationRevealIntervalMinutes,_that.policeWaitMinutes,_that.maxParticipants,_that.shrinkFinalRadiusInMeters,_that.radioEnabled,_that.startChaserCount,_that.wanted);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GameSettingsRequestModel implements GameSettingsRequestModel {
  const _GameSettingsRequestModel({required this.roundDurationMinutes, required this.locationRevealIntervalMinutes, @JsonKey(name: 'chaserWaitMinutes') required this.policeWaitMinutes, required this.maxParticipants, this.shrinkFinalRadiusInMeters, this.radioEnabled = false, @JsonKey(includeIfNull: false) this.startChaserCount, @JsonKey(includeIfNull: false) this.wanted});
  factory _GameSettingsRequestModel.fromJson(Map<String, dynamic> json) => _$GameSettingsRequestModelFromJson(json);

/// 라운드 시간 (10~180분)
@override final  int roundDurationMinutes;
/// 위치 공개 주기 (최소 1분)
@override final  int locationRevealIntervalMinutes;
/// 경찰 대기 시간 (최소 0분). 서버 키는 `chaserWaitMinutes` (BE #254)
@override@JsonKey(name: 'chaserWaitMinutes') final  int policeWaitMinutes;
/// 최대 참여 인원 (2~50명)
@override final  int maxParticipants;
/// 구역 축소 최종 반경(m). null이면 꺼짐 (#668)
///
/// `PUT /settings`는 값을 통째로 덮어쓰므로 null이어도 키를 빼지 않는다.
@override final  int? shrinkFinalRadiusInMeters;
/// 무전 켬 여부 (#723). `PUT /settings`가 통째로 덮어써 항상 싣는다 —
/// 빠지면 서버가 꺼짐으로 되돌린다.
@override@JsonKey() final  bool radioEnabled;
/// 시작 좀비 수. 좀비 모드 방만 싣는다 — null이면 키를 보내지 않는다
@override@JsonKey(includeIfNull: false) final  int? startChaserCount;
/// 현상수배 설정. 현상수배 방만 싣는다 — null이면 키를 보내지 않는다
@override@JsonKey(includeIfNull: false) final  WantedSettings? wanted;

/// Create a copy of GameSettingsRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GameSettingsRequestModelCopyWith<_GameSettingsRequestModel> get copyWith => __$GameSettingsRequestModelCopyWithImpl<_GameSettingsRequestModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GameSettingsRequestModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GameSettingsRequestModel&&(identical(other.roundDurationMinutes, roundDurationMinutes) || other.roundDurationMinutes == roundDurationMinutes)&&(identical(other.locationRevealIntervalMinutes, locationRevealIntervalMinutes) || other.locationRevealIntervalMinutes == locationRevealIntervalMinutes)&&(identical(other.policeWaitMinutes, policeWaitMinutes) || other.policeWaitMinutes == policeWaitMinutes)&&(identical(other.maxParticipants, maxParticipants) || other.maxParticipants == maxParticipants)&&(identical(other.shrinkFinalRadiusInMeters, shrinkFinalRadiusInMeters) || other.shrinkFinalRadiusInMeters == shrinkFinalRadiusInMeters)&&(identical(other.radioEnabled, radioEnabled) || other.radioEnabled == radioEnabled)&&(identical(other.startChaserCount, startChaserCount) || other.startChaserCount == startChaserCount)&&(identical(other.wanted, wanted) || other.wanted == wanted));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,roundDurationMinutes,locationRevealIntervalMinutes,policeWaitMinutes,maxParticipants,shrinkFinalRadiusInMeters,radioEnabled,startChaserCount,wanted);
}

@override
String toString() {
    return 'GameSettingsRequestModel(roundDurationMinutes: $roundDurationMinutes, locationRevealIntervalMinutes: $locationRevealIntervalMinutes, policeWaitMinutes: $policeWaitMinutes, maxParticipants: $maxParticipants, shrinkFinalRadiusInMeters: $shrinkFinalRadiusInMeters, radioEnabled: $radioEnabled, startChaserCount: $startChaserCount, wanted: $wanted)';
}


}

/// @nodoc
abstract mixin class _$GameSettingsRequestModelCopyWith<$Res> implements $GameSettingsRequestModelCopyWith<$Res> {
  factory _$GameSettingsRequestModelCopyWith(_GameSettingsRequestModel value, $Res Function(_GameSettingsRequestModel) _then) = __$GameSettingsRequestModelCopyWithImpl;
@override @useResult
$Res call({
 int roundDurationMinutes, int locationRevealIntervalMinutes,@JsonKey(name: 'chaserWaitMinutes') int policeWaitMinutes, int maxParticipants, int? shrinkFinalRadiusInMeters, bool radioEnabled,@JsonKey(includeIfNull: false) int? startChaserCount,@JsonKey(includeIfNull: false) WantedSettings? wanted
});


@override $WantedSettingsCopyWith<$Res>? get wanted;

}
/// @nodoc
class __$GameSettingsRequestModelCopyWithImpl<$Res>
    implements _$GameSettingsRequestModelCopyWith<$Res> {
  __$GameSettingsRequestModelCopyWithImpl(this._self, this._then);

  final _GameSettingsRequestModel _self;
  final $Res Function(_GameSettingsRequestModel) _then;

/// Create a copy of GameSettingsRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? roundDurationMinutes = null,Object? locationRevealIntervalMinutes = null,Object? policeWaitMinutes = null,Object? maxParticipants = null,Object? shrinkFinalRadiusInMeters = freezed,Object? radioEnabled = null,Object? startChaserCount = freezed,Object? wanted = freezed,}) {
  return _then(_GameSettingsRequestModel(
roundDurationMinutes: null == roundDurationMinutes ? _self.roundDurationMinutes : roundDurationMinutes // ignore: cast_nullable_to_non_nullable
as int,locationRevealIntervalMinutes: null == locationRevealIntervalMinutes ? _self.locationRevealIntervalMinutes : locationRevealIntervalMinutes // ignore: cast_nullable_to_non_nullable
as int,policeWaitMinutes: null == policeWaitMinutes ? _self.policeWaitMinutes : policeWaitMinutes // ignore: cast_nullable_to_non_nullable
as int,maxParticipants: null == maxParticipants ? _self.maxParticipants : maxParticipants // ignore: cast_nullable_to_non_nullable
as int,shrinkFinalRadiusInMeters: freezed == shrinkFinalRadiusInMeters ? _self.shrinkFinalRadiusInMeters : shrinkFinalRadiusInMeters // ignore: cast_nullable_to_non_nullable
as int?,radioEnabled: null == radioEnabled ? _self.radioEnabled : radioEnabled // ignore: cast_nullable_to_non_nullable
as bool,startChaserCount: freezed == startChaserCount ? _self.startChaserCount : startChaserCount // ignore: cast_nullable_to_non_nullable
as int?,wanted: freezed == wanted ? _self.wanted : wanted // ignore: cast_nullable_to_non_nullable
as WantedSettings?,
  ));
}

/// Create a copy of GameSettingsRequestModel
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
