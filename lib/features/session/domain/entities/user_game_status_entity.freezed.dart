// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_game_status_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$UserGameStatusEntity {

 bool get isParticipating; UserGameParticipationEntity? get participationInfo;
/// Create a copy of UserGameStatusEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserGameStatusEntityCopyWith<UserGameStatusEntity> get copyWith => _$UserGameStatusEntityCopyWithImpl<UserGameStatusEntity>(this as UserGameStatusEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as UserGameStatusEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserGameStatusEntity&&(identical(other.isParticipating, _this.isParticipating) || other.isParticipating == _this.isParticipating)&&(identical(other.participationInfo, _this.participationInfo) || other.participationInfo == _this.participationInfo));
}


@override
int get hashCode {
  final _this = this as UserGameStatusEntity;
  return Object.hash(runtimeType,_this.isParticipating,_this.participationInfo);
}

@override
String toString() {
  final _this = this as UserGameStatusEntity;
  return 'UserGameStatusEntity(isParticipating: ${_this.isParticipating}, participationInfo: ${_this.participationInfo})';
}


}

/// @nodoc
abstract mixin class $UserGameStatusEntityCopyWith<$Res>  {
  factory $UserGameStatusEntityCopyWith(UserGameStatusEntity value, $Res Function(UserGameStatusEntity) _then) = _$UserGameStatusEntityCopyWithImpl;
@useResult
$Res call({
 bool isParticipating, UserGameParticipationEntity? participationInfo
});


$UserGameParticipationEntityCopyWith<$Res>? get participationInfo;

}
/// @nodoc
class _$UserGameStatusEntityCopyWithImpl<$Res>
    implements $UserGameStatusEntityCopyWith<$Res> {
  _$UserGameStatusEntityCopyWithImpl(this._self, this._then);

  final UserGameStatusEntity _self;
  final $Res Function(UserGameStatusEntity) _then;

/// Create a copy of UserGameStatusEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isParticipating = null,Object? participationInfo = freezed,}) {
  return _then(UserGameStatusEntity(
isParticipating: null == isParticipating ? _self.isParticipating : isParticipating // ignore: cast_nullable_to_non_nullable
as bool,participationInfo: freezed == participationInfo ? _self.participationInfo : participationInfo // ignore: cast_nullable_to_non_nullable
as UserGameParticipationEntity?,
  ));
}
/// Create a copy of UserGameStatusEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserGameParticipationEntityCopyWith<$Res>? get participationInfo {
    if (_self.participationInfo == null) {
    return null;
  }

  return $UserGameParticipationEntityCopyWith<$Res>(_self.participationInfo!, (value) {
    return _then(_self.copyWith(participationInfo: value));
  });
}
}


/// Adds pattern-matching-related methods to [UserGameStatusEntity].
extension UserGameStatusEntityPatterns on UserGameStatusEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserGameStatusEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserGameStatusEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserGameStatusEntity value)  $default,){
final _that = this;
switch (_that) {
case _UserGameStatusEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserGameStatusEntity value)?  $default,){
final _that = this;
switch (_that) {
case _UserGameStatusEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isParticipating,  UserGameParticipationEntity? participationInfo)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserGameStatusEntity() when $default != null:
return $default(_that.isParticipating,_that.participationInfo);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isParticipating,  UserGameParticipationEntity? participationInfo)  $default,) {final _that = this;
switch (_that) {
case _UserGameStatusEntity():
return $default(_that.isParticipating,_that.participationInfo);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isParticipating,  UserGameParticipationEntity? participationInfo)?  $default,) {final _that = this;
switch (_that) {
case _UserGameStatusEntity() when $default != null:
return $default(_that.isParticipating,_that.participationInfo);case _:
  return null;

}
}

}

/// @nodoc


class _UserGameStatusEntity implements UserGameStatusEntity {
  const _UserGameStatusEntity({required this.isParticipating, this.participationInfo});
  

@override final  bool isParticipating;
@override final  UserGameParticipationEntity? participationInfo;

/// Create a copy of UserGameStatusEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserGameStatusEntityCopyWith<_UserGameStatusEntity> get copyWith => __$UserGameStatusEntityCopyWithImpl<_UserGameStatusEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserGameStatusEntity&&(identical(other.isParticipating, isParticipating) || other.isParticipating == isParticipating)&&(identical(other.participationInfo, participationInfo) || other.participationInfo == participationInfo));
}


