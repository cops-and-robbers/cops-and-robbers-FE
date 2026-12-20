// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'game_join_result.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$GameJoinResult {

/// 참여한 게임의 고유 ID
 int get gameId;/// 해당 게임에서 부여받은 참여자 고유 ID
 int get participantId;/// 이벤트 게임 여부 (true면 로비 스킵 인게임 직행)
 bool get isEventGame;
/// Create a copy of GameJoinResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GameJoinResultCopyWith<GameJoinResult> get copyWith => _$GameJoinResultCopyWithImpl<GameJoinResult>(this as GameJoinResult, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as GameJoinResult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GameJoinResult&&(identical(other.gameId, _this.gameId) || other.gameId == _this.gameId)&&(identical(other.participantId, _this.participantId) || other.participantId == _this.participantId)&&(identical(other.isEventGame, _this.isEventGame) || other.isEventGame == _this.isEventGame));
}


@override
int get hashCode {
  final _this = this as GameJoinResult;
  return Object.hash(runtimeType,_this.gameId,_this.participantId,_this.isEventGame);
}

@override
String toString() {
  final _this = this as GameJoinResult;
  return 'GameJoinResult(gameId: ${_this.gameId}, participantId: ${_this.participantId}, isEventGame: ${_this.isEventGame})';
}


}

/// @nodoc
abstract mixin class $GameJoinResultCopyWith<$Res>  {
  factory $GameJoinResultCopyWith(GameJoinResult value, $Res Function(GameJoinResult) _then) = _$GameJoinResultCopyWithImpl;
@useResult
$Res call({
 int gameId, int participantId, bool isEventGame
});




}
/// @nodoc
class _$GameJoinResultCopyWithImpl<$Res>
    implements $GameJoinResultCopyWith<$Res> {
  _$GameJoinResultCopyWithImpl(this._self, this._then);

  final GameJoinResult _self;
  final $Res Function(GameJoinResult) _then;

/// Create a copy of GameJoinResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? gameId = null,Object? participantId = null,Object? isEventGame = null,}) {
  return _then(GameJoinResult(
gameId: null == gameId ? _self.gameId : gameId // ignore: cast_nullable_to_non_nullable
as int,participantId: null == participantId ? _self.participantId : participantId // ignore: cast_nullable_to_non_nullable
as int,isEventGame: null == isEventGame ? _self.isEventGame : isEventGame // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [GameJoinResult].
extension GameJoinResultPatterns on GameJoinResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GameJoinResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GameJoinResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GameJoinResult value)  $default,){
final _that = this;
switch (_that) {
case _GameJoinResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GameJoinResult value)?  $default,){
final _that = this;
switch (_that) {
case _GameJoinResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int gameId,  int participantId,  bool isEventGame)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GameJoinResult() when $default != null:
return $default(_that.gameId,_that.participantId,_that.isEventGame);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int gameId,  int participantId,  bool isEventGame)  $default,) {final _that = this;
switch (_that) {
case _GameJoinResult():
return $default(_that.gameId,_that.participantId,_that.isEventGame);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int gameId,  int participantId,  bool isEventGame)?  $default,) {final _that = this;
switch (_that) {
case _GameJoinResult() when $default != null:
return $default(_that.gameId,_that.participantId,_that.isEventGame);case _:
  return null;

}
}

}

/// @nodoc


class _GameJoinResult implements GameJoinResult {
  const _GameJoinResult({required this.gameId, required this.participantId, this.isEventGame = false});
  

/// 참여한 게임의 고유 ID
@override final  int gameId;
/// 해당 게임에서 부여받은 참여자 고유 ID
@override final  int participantId;
/// 이벤트 게임 여부 (true면 로비 스킵 인게임 직행)
@override@JsonKey() final  bool isEventGame;

/// Create a copy of GameJoinResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GameJoinResultCopyWith<_GameJoinResult> get copyWith => __$GameJoinResultCopyWithImpl<_GameJoinResult>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GameJoinResult&&(identical(other.gameId, gameId) || other.gameId == gameId)&&(identical(other.participantId, participantId) || other.participantId == participantId)&&(identical(other.isEventGame, isEventGame) || other.isEventGame == isEventGame));
}


@override
int get hashCode {
    return Object.hash(runtimeType,gameId,participantId,isEventGame);
}

@override
String toString() {
    return 'GameJoinResult(gameId: $gameId, participantId: $participantId, isEventGame: $isEventGame)';
}


}

/// @nodoc
abstract mixin class _$GameJoinResultCopyWith<$Res> implements $GameJoinResultCopyWith<$Res> {
  factory _$GameJoinResultCopyWith(_GameJoinResult value, $Res Function(_GameJoinResult) _then) = __$GameJoinResultCopyWithImpl;
@override @useResult
$Res call({
 int gameId, int participantId, bool isEventGame
});




}
/// @nodoc
class __$GameJoinResultCopyWithImpl<$Res>
    implements _$GameJoinResultCopyWith<$Res> {
  __$GameJoinResultCopyWithImpl(this._self, this._then);

  final _GameJoinResult _self;
  final $Res Function(_GameJoinResult) _then;

/// Create a copy of GameJoinResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? gameId = null,Object? participantId = null,Object? isEventGame = null,}) {
  return _then(_GameJoinResult(
gameId: null == gameId ? _self.gameId : gameId // ignore: cast_nullable_to_non_nullable
as int,participantId: null == participantId ? _self.participantId : participantId // ignore: cast_nullable_to_non_nullable
as int,isEventGame: null == isEventGame ? _self.isEventGame : isEventGame // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
