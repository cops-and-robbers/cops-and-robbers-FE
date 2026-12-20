// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_game_status_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserGameStatusModel {

 bool get isParticipating; UserGameParticipationModel? get participationInfo;
/// Create a copy of UserGameStatusModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserGameStatusModelCopyWith<UserGameStatusModel> get copyWith => _$UserGameStatusModelCopyWithImpl<UserGameStatusModel>(this as UserGameStatusModel, _$identity);

  /// Serializes this UserGameStatusModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as UserGameStatusModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserGameStatusModel&&(identical(other.isParticipating, _this.isParticipating) || other.isParticipating == _this.isParticipating)&&(identical(other.participationInfo, _this.participationInfo) || other.participationInfo == _this.participationInfo));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UserGameStatusModel;
  return Object.hash(runtimeType,_this.isParticipating,_this.participationInfo);
}

@override
String toString() {
  final _this = this as UserGameStatusModel;
  return 'UserGameStatusModel(isParticipating: ${_this.isParticipating}, participationInfo: ${_this.participationInfo})';
}


}

/// @nodoc
abstract mixin class $UserGameStatusModelCopyWith<$Res>  {
  factory $UserGameStatusModelCopyWith(UserGameStatusModel value, $Res Function(UserGameStatusModel) _then) = _$UserGameStatusModelCopyWithImpl;
@useResult
$Res call({
 bool isParticipating, UserGameParticipationModel? participationInfo
});


$UserGameParticipationModelCopyWith<$Res>? get participationInfo;

}
/// @nodoc
class _$UserGameStatusModelCopyWithImpl<$Res>
    implements $UserGameStatusModelCopyWith<$Res> {
  _$UserGameStatusModelCopyWithImpl(this._self, this._then);

  final UserGameStatusModel _self;
  final $Res Function(UserGameStatusModel) _then;

/// Create a copy of UserGameStatusModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isParticipating = null,Object? participationInfo = freezed,}) {
  return _then(UserGameStatusModel(
isParticipating: null == isParticipating ? _self.isParticipating : isParticipating // ignore: cast_nullable_to_non_nullable
as bool,participationInfo: freezed == participationInfo ? _self.participationInfo : participationInfo // ignore: cast_nullable_to_non_nullable
as UserGameParticipationModel?,
  ));
}
/// Create a copy of UserGameStatusModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserGameParticipationModelCopyWith<$Res>? get participationInfo {
    if (_self.participationInfo == null) {
    return null;
  }

  return $UserGameParticipationModelCopyWith<$Res>(_self.participationInfo!, (value) {
    return _then(_self.copyWith(participationInfo: value));
  });
}
}


