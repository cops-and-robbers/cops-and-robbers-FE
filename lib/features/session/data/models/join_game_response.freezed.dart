// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'join_game_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$JoinGameResponse {

/// 게임 ID
 int get gameId;/// 참여자 ID
 int get participantId;/// 이벤트 게임 여부 (백엔드 신규 필드, 미포함 시 false)
 bool get isEventGame;/// 게임 모드 (BE #232). 키가 없으면 경찰과 도둑, 모르는 값은 unknown
@JsonKey(fromJson: GameMode.fromJson, toJson: _modeToJson) GameMode get gameMode;
/// Create a copy of JoinGameResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JoinGameResponseCopyWith<JoinGameResponse> get copyWith => _$JoinGameResponseCopyWithImpl<JoinGameResponse>(this as JoinGameResponse, _$identity);

  /// Serializes this JoinGameResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as JoinGameResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is JoinGameResponse&&(identical(other.gameId, _this.gameId) || other.gameId == _this.gameId)&&(identical(other.participantId, _this.participantId) || other.participantId == _this.participantId)&&(identical(other.isEventGame, _this.isEventGame) || other.isEventGame == _this.isEventGame)&&(identical(other.gameMode, _this.gameMode) || other.gameMode == _this.gameMode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as JoinGameResponse;
  return Object.hash(runtimeType,_this.gameId,_this.participantId,_this.isEventGame,_this.gameMode);
}

@override
String toString() {
  final _this = this as JoinGameResponse;
  return 'JoinGameResponse(gameId: ${_this.gameId}, participantId: ${_this.participantId}, isEventGame: ${_this.isEventGame}, gameMode: ${_this.gameMode})';
}


}

/// @nodoc
abstract mixin class $JoinGameResponseCopyWith<$Res>  {
  factory $JoinGameResponseCopyWith(JoinGameResponse value, $Res Function(JoinGameResponse) _then) = _$JoinGameResponseCopyWithImpl;
@useResult
$Res call({
 int gameId, int participantId, bool isEventGame,@JsonKey(fromJson: GameMode.fromJson, toJson: _modeToJson) GameMode gameMode
});




}
/// @nodoc
class _$JoinGameResponseCopyWithImpl<$Res>
    implements $JoinGameResponseCopyWith<$Res> {
  _$JoinGameResponseCopyWithImpl(this._self, this._then);

  final JoinGameResponse _self;
  final $Res Function(JoinGameResponse) _then;

/// Create a copy of JoinGameResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? gameId = null,Object? participantId = null,Object? isEventGame = null,Object? gameMode = null,}) {
  return _then(JoinGameResponse(
gameId: null == gameId ? _self.gameId : gameId // ignore: cast_nullable_to_non_nullable
as int,participantId: null == participantId ? _self.participantId : participantId // ignore: cast_nullable_to_non_nullable
as int,isEventGame: null == isEventGame ? _self.isEventGame : isEventGame // ignore: cast_nullable_to_non_nullable
as bool,gameMode: null == gameMode ? _self.gameMode : gameMode // ignore: cast_nullable_to_non_nullable
as GameMode,
  ));
}

}


/// Adds pattern-matching-related methods to [JoinGameResponse].
extension JoinGameResponsePatterns on JoinGameResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _JoinGameResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _JoinGameResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _JoinGameResponse value)  $default,){
final _that = this;
switch (_that) {
case _JoinGameResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _JoinGameResponse value)?  $default,){
final _that = this;
switch (_that) {
case _JoinGameResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int gameId,  int participantId,  bool isEventGame, @JsonKey(fromJson: GameMode.fromJson, toJson: _modeToJson)  GameMode gameMode)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _JoinGameResponse() when $default != null:
return $default(_that.gameId,_that.participantId,_that.isEventGame,_that.gameMode);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int gameId,  int participantId,  bool isEventGame, @JsonKey(fromJson: GameMode.fromJson, toJson: _modeToJson)  GameMode gameMode)  $default,) {final _that = this;
switch (_that) {
case _JoinGameResponse():
return $default(_that.gameId,_that.participantId,_that.isEventGame,_that.gameMode);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int gameId,  int participantId,  bool isEventGame, @JsonKey(fromJson: GameMode.fromJson, toJson: _modeToJson)  GameMode gameMode)?  $default,) {final _that = this;
switch (_that) {
case _JoinGameResponse() when $default != null:
return $default(_that.gameId,_that.participantId,_that.isEventGame,_that.gameMode);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _JoinGameResponse implements JoinGameResponse {
  const _JoinGameResponse({required this.gameId, required this.participantId, this.isEventGame = false, @JsonKey(fromJson: GameMode.fromJson, toJson: _modeToJson) this.gameMode = GameMode.copsAndRobbers});
  factory _JoinGameResponse.fromJson(Map<String, dynamic> json) => _$JoinGameResponseFromJson(json);

/// 게임 ID
@override final  int gameId;
/// 참여자 ID
@override final  int participantId;
/// 이벤트 게임 여부 (백엔드 신규 필드, 미포함 시 false)
@override@JsonKey() final  bool isEventGame;
/// 게임 모드 (BE #232). 키가 없으면 경찰과 도둑, 모르는 값은 unknown
@override@JsonKey(fromJson: GameMode.fromJson, toJson: _modeToJson) final  GameMode gameMode;

/// Create a copy of JoinGameResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$JoinGameResponseCopyWith<_JoinGameResponse> get copyWith => __$JoinGameResponseCopyWithImpl<_JoinGameResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$JoinGameResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _JoinGameResponse&&(identical(other.gameId, gameId) || other.gameId == gameId)&&(identical(other.participantId, participantId) || other.participantId == participantId)&&(identical(other.isEventGame, isEventGame) || other.isEventGame == isEventGame)&&(identical(other.gameMode, gameMode) || other.gameMode == gameMode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,gameId,participantId,isEventGame,gameMode);
}

@override
String toString() {
    return 'JoinGameResponse(gameId: $gameId, participantId: $participantId, isEventGame: $isEventGame, gameMode: $gameMode)';
}


}

/// @nodoc
abstract mixin class _$JoinGameResponseCopyWith<$Res> implements $JoinGameResponseCopyWith<$Res> {
  factory _$JoinGameResponseCopyWith(_JoinGameResponse value, $Res Function(_JoinGameResponse) _then) = __$JoinGameResponseCopyWithImpl;
@override @useResult
$Res call({
 int gameId, int participantId, bool isEventGame,@JsonKey(fromJson: GameMode.fromJson, toJson: _modeToJson) GameMode gameMode
});




}
/// @nodoc
class __$JoinGameResponseCopyWithImpl<$Res>
    implements _$JoinGameResponseCopyWith<$Res> {
  __$JoinGameResponseCopyWithImpl(this._self, this._then);

  final _JoinGameResponse _self;
  final $Res Function(_JoinGameResponse) _then;

/// Create a copy of JoinGameResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? gameId = null,Object? participantId = null,Object? isEventGame = null,Object? gameMode = null,}) {
  return _then(_JoinGameResponse(
gameId: null == gameId ? _self.gameId : gameId // ignore: cast_nullable_to_non_nullable
as int,participantId: null == participantId ? _self.participantId : participantId // ignore: cast_nullable_to_non_nullable
as int,isEventGame: null == isEventGame ? _self.isEventGame : isEventGame // ignore: cast_nullable_to_non_nullable
as bool,gameMode: null == gameMode ? _self.gameMode : gameMode // ignore: cast_nullable_to_non_nullable
as GameMode,
  ));
}


}

// dart format on
