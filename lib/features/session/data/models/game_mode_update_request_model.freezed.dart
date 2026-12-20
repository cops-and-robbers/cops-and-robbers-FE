// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'game_mode_update_request_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GameModeUpdateRequestModel {

@JsonKey(fromJson: GameMode.fromJson, toJson: gameModeToJson) GameMode get gameMode; GameAreaRequestModel get area;
/// Create a copy of GameModeUpdateRequestModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GameModeUpdateRequestModelCopyWith<GameModeUpdateRequestModel> get copyWith => _$GameModeUpdateRequestModelCopyWithImpl<GameModeUpdateRequestModel>(this as GameModeUpdateRequestModel, _$identity);

  /// Serializes this GameModeUpdateRequestModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as GameModeUpdateRequestModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GameModeUpdateRequestModel&&(identical(other.gameMode, _this.gameMode) || other.gameMode == _this.gameMode)&&(identical(other.area, _this.area) || other.area == _this.area));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as GameModeUpdateRequestModel;
  return Object.hash(runtimeType,_this.gameMode,_this.area);
}

@override
String toString() {
  final _this = this as GameModeUpdateRequestModel;
  return 'GameModeUpdateRequestModel(gameMode: ${_this.gameMode}, area: ${_this.area})';
}


}

/// @nodoc
abstract mixin class $GameModeUpdateRequestModelCopyWith<$Res>  {
  factory $GameModeUpdateRequestModelCopyWith(GameModeUpdateRequestModel value, $Res Function(GameModeUpdateRequestModel) _then) = _$GameModeUpdateRequestModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: GameMode.fromJson, toJson: gameModeToJson) GameMode gameMode, GameAreaRequestModel area
});


$GameAreaRequestModelCopyWith<$Res> get area;

}
/// @nodoc
class _$GameModeUpdateRequestModelCopyWithImpl<$Res>
    implements $GameModeUpdateRequestModelCopyWith<$Res> {
  _$GameModeUpdateRequestModelCopyWithImpl(this._self, this._then);

  final GameModeUpdateRequestModel _self;
  final $Res Function(GameModeUpdateRequestModel) _then;

/// Create a copy of GameModeUpdateRequestModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? gameMode = null,Object? area = null,}) {
  return _then(GameModeUpdateRequestModel(
gameMode: null == gameMode ? _self.gameMode : gameMode // ignore: cast_nullable_to_non_nullable
as GameMode,area: null == area ? _self.area : area // ignore: cast_nullable_to_non_nullable
as GameAreaRequestModel,
  ));
}
/// Create a copy of GameModeUpdateRequestModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GameAreaRequestModelCopyWith<$Res> get area {
  
  return $GameAreaRequestModelCopyWith<$Res>(_self.area, (value) {
    return _then(_self.copyWith(area: value));
  });
}
}


/// Adds pattern-matching-related methods to [GameModeUpdateRequestModel].
extension GameModeUpdateRequestModelPatterns on GameModeUpdateRequestModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GameModeUpdateRequestModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GameModeUpdateRequestModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GameModeUpdateRequestModel value)  $default,){
final _that = this;
switch (_that) {
case _GameModeUpdateRequestModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GameModeUpdateRequestModel value)?  $default,){
final _that = this;
switch (_that) {
case _GameModeUpdateRequestModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: GameMode.fromJson, toJson: gameModeToJson)  GameMode gameMode,  GameAreaRequestModel area)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GameModeUpdateRequestModel() when $default != null:
return $default(_that.gameMode,_that.area);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: GameMode.fromJson, toJson: gameModeToJson)  GameMode gameMode,  GameAreaRequestModel area)  $default,) {final _that = this;
switch (_that) {
case _GameModeUpdateRequestModel():
return $default(_that.gameMode,_that.area);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: GameMode.fromJson, toJson: gameModeToJson)  GameMode gameMode,  GameAreaRequestModel area)?  $default,) {final _that = this;
switch (_that) {
case _GameModeUpdateRequestModel() when $default != null:
return $default(_that.gameMode,_that.area);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GameModeUpdateRequestModel implements GameModeUpdateRequestModel {
  const _GameModeUpdateRequestModel({@JsonKey(fromJson: GameMode.fromJson, toJson: gameModeToJson) required this.gameMode, required this.area});
  factory _GameModeUpdateRequestModel.fromJson(Map<String, dynamic> json) => _$GameModeUpdateRequestModelFromJson(json);

@override@JsonKey(fromJson: GameMode.fromJson, toJson: gameModeToJson) final  GameMode gameMode;
@override final  GameAreaRequestModel area;

/// Create a copy of GameModeUpdateRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GameModeUpdateRequestModelCopyWith<_GameModeUpdateRequestModel> get copyWith => __$GameModeUpdateRequestModelCopyWithImpl<_GameModeUpdateRequestModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GameModeUpdateRequestModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GameModeUpdateRequestModel&&(identical(other.gameMode, gameMode) || other.gameMode == gameMode)&&(identical(other.area, area) || other.area == area));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,gameMode,area);
}

@override
String toString() {
    return 'GameModeUpdateRequestModel(gameMode: $gameMode, area: $area)';
}


}

/// @nodoc
abstract mixin class _$GameModeUpdateRequestModelCopyWith<$Res> implements $GameModeUpdateRequestModelCopyWith<$Res> {
  factory _$GameModeUpdateRequestModelCopyWith(_GameModeUpdateRequestModel value, $Res Function(_GameModeUpdateRequestModel) _then) = __$GameModeUpdateRequestModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: GameMode.fromJson, toJson: gameModeToJson) GameMode gameMode, GameAreaRequestModel area
});


@override $GameAreaRequestModelCopyWith<$Res> get area;

}
/// @nodoc
class __$GameModeUpdateRequestModelCopyWithImpl<$Res>
    implements _$GameModeUpdateRequestModelCopyWith<$Res> {
  __$GameModeUpdateRequestModelCopyWithImpl(this._self, this._then);

  final _GameModeUpdateRequestModel _self;
  final $Res Function(_GameModeUpdateRequestModel) _then;

/// Create a copy of GameModeUpdateRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? gameMode = null,Object? area = null,}) {
  return _then(_GameModeUpdateRequestModel(
gameMode: null == gameMode ? _self.gameMode : gameMode // ignore: cast_nullable_to_non_nullable
as GameMode,area: null == area ? _self.area : area // ignore: cast_nullable_to_non_nullable
as GameAreaRequestModel,
  ));
}

/// Create a copy of GameModeUpdateRequestModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GameAreaRequestModelCopyWith<$Res> get area {
  
  return $GameAreaRequestModelCopyWith<$Res>(_self.area, (value) {
    return _then(_self.copyWith(area: value));
  });
}
}

// dart format on