/// Adds pattern-matching-related methods to [UserGameStatusModel].
extension UserGameStatusModelPatterns on UserGameStatusModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserGameStatusModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserGameStatusModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserGameStatusModel value)  $default,){
final _that = this;
switch (_that) {
case _UserGameStatusModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserGameStatusModel value)?  $default,){
final _that = this;
switch (_that) {
case _UserGameStatusModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isParticipating,  UserGameParticipationModel? participationInfo)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserGameStatusModel() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isParticipating,  UserGameParticipationModel? participationInfo)  $default,) {final _that = this;
switch (_that) {
case _UserGameStatusModel():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isParticipating,  UserGameParticipationModel? participationInfo)?  $default,) {final _that = this;
switch (_that) {
case _UserGameStatusModel() when $default != null:
return $default(_that.isParticipating,_that.participationInfo);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserGameStatusModel implements UserGameStatusModel {
  const _UserGameStatusModel({required this.isParticipating, this.participationInfo});
  factory _UserGameStatusModel.fromJson(Map<String, dynamic> json) => _$UserGameStatusModelFromJson(json);

@override final  bool isParticipating;
@override final  UserGameParticipationModel? participationInfo;

/// Create a copy of UserGameStatusModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserGameStatusModelCopyWith<_UserGameStatusModel> get copyWith => __$UserGameStatusModelCopyWithImpl<_UserGameStatusModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserGameStatusModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserGameStatusModel&&(identical(other.isParticipating, isParticipating) || other.isParticipating == isParticipating)&&(identical(other.participationInfo, participationInfo) || other.participationInfo == participationInfo));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,isParticipating,participationInfo);
}

@override
String toString() {
    return 'UserGameStatusModel(isParticipating: $isParticipating, participationInfo: $participationInfo)';
}


}

/// @nodoc
abstract mixin class _$UserGameStatusModelCopyWith<$Res> implements $UserGameStatusModelCopyWith<$Res> {
  factory _$UserGameStatusModelCopyWith(_UserGameStatusModel value, $Res Function(_UserGameStatusModel) _then) = __$UserGameStatusModelCopyWithImpl;
@override @useResult
$Res call({
 bool isParticipating, UserGameParticipationModel? participationInfo
});


@override $UserGameParticipationModelCopyWith<$Res>? get participationInfo;

}
/// @nodoc
class __$UserGameStatusModelCopyWithImpl<$Res>
    implements _$UserGameStatusModelCopyWith<$Res> {
  __$UserGameStatusModelCopyWithImpl(this._self, this._then);

  final _UserGameStatusModel _self;
  final $Res Function(_UserGameStatusModel) _then;

/// Create a copy of UserGameStatusModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isParticipating = null,Object? participationInfo = freezed,}) {
  return _then(_UserGameStatusModel(
isParticipating: null == isParticipating ? _self.isParticipating : isParticipating // ignore: cast_nullable_to_non_nullable
as bool,participationInfo: freezed == participationInfo ? _self.participationInfo : participationInfo // ignore: cast_nullable_to_non_nullable
as UserGameParticipationModel?,
  ));
}

/// Create a copy of UserGameStatusModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserGameParticipationModelCopyWith<$Res>? get participationInfo {
    if (_self.participationInfo == null) {
    return null;
  }

  return $UserGameParticipationModelCopyWith<$Res>(_self.participationInfo!, (value) {
    return _then(_self.copyWith(participationInfo: value));
  });
}
}


/// @nodoc
mixin _$UserGameParticipationModel {

 int get gameId; int get participantId;/// 게임 상태. `WAITING` | `IN_PROGRESS`
 String get gameStatus;/// 팀. `POLICE` | `ROBBER`
 String get team;
/// Create a copy of UserGameParticipationModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserGameParticipationModelCopyWith<UserGameParticipationModel> get copyWith => _$UserGameParticipationModelCopyWithImpl<UserGameParticipationModel>(this as UserGameParticipationModel, _$identity);

  /// Serializes this UserGameParticipationModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as UserGameParticipationModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserGameParticipationModel&&(identical(other.gameId, _this.gameId) || other.gameId == _this.gameId)&&(identical(other.participantId, _this.participantId) || other.participantId == _this.participantId)&&(identical(other.gameStatus, _this.gameStatus) || other.gameStatus == _this.gameStatus)&&(identical(other.team, _this.team) || other.team == _this.team));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UserGameParticipationModel;
  return Object.hash(runtimeType,_this.gameId,_this.participantId,_this.gameStatus,_this.team);
}

@override
String toString() {
  final _this = this as UserGameParticipationModel;
  return 'UserGameParticipationModel(gameId: ${_this.gameId}, participantId: ${_this.participantId}, gameStatus: ${_this.gameStatus}, team: ${_this.team})';
}


}