@override
int get hashCode {
    return Object.hash(runtimeType,isParticipating,participationInfo);
}

@override
String toString() {
    return 'UserGameStatusEntity(isParticipating: $isParticipating, participationInfo: $participationInfo)';
}


}

/// @nodoc
abstract mixin class _$UserGameStatusEntityCopyWith<$Res> implements $UserGameStatusEntityCopyWith<$Res> {
  factory _$UserGameStatusEntityCopyWith(_UserGameStatusEntity value, $Res Function(_UserGameStatusEntity) _then) = __$UserGameStatusEntityCopyWithImpl;
@override @useResult
$Res call({
 bool isParticipating, UserGameParticipationEntity? participationInfo
});


@override $UserGameParticipationEntityCopyWith<$Res>? get participationInfo;

}
/// @nodoc
class __$UserGameStatusEntityCopyWithImpl<$Res>
    implements _$UserGameStatusEntityCopyWith<$Res> {
  __$UserGameStatusEntityCopyWithImpl(this._self, this._then);

  final _UserGameStatusEntity _self;
  final $Res Function(_UserGameStatusEntity) _then;

/// Create a copy of UserGameStatusEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isParticipating = null,Object? participationInfo = freezed,}) {
  return _then(_UserGameStatusEntity(
isParticipating: null == isParticipating ? _self.isParticipating : isParticipating // ignore: cast_nullable_to_non_nullable
as bool,participationInfo: freezed == participationInfo ? _self.participationInfo : participationInfo // ignore: cast_nullable_to_non_nullable
as UserGameParticipationEntity?,
  ));
}

/// Create a copy of UserGameStatusEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserGameParticipationEntityCopyWith<$Res>? get participationInfo {
    if (_self.participationInfo == null) {
    return null;
  }

  return $UserGameParticipationEntityCopyWith<$Res>(_self.participationInfo!, (value) {
    return _then(_self.copyWith(participationInfo: value));
  });
}
}

/// @nodoc
mixin _$UserGameParticipationEntity {

 int get gameId; int get participantId;/// 게임 상태. `WAITING` | `IN_PROGRESS`
 String get gameStatus;/// 팀. `POLICE` | `ROBBER`
 String get team;
/// Create a copy of UserGameParticipationEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserGameParticipationEntityCopyWith<UserGameParticipationEntity> get copyWith => _$UserGameParticipationEntityCopyWithImpl<UserGameParticipationEntity>(this as UserGameParticipationEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as UserGameParticipationEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserGameParticipationEntity&&(identical(other.gameId, _this.gameId) || other.gameId == _this.gameId)&&(identical(other.participantId, _this.participantId) || other.participantId == _this.participantId)&&(identical(other.gameStatus, _this.gameStatus) || other.gameStatus == _this.gameStatus)&&(identical(other.team, _this.team) || other.team == _this.team));
}


@override
int get hashCode {
  final _this = this as UserGameParticipationEntity;
  return Object.hash(runtimeType,_this.gameId,_this.participantId,_this.gameStatus,_this.team);
}

@override
String toString() {
  final _this = this as UserGameParticipationEntity;
  return 'UserGameParticipationEntity(gameId: ${_this.gameId}, participantId: ${_this.participantId}, gameStatus: ${_this.gameStatus}, team: ${_this.team})';
}


}

