// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'game_state_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ParticipantInfoModel {

 int get participantId; String get nickname; String get team; String get status;
/// Create a copy of ParticipantInfoModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ParticipantInfoModelCopyWith<ParticipantInfoModel> get copyWith => _$ParticipantInfoModelCopyWithImpl<ParticipantInfoModel>(this as ParticipantInfoModel, _$identity);

  /// Serializes this ParticipantInfoModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ParticipantInfoModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ParticipantInfoModel&&(identical(other.participantId, _this.participantId) || other.participantId == _this.participantId)&&(identical(other.nickname, _this.nickname) || other.nickname == _this.nickname)&&(identical(other.team, _this.team) || other.team == _this.team)&&(identical(other.status, _this.status) || other.status == _this.status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ParticipantInfoModel;
  return Object.hash(runtimeType,_this.participantId,_this.nickname,_this.team,_this.status);
}

@override
String toString() {
  final _this = this as ParticipantInfoModel;
  return 'ParticipantInfoModel(participantId: ${_this.participantId}, nickname: ${_this.nickname}, team: ${_this.team}, status: ${_this.status})';
}


}

/// @nodoc
abstract mixin class $ParticipantInfoModelCopyWith<$Res>  {
  factory $ParticipantInfoModelCopyWith(ParticipantInfoModel value, $Res Function(ParticipantInfoModel) _then) = _$ParticipantInfoModelCopyWithImpl;
@useResult
$Res call({
 int participantId, String nickname, String team, String status
});




}
/// @nodoc
class _$ParticipantInfoModelCopyWithImpl<$Res>
    implements $ParticipantInfoModelCopyWith<$Res> {
  _$ParticipantInfoModelCopyWithImpl(this._self, this._then);

  final ParticipantInfoModel _self;
  final $Res Function(ParticipantInfoModel) _then;

/// Create a copy of ParticipantInfoModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? participantId = null,Object? nickname = null,Object? team = null,Object? status = null,}) {
  return _then(ParticipantInfoModel(
participantId: null == participantId ? _self.participantId : participantId // ignore: cast_nullable_to_non_nullable
as int,nickname: null == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String,team: null == team ? _self.team : team // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ParticipantInfoModel].
extension ParticipantInfoModelPatterns on ParticipantInfoModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ParticipantInfoModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ParticipantInfoModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ParticipantInfoModel value)  $default,){
final _that = this;
switch (_that) {
case _ParticipantInfoModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ParticipantInfoModel value)?  $default,){
final _that = this;
switch (_that) {
case _ParticipantInfoModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int participantId,  String nickname,  String team,  String status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ParticipantInfoModel() when $default != null:
return $default(_that.participantId,_that.nickname,_that.team,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int participantId,  String nickname,  String team,  String status)  $default,) {final _that = this;
switch (_that) {
case _ParticipantInfoModel():
return $default(_that.participantId,_that.nickname,_that.team,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int participantId,  String nickname,  String team,  String status)?  $default,) {final _that = this;
switch (_that) {
case _ParticipantInfoModel() when $default != null:
return $default(_that.participantId,_that.nickname,_that.team,_that.status);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ParticipantInfoModel implements ParticipantInfoModel {
  const _ParticipantInfoModel({required this.participantId, required this.nickname, required this.team, required this.status});
  factory _ParticipantInfoModel.fromJson(Map<String, dynamic> json) => _$ParticipantInfoModelFromJson(json);

@override final  int participantId;
@override final  String nickname;
@override final  String team;
@override final  String status;

/// Create a copy of ParticipantInfoModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ParticipantInfoModelCopyWith<_ParticipantInfoModel> get copyWith => __$ParticipantInfoModelCopyWithImpl<_ParticipantInfoModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ParticipantInfoModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ParticipantInfoModel&&(identical(other.participantId, participantId) || other.participantId == participantId)&&(identical(other.nickname, nickname) || other.nickname == nickname)&&(identical(other.team, team) || other.team == team)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,participantId,nickname,team,status);
}

@override
String toString() {
    return 'ParticipantInfoModel(participantId: $participantId, nickname: $nickname, team: $team, status: $status)';
}


}

/// @nodoc
abstract mixin class _$ParticipantInfoModelCopyWith<$Res> implements $ParticipantInfoModelCopyWith<$Res> {
  factory _$ParticipantInfoModelCopyWith(_ParticipantInfoModel value, $Res Function(_ParticipantInfoModel) _then) = __$ParticipantInfoModelCopyWithImpl;
@override @useResult
$Res call({
 int participantId, String nickname, String team, String status
});




}
/// @nodoc
class __$ParticipantInfoModelCopyWithImpl<$Res>
    implements _$ParticipantInfoModelCopyWith<$Res> {
  __$ParticipantInfoModelCopyWithImpl(this._self, this._then);

  final _ParticipantInfoModel _self;
  final $Res Function(_ParticipantInfoModel) _then;

/// Create a copy of ParticipantInfoModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? participantId = null,Object? nickname = null,Object? team = null,Object? status = null,}) {
  return _then(_ParticipantInfoModel(
participantId: null == participantId ? _self.participantId : participantId // ignore: cast_nullable_to_non_nullable
as int,nickname: null == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String,team: null == team ? _self.team : team // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$RobberLocationInfoModel {

 int get participantId; String get nickname; double get latitude; double get longitude;/// 위치 주인의 팀 ("POLICE" | "ROBBER"). 키가 없는 응답은 도둑
 String get team;
/// Create a copy of RobberLocationInfoModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RobberLocationInfoModelCopyWith<RobberLocationInfoModel> get copyWith => _$RobberLocationInfoModelCopyWithImpl<RobberLocationInfoModel>(this as RobberLocationInfoModel, _$identity);

  /// Serializes this RobberLocationInfoModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RobberLocationInfoModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RobberLocationInfoModel&&(identical(other.participantId, _this.participantId) || other.participantId == _this.participantId)&&(identical(other.nickname, _this.nickname) || other.nickname == _this.nickname)&&(identical(other.latitude, _this.latitude) || other.latitude == _this.latitude)&&(identical(other.longitude, _this.longitude) || other.longitude == _this.longitude)&&(identical(other.team, _this.team) || other.team == _this.team));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RobberLocationInfoModel;
  return Object.hash(runtimeType,_this.participantId,_this.nickname,_this.latitude,_this.longitude,_this.team);
}

@override
String toString() {
  final _this = this as RobberLocationInfoModel;
  return 'RobberLocationInfoModel(participantId: ${_this.participantId}, nickname: ${_this.nickname}, latitude: ${_this.latitude}, longitude: ${_this.longitude}, team: ${_this.team})';
}


}

/// @nodoc
abstract mixin class $RobberLocationInfoModelCopyWith<$Res>  {
  factory $RobberLocationInfoModelCopyWith(RobberLocationInfoModel value, $Res Function(RobberLocationInfoModel) _then) = _$RobberLocationInfoModelCopyWithImpl;
@useResult
$Res call({
 int participantId, String nickname, double latitude, double longitude, String team
});




}
/// @nodoc
class _$RobberLocationInfoModelCopyWithImpl<$Res>
    implements $RobberLocationInfoModelCopyWith<$Res> {
  _$RobberLocationInfoModelCopyWithImpl(this._self, this._then);

  final RobberLocationInfoModel _self;
  final $Res Function(RobberLocationInfoModel) _then;

/// Create a copy of RobberLocationInfoModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? participantId = null,Object? nickname = null,Object? latitude = null,Object? longitude = null,Object? team = null,}) {
  return _then(RobberLocationInfoModel(
participantId: null == participantId ? _self.participantId : participantId // ignore: cast_nullable_to_non_nullable
as int,nickname: null == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String,latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,team: null == team ? _self.team : team // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [RobberLocationInfoModel].
extension RobberLocationInfoModelPatterns on RobberLocationInfoModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RobberLocationInfoModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RobberLocationInfoModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RobberLocationInfoModel value)  $default,){
final _that = this;
switch (_that) {
case _RobberLocationInfoModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RobberLocationInfoModel value)?  $default,){
final _that = this;
switch (_that) {
case _RobberLocationInfoModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int participantId,  String nickname,  double latitude,  double longitude,  String team)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RobberLocationInfoModel() when $default != null:
return $default(_that.participantId,_that.nickname,_that.latitude,_that.longitude,_that.team);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int participantId,  String nickname,  double latitude,  double longitude,  String team)  $default,) {final _that = this;
switch (_that) {
case _RobberLocationInfoModel():
return $default(_that.participantId,_that.nickname,_that.latitude,_that.longitude,_that.team);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int participantId,  String nickname,  double latitude,  double longitude,  String team)?  $default,) {final _that = this;
switch (_that) {
case _RobberLocationInfoModel() when $default != null:
return $default(_that.participantId,_that.nickname,_that.latitude,_that.longitude,_that.team);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RobberLocationInfoModel implements RobberLocationInfoModel {
  const _RobberLocationInfoModel({required this.participantId, required this.nickname, required this.latitude, required this.longitude, this.team = 'ROBBER'});
  factory _RobberLocationInfoModel.fromJson(Map<String, dynamic> json) => _$RobberLocationInfoModelFromJson(json);

@override final  int participantId;
@override final  String nickname;
@override final  double latitude;
@override final  double longitude;
/// 위치 주인의 팀 ("POLICE" | "ROBBER"). 키가 없는 응답은 도둑
@override@JsonKey() final  String team;

/// Create a copy of RobberLocationInfoModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RobberLocationInfoModelCopyWith<_RobberLocationInfoModel> get copyWith => __$RobberLocationInfoModelCopyWithImpl<_RobberLocationInfoModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RobberLocationInfoModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RobberLocationInfoModel&&(identical(other.participantId, participantId) || other.participantId == participantId)&&(identical(other.nickname, nickname) || other.nickname == nickname)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.team, team) || other.team == team));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,participantId,nickname,latitude,longitude,team);
}

@override
String toString() {
    return 'RobberLocationInfoModel(participantId: $participantId, nickname: $nickname, latitude: $latitude, longitude: $longitude, team: $team)';
}


}

/// @nodoc
abstract mixin class _$RobberLocationInfoModelCopyWith<$Res> implements $RobberLocationInfoModelCopyWith<$Res> {
  factory _$RobberLocationInfoModelCopyWith(_RobberLocationInfoModel value, $Res Function(_RobberLocationInfoModel) _then) = __$RobberLocationInfoModelCopyWithImpl;
@override @useResult
$Res call({
 int participantId, String nickname, double latitude, double longitude, String team
});




}
/// @nodoc
class __$RobberLocationInfoModelCopyWithImpl<$Res>
    implements _$RobberLocationInfoModelCopyWith<$Res> {
  __$RobberLocationInfoModelCopyWithImpl(this._self, this._then);

  final _RobberLocationInfoModel _self;
  final $Res Function(_RobberLocationInfoModel) _then;

/// Create a copy of RobberLocationInfoModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? participantId = null,Object? nickname = null,Object? latitude = null,Object? longitude = null,Object? team = null,}) {
  return _then(_RobberLocationInfoModel(
participantId: null == participantId ? _self.participantId : participantId // ignore: cast_nullable_to_non_nullable
as int,nickname: null == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String,latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,team: null == team ? _self.team : team // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$GameStateModel {

 List<RobberLocationInfoModel> get robberLocations; List<ParticipantInfoModel> get participants;/// 쫓는 쪽 시야 반경(m). null이면 구역 전체, 좀비 모드에서만 값이 있다
 int? get chaserVisionRadiusInMeters;/// 쫓기는 쪽 시야 반경(m). null이면 구역 전체, 좀비 모드에서만 값이 있다
 int? get runnerVisionRadiusInMeters;/// 지금 판. 현상수배에서만 값이 있다
 WantedRoundModel? get wanted;
/// Create a copy of GameStateModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GameStateModelCopyWith<GameStateModel> get copyWith => _$GameStateModelCopyWithImpl<GameStateModel>(this as GameStateModel, _$identity);

  /// Serializes this GameStateModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as GameStateModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GameStateModel&&const DeepCollectionEquality().equals(other.robberLocations, _this.robberLocations)&&const DeepCollectionEquality().equals(other.participants, _this.participants)&&(identical(other.chaserVisionRadiusInMeters, _this.chaserVisionRadiusInMeters) || other.chaserVisionRadiusInMeters == _this.chaserVisionRadiusInMeters)&&(identical(other.runnerVisionRadiusInMeters, _this.runnerVisionRadiusInMeters) || other.runnerVisionRadiusInMeters == _this.runnerVisionRadiusInMeters)&&(identical(other.wanted, _this.wanted) || other.wanted == _this.wanted));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as GameStateModel;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.robberLocations),const DeepCollectionEquality().hash(_this.participants),_this.chaserVisionRadiusInMeters,_this.runnerVisionRadiusInMeters,_this.wanted);
}

@override
String toString() {
  final _this = this as GameStateModel;
  return 'GameStateModel(robberLocations: ${_this.robberLocations}, participants: ${_this.participants}, chaserVisionRadiusInMeters: ${_this.chaserVisionRadiusInMeters}, runnerVisionRadiusInMeters: ${_this.runnerVisionRadiusInMeters}, wanted: ${_this.wanted})';
}


}

/// @nodoc
abstract mixin class $GameStateModelCopyWith<$Res>  {
  factory $GameStateModelCopyWith(GameStateModel value, $Res Function(GameStateModel) _then) = _$GameStateModelCopyWithImpl;
@useResult
$Res call({
 List<RobberLocationInfoModel> robberLocations, List<ParticipantInfoModel> participants, int? chaserVisionRadiusInMeters, int? runnerVisionRadiusInMeters, WantedRoundModel? wanted
});


$WantedRoundModelCopyWith<$Res>? get wanted;

}
/// @nodoc
class _$GameStateModelCopyWithImpl<$Res>
    implements $GameStateModelCopyWith<$Res> {
  _$GameStateModelCopyWithImpl(this._self, this._then);

  final GameStateModel _self;
  final $Res Function(GameStateModel) _then;

/// Create a copy of GameStateModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? robberLocations = null,Object? participants = null,Object? chaserVisionRadiusInMeters = freezed,Object? runnerVisionRadiusInMeters = freezed,Object? wanted = freezed,}) {
  return _then(GameStateModel(
robberLocations: null == robberLocations ? _self.robberLocations : robberLocations // ignore: cast_nullable_to_non_nullable
as List<RobberLocationInfoModel>,participants: null == participants ? _self.participants : participants // ignore: cast_nullable_to_non_nullable
as List<ParticipantInfoModel>,chaserVisionRadiusInMeters: freezed == chaserVisionRadiusInMeters ? _self.chaserVisionRadiusInMeters : chaserVisionRadiusInMeters // ignore: cast_nullable_to_non_nullable
as int?,runnerVisionRadiusInMeters: freezed == runnerVisionRadiusInMeters ? _self.runnerVisionRadiusInMeters : runnerVisionRadiusInMeters // ignore: cast_nullable_to_non_nullable
as int?,wanted: freezed == wanted ? _self.wanted : wanted // ignore: cast_nullable_to_non_nullable
as WantedRoundModel?,
  ));
}
/// Create a copy of GameStateModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WantedRoundModelCopyWith<$Res>? get wanted {
    if (_self.wanted == null) {
    return null;
  }

  return $WantedRoundModelCopyWith<$Res>(_self.wanted!, (value) {
    return _then(_self.copyWith(wanted: value));
  });
}
}


/// Adds pattern-matching-related methods to [GameStateModel].
extension GameStateModelPatterns on GameStateModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GameStateModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GameStateModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GameStateModel value)  $default,){
final _that = this;
switch (_that) {
case _GameStateModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GameStateModel value)?  $default,){
final _that = this;
switch (_that) {
case _GameStateModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<RobberLocationInfoModel> robberLocations,  List<ParticipantInfoModel> participants,  int? chaserVisionRadiusInMeters,  int? runnerVisionRadiusInMeters,  WantedRoundModel? wanted)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GameStateModel() when $default != null:
return $default(_that.robberLocations,_that.participants,_that.chaserVisionRadiusInMeters,_that.runnerVisionRadiusInMeters,_that.wanted);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<RobberLocationInfoModel> robberLocations,  List<ParticipantInfoModel> participants,  int? chaserVisionRadiusInMeters,  int? runnerVisionRadiusInMeters,  WantedRoundModel? wanted)  $default,) {final _that = this;
switch (_that) {
case _GameStateModel():
return $default(_that.robberLocations,_that.participants,_that.chaserVisionRadiusInMeters,_that.runnerVisionRadiusInMeters,_that.wanted);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<RobberLocationInfoModel> robberLocations,  List<ParticipantInfoModel> participants,  int? chaserVisionRadiusInMeters,  int? runnerVisionRadiusInMeters,  WantedRoundModel? wanted)?  $default,) {final _that = this;
switch (_that) {
case _GameStateModel() when $default != null:
return $default(_that.robberLocations,_that.participants,_that.chaserVisionRadiusInMeters,_that.runnerVisionRadiusInMeters,_that.wanted);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GameStateModel implements GameStateModel {
  const _GameStateModel({ List<RobberLocationInfoModel> robberLocations = const [],  List<ParticipantInfoModel> participants = const [], this.chaserVisionRadiusInMeters, this.runnerVisionRadiusInMeters, this.wanted}): _robberLocations = robberLocations,_participants = participants;
  factory _GameStateModel.fromJson(Map<String, dynamic> json) => _$GameStateModelFromJson(json);

 final  List<RobberLocationInfoModel> _robberLocations;
@override@JsonKey() List<RobberLocationInfoModel> get robberLocations {
  if (_robberLocations is EqualUnmodifiableListView) return _robberLocations;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_robberLocations);
}

 final  List<ParticipantInfoModel> _participants;
@override@JsonKey() List<ParticipantInfoModel> get participants {
  if (_participants is EqualUnmodifiableListView) return _participants;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_participants);
}

/// 쫓는 쪽 시야 반경(m). null이면 구역 전체, 좀비 모드에서만 값이 있다
@override final  int? chaserVisionRadiusInMeters;
/// 쫓기는 쪽 시야 반경(m). null이면 구역 전체, 좀비 모드에서만 값이 있다
@override final  int? runnerVisionRadiusInMeters;
/// 지금 판. 현상수배에서만 값이 있다
@override final  WantedRoundModel? wanted;

/// Create a copy of GameStateModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GameStateModelCopyWith<_GameStateModel> get copyWith => __$GameStateModelCopyWithImpl<_GameStateModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GameStateModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GameStateModel&&const DeepCollectionEquality().equals(other.robberLocations, _robberLocations)&&const DeepCollectionEquality().equals(other.participants, _participants)&&(identical(other.chaserVisionRadiusInMeters, chaserVisionRadiusInMeters) || other.chaserVisionRadiusInMeters == chaserVisionRadiusInMeters)&&(identical(other.runnerVisionRadiusInMeters, runnerVisionRadiusInMeters) || other.runnerVisionRadiusInMeters == runnerVisionRadiusInMeters)&&(identical(other.wanted, wanted) || other.wanted == wanted));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_robberLocations),const DeepCollectionEquality().hash(_participants),chaserVisionRadiusInMeters,runnerVisionRadiusInMeters,wanted);
}

@override
String toString() {
    return 'GameStateModel(robberLocations: $robberLocations, participants: $participants, chaserVisionRadiusInMeters: $chaserVisionRadiusInMeters, runnerVisionRadiusInMeters: $runnerVisionRadiusInMeters, wanted: $wanted)';
}


}

/// @nodoc
abstract mixin class _$GameStateModelCopyWith<$Res> implements $GameStateModelCopyWith<$Res> {
  factory _$GameStateModelCopyWith(_GameStateModel value, $Res Function(_GameStateModel) _then) = __$GameStateModelCopyWithImpl;
@override @useResult
$Res call({
 List<RobberLocationInfoModel> robberLocations, List<ParticipantInfoModel> participants, int? chaserVisionRadiusInMeters, int? runnerVisionRadiusInMeters, WantedRoundModel? wanted
});


@override $WantedRoundModelCopyWith<$Res>? get wanted;

}
/// @nodoc
class __$GameStateModelCopyWithImpl<$Res>
    implements _$GameStateModelCopyWith<$Res> {
  __$GameStateModelCopyWithImpl(this._self, this._then);

  final _GameStateModel _self;
  final $Res Function(_GameStateModel) _then;

/// Create a copy of GameStateModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? robberLocations = null,Object? participants = null,Object? chaserVisionRadiusInMeters = freezed,Object? runnerVisionRadiusInMeters = freezed,Object? wanted = freezed,}) {
  return _then(_GameStateModel(
robberLocations: null == robberLocations ? _self._robberLocations : robberLocations // ignore: cast_nullable_to_non_nullable
as List<RobberLocationInfoModel>,participants: null == participants ? _self._participants : participants // ignore: cast_nullable_to_non_nullable
as List<ParticipantInfoModel>,chaserVisionRadiusInMeters: freezed == chaserVisionRadiusInMeters ? _self.chaserVisionRadiusInMeters : chaserVisionRadiusInMeters // ignore: cast_nullable_to_non_nullable
as int?,runnerVisionRadiusInMeters: freezed == runnerVisionRadiusInMeters ? _self.runnerVisionRadiusInMeters : runnerVisionRadiusInMeters // ignore: cast_nullable_to_non_nullable
as int?,wanted: freezed == wanted ? _self.wanted : wanted // ignore: cast_nullable_to_non_nullable
as WantedRoundModel?,
  ));
}

/// Create a copy of GameStateModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WantedRoundModelCopyWith<$Res>? get wanted {
    if (_self.wanted == null) {
    return null;
  }

  return $WantedRoundModelCopyWith<$Res>(_self.wanted!, (value) {
    return _then(_self.copyWith(wanted: value));
  });
}
}

// dart format on