/// @nodoc
abstract mixin class $UserGameParticipationModelCopyWith<$Res>  {
  factory $UserGameParticipationModelCopyWith(UserGameParticipationModel value, $Res Function(UserGameParticipationModel) _then) = _$UserGameParticipationModelCopyWithImpl;
@useResult
$Res call({
 int gameId, int participantId, String gameStatus, String team
});




}
/// @nodoc
class _$UserGameParticipationModelCopyWithImpl<$Res>
    implements $UserGameParticipationModelCopyWith<$Res> {
  _$UserGameParticipationModelCopyWithImpl(this._self, this._then);

  final UserGameParticipationModel _self;
  final $Res Function(UserGameParticipationModel) _then;

/// Create a copy of UserGameParticipationModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? gameId = null,Object? participantId = null,Object? gameStatus = null,Object? team = null,}) {
  return _then(UserGameParticipationModel(
gameId: null == gameId ? _self.gameId : gameId // ignore: cast_nullable_to_non_nullable
as int,participantId: null == participantId ? _self.participantId : participantId // ignore: cast_nullable_to_non_nullable
as int,gameStatus: null == gameStatus ? _self.gameStatus : gameStatus // ignore: cast_nullable_to_non_nullable
as String,team: null == team ? _self.team : team // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [UserGameParticipationModel].
extension UserGameParticipationModelPatterns on UserGameParticipationModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserGameParticipationModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserGameParticipationModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserGameParticipationModel value)  $default,){
final _that = this;
switch (_that) {
case _UserGameParticipationModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserGameParticipationModel value)?  $default,){
final _that = this;
switch (_that) {
case _UserGameParticipationModel() when $default != null:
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
case _UserGameParticipationModel() when $default != null:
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
case _UserGameParticipationModel():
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
case _UserGameParticipationModel() when $default != null:
return $default(_that.gameId,_that.participantId,_that.gameStatus,_that.team);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserGameParticipationModel implements UserGameParticipationModel {
  const _UserGameParticipationModel({required this.gameId, required this.participantId, required this.gameStatus, required this.team});
  factory _UserGameParticipationModel.fromJson(Map<String, dynamic> json) => _$UserGameParticipationModelFromJson(json);

@override final  int gameId;
@override final  int participantId;
/// 게임 상태. `WAITING` | `IN_PROGRESS`
@override final  String gameStatus;
/// 팀. `POLICE` | `ROBBER`
@override final  String team;

/// Create a copy of UserGameParticipationModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserGameParticipationModelCopyWith<_UserGameParticipationModel> get copyWith => __$UserGameParticipationModelCopyWithImpl<_UserGameParticipationModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserGameParticipationModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserGameParticipationModel&&(identical(other.gameId, gameId) || other.gameId == gameId)&&(identical(other.participantId, participantId) || other.participantId == participantId)&&(identical(other.gameStatus, gameStatus) || other.gameStatus == gameStatus)&&(identical(other.team, team) || other.team == team));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,gameId,participantId,gameStatus,team);
}

@override
String toString() {
    return 'UserGameParticipationModel(gameId: $gameId, participantId: $participantId, gameStatus: $gameStatus, team: $team)';
}


}

/// @nodoc
abstract mixin class _$UserGameParticipationModelCopyWith<$Res> implements $UserGameParticipationModelCopyWith<$Res> {
  factory _$UserGameParticipationModelCopyWith(_UserGameParticipationModel value, $Res Function(_UserGameParticipationModel) _then) = __$UserGameParticipationModelCopyWithImpl;
@override @useResult
$Res call({
 int gameId, int participantId, String gameStatus, String team
});




}
/// @nodoc
class __$UserGameParticipationModelCopyWithImpl<$Res>
    implements _$UserGameParticipationModelCopyWith<$Res> {
  __$UserGameParticipationModelCopyWithImpl(this._self, this._then);

  final _UserGameParticipationModel _self;
  final $Res Function(_UserGameParticipationModel) _then;

/// Create a copy of UserGameParticipationModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? gameId = null,Object? participantId = null,Object? gameStatus = null,Object? team = null,}) {
  return _then(_UserGameParticipationModel(
gameId: null == gameId ? _self.gameId : gameId // ignore: cast_nullable_to_non_nullable
as int,participantId: null == participantId ? _self.participantId : participantId // ignore: cast_nullable_to_non_nullable
as int,gameStatus: null == gameStatus ? _self.gameStatus : gameStatus // ignore: cast_nullable_to_non_nullable
as String,team: null == team ? _self.team : team // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