/// @nodoc
abstract mixin class $UserGameParticipationEntityCopyWith<$Res>  {
  factory $UserGameParticipationEntityCopyWith(UserGameParticipationEntity value, $Res Function(UserGameParticipationEntity) _then) = _$UserGameParticipationEntityCopyWithImpl;
@useResult
$Res call({
 int gameId, int participantId, String gameStatus, String team
});




}
/// @nodoc
class _$UserGameParticipationEntityCopyWithImpl<$Res>
    implements $UserGameParticipationEntityCopyWith<$Res> {
  _$UserGameParticipationEntityCopyWithImpl(this._self, this._then);

  final UserGameParticipationEntity _self;
  final $Res Function(UserGameParticipationEntity) _then;

/// Create a copy of UserGameParticipationEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? gameId = null,Object? participantId = null,Object? gameStatus = null,Object? team = null,}) {
  return _then(UserGameParticipationEntity(
gameId: null == gameId ? _self.gameId : gameId // ignore: cast_nullable_to_non_nullable
as int,participantId: null == participantId ? _self.participantId : participantId // ignore: cast_nullable_to_non_nullable
as int,gameStatus: null == gameStatus ? _self.gameStatus : gameStatus // ignore: cast_nullable_to_non_nullable
as String,team: null == team ? _self.team : team // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [UserGameParticipationEntity].
extension UserGameParticipationEntityPatterns on UserGameParticipationEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserGameParticipationEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserGameParticipationEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserGameParticipationEntity value)  $default,){
final _that = this;
switch (_that) {
case _UserGameParticipationEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserGameParticipationEntity value)?  $default,){
final _that = this;
switch (_that) {
case _UserGameParticipationEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int gameId,  int participantId,  String gameStatus,  String team)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserGameParticipationEntity() when $default != null:
return $default(_that.gameId,_that.participantId,_that.gameStatus,_that.team);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int gameId,  int participantId,  String gameStatus,  String team)  $default,) {final _that = this;
switch (_that) {
case _UserGameParticipationEntity():
return $default(_that.gameId,_that.participantId,_that.gameStatus,_that.team);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int gameId,  int participantId,  String gameStatus,  String team)?  $default,) {final _that = this;
switch (_that) {
case _UserGameParticipationEntity() when $default != null:
return $default(_that.gameId,_that.participantId,_that.gameStatus,_that.team);case _:
  return null;

}
}

}

/// @nodoc


class _UserGameParticipationEntity implements UserGameParticipationEntity {
  const _UserGameParticipationEntity({required this.gameId, required this.participantId, required this.gameStatus, required this.team});
  

@override final  int gameId;
@override final  int participantId;
/// 게임 상태. `WAITING` | `IN_PROGRESS`
@override final  String gameStatus;
/// 팀. `POLICE` | `ROBBER`
@override final  String team;

/// Create a copy of UserGameParticipationEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserGameParticipationEntityCopyWith<_UserGameParticipationEntity> get copyWith => __$UserGameParticipationEntityCopyWithImpl<_UserGameParticipationEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserGameParticipationEntity&&(identical(other.gameId, gameId) || other.gameId == gameId)&&(identical(other.participantId, participantId) || other.participantId == participantId)&&(identical(other.gameStatus, gameStatus) || other.gameStatus == gameStatus)&&(identical(other.team, team) || other.team == team));
}


@override
int get hashCode {
    return Object.hash(runtimeType,gameId,participantId,gameStatus,team);
}

@override
String toString() {
    return 'UserGameParticipationEntity(gameId: $gameId, participantId: $participantId, gameStatus: $gameStatus, team: $team)';
}


}

/// @nodoc
abstract mixin class _$UserGameParticipationEntityCopyWith<$Res> implements $UserGameParticipationEntityCopyWith<$Res> {
  factory _$UserGameParticipationEntityCopyWith(_UserGameParticipationEntity value, $Res Function(_UserGameParticipationEntity) _then) = __$UserGameParticipationEntityCopyWithImpl;
@override @useResult
$Res call({
 int gameId, int participantId, String gameStatus, String team
});




}
/// @nodoc
class __$UserGameParticipationEntityCopyWithImpl<$Res>
    implements _$UserGameParticipationEntityCopyWith<$Res> {
  __$UserGameParticipationEntityCopyWithImpl(this._self, this._then);

  final _UserGameParticipationEntity _self;
  final $Res Function(_UserGameParticipationEntity) _then;

/// Create a copy of UserGameParticipationEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? gameId = null,Object? participantId = null,Object? gameStatus = null,Object? team = null,}) {
  return _then(_UserGameParticipationEntity(
gameId: null == gameId ? _self.gameId : gameId // ignore: cast_nullable_to_non_nullable
as int,participantId: null == participantId ? _self.participantId : participantId // ignore: cast_nullable_to_non_nullable
as int,gameStatus: null == gameStatus ? _self.gameStatus : gameStatus // ignore: cast_nullable_to_non_nullable
as String,team: null == team ? _self.team : team // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
