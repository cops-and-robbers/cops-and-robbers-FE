// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'lobby_event_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LobbyEventDto {

 String get eventId; int get gameId; String get type; String get timestamp; Map<String, dynamic> get data;
/// Create a copy of LobbyEventDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LobbyEventDtoCopyWith<LobbyEventDto> get copyWith => _$LobbyEventDtoCopyWithImpl<LobbyEventDto>(this as LobbyEventDto, _$identity);

  /// Serializes this LobbyEventDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LobbyEventDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LobbyEventDto&&(identical(other.eventId, _this.eventId) || other.eventId == _this.eventId)&&(identical(other.gameId, _this.gameId) || other.gameId == _this.gameId)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.timestamp, _this.timestamp) || other.timestamp == _this.timestamp)&&const DeepCollectionEquality().equals(other.data, _this.data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LobbyEventDto;
  return Object.hash(runtimeType,_this.eventId,_this.gameId,_this.type,_this.timestamp,const DeepCollectionEquality().hash(_this.data));
}

@override
String toString() {
  final _this = this as LobbyEventDto;
  return 'LobbyEventDto(eventId: ${_this.eventId}, gameId: ${_this.gameId}, type: ${_this.type}, timestamp: ${_this.timestamp}, data: ${_this.data})';
}


}

/// @nodoc
abstract mixin class $LobbyEventDtoCopyWith<$Res>  {
  factory $LobbyEventDtoCopyWith(LobbyEventDto value, $Res Function(LobbyEventDto) _then) = _$LobbyEventDtoCopyWithImpl;
@useResult
$Res call({
 String eventId, int gameId, String type, String timestamp, Map<String, dynamic> data
});




}
/// @nodoc
class _$LobbyEventDtoCopyWithImpl<$Res>
    implements $LobbyEventDtoCopyWith<$Res> {
  _$LobbyEventDtoCopyWithImpl(this._self, this._then);

  final LobbyEventDto _self;
  final $Res Function(LobbyEventDto) _then;

/// Create a copy of LobbyEventDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? eventId = null,Object? gameId = null,Object? type = null,Object? timestamp = null,Object? data = null,}) {
  return _then(LobbyEventDto(
eventId: null == eventId ? _self.eventId : eventId // ignore: cast_nullable_to_non_nullable
as String,gameId: null == gameId ? _self.gameId : gameId // ignore: cast_nullable_to_non_nullable
as int,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as String,data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}

}


/// Adds pattern-matching-related methods to [LobbyEventDto].
extension LobbyEventDtoPatterns on LobbyEventDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LobbyEventDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LobbyEventDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LobbyEventDto value)  $default,){
final _that = this;
switch (_that) {
case _LobbyEventDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LobbyEventDto value)?  $default,){
final _that = this;
switch (_that) {
case _LobbyEventDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String eventId,  int gameId,  String type,  String timestamp,  Map<String, dynamic> data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LobbyEventDto() when $default != null:
return $default(_that.eventId,_that.gameId,_that.type,_that.timestamp,_that.data);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String eventId,  int gameId,  String type,  String timestamp,  Map<String, dynamic> data)  $default,) {final _that = this;
switch (_that) {
case _LobbyEventDto():
return $default(_that.eventId,_that.gameId,_that.type,_that.timestamp,_that.data);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String eventId,  int gameId,  String type,  String timestamp,  Map<String, dynamic> data)?  $default,) {final _that = this;
switch (_that) {
case _LobbyEventDto() when $default != null:
return $default(_that.eventId,_that.gameId,_that.type,_that.timestamp,_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LobbyEventDto implements LobbyEventDto {
  const _LobbyEventDto({required this.eventId, required this.gameId, required this.type, required this.timestamp,  Map<String, dynamic> data = const {}}): _data = data;
  factory _LobbyEventDto.fromJson(Map<String, dynamic> json) => _$LobbyEventDtoFromJson(json);

@override final  String eventId;
@override final  int gameId;
@override final  String type;
@override final  String timestamp;
 final  Map<String, dynamic> _data;
@override@JsonKey() Map<String, dynamic> get data {
  if (_data is EqualUnmodifiableMapView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_data);
}


/// Create a copy of LobbyEventDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LobbyEventDtoCopyWith<_LobbyEventDto> get copyWith => __$LobbyEventDtoCopyWithImpl<_LobbyEventDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LobbyEventDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LobbyEventDto&&(identical(other.eventId, eventId) || other.eventId == eventId)&&(identical(other.gameId, gameId) || other.gameId == gameId)&&(identical(other.type, type) || other.type == type)&&(identical(other.timestamp, timestamp) || other.timestamp == timestamp)&&const DeepCollectionEquality().equals(other.data, _data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,eventId,gameId,type,timestamp,const DeepCollectionEquality().hash(_data));
}

@override
String toString() {
    return 'LobbyEventDto(eventId: $eventId, gameId: $gameId, type: $type, timestamp: $timestamp, data: $data)';
}


}

/// @nodoc
abstract mixin class _$LobbyEventDtoCopyWith<$Res> implements $LobbyEventDtoCopyWith<$Res> {
  factory _$LobbyEventDtoCopyWith(_LobbyEventDto value, $Res Function(_LobbyEventDto) _then) = __$LobbyEventDtoCopyWithImpl;
@override @useResult
$Res call({
 String eventId, int gameId, String type, String timestamp, Map<String, dynamic> data
});




}
/// @nodoc
class __$LobbyEventDtoCopyWithImpl<$Res>
    implements _$LobbyEventDtoCopyWith<$Res> {
  __$LobbyEventDtoCopyWithImpl(this._self, this._then);

  final _LobbyEventDto _self;
  final $Res Function(_LobbyEventDto) _then;

/// Create a copy of LobbyEventDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? eventId = null,Object? gameId = null,Object? type = null,Object? timestamp = null,Object? data = null,}) {
  return _then(_LobbyEventDto(
eventId: null == eventId ? _self.eventId : eventId // ignore: cast_nullable_to_non_nullable
as String,gameId: null == gameId ? _self.gameId : gameId // ignore: cast_nullable_to_non_nullable
as int,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as String,data: null == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}


}


/// @nodoc
mixin _$GameStartData {

 String get message; String get startTime;
/// Create a copy of GameStartData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GameStartDataCopyWith<GameStartData> get copyWith => _$GameStartDataCopyWithImpl<GameStartData>(this as GameStartData, _$identity);

  /// Serializes this GameStartData to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as GameStartData;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GameStartData&&(identical(other.message, _this.message) || other.message == _this.message)&&(identical(other.startTime, _this.startTime) || other.startTime == _this.startTime));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as GameStartData;
  return Object.hash(runtimeType,_this.message,_this.startTime);
}

@override
String toString() {
  final _this = this as GameStartData;
  return 'GameStartData(message: ${_this.message}, startTime: ${_this.startTime})';
}


}

/// @nodoc
abstract mixin class $GameStartDataCopyWith<$Res>  {
  factory $GameStartDataCopyWith(GameStartData value, $Res Function(GameStartData) _then) = _$GameStartDataCopyWithImpl;
@useResult
$Res call({
 String message, String startTime
});




}
/// @nodoc
class _$GameStartDataCopyWithImpl<$Res>
    implements $GameStartDataCopyWith<$Res> {
  _$GameStartDataCopyWithImpl(this._self, this._then);

  final GameStartData _self;
  final $Res Function(GameStartData) _then;

/// Create a copy of GameStartData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? message = null,Object? startTime = null,}) {
  return _then(GameStartData(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,startTime: null == startTime ? _self.startTime : startTime // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [GameStartData].
extension GameStartDataPatterns on GameStartData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GameStartData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GameStartData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GameStartData value)  $default,){
final _that = this;
switch (_that) {
case _GameStartData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GameStartData value)?  $default,){
final _that = this;
switch (_that) {
case _GameStartData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String message,  String startTime)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GameStartData() when $default != null:
return $default(_that.message,_that.startTime);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String message,  String startTime)  $default,) {final _that = this;
switch (_that) {
case _GameStartData():
return $default(_that.message,_that.startTime);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String message,  String startTime)?  $default,) {final _that = this;
switch (_that) {
case _GameStartData() when $default != null:
return $default(_that.message,_that.startTime);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GameStartData implements GameStartData {
  const _GameStartData({required this.message, required this.startTime});
  factory _GameStartData.fromJson(Map<String, dynamic> json) => _$GameStartDataFromJson(json);

@override final  String message;
@override final  String startTime;

/// Create a copy of GameStartData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GameStartDataCopyWith<_GameStartData> get copyWith => __$GameStartDataCopyWithImpl<_GameStartData>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GameStartDataToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GameStartData&&(identical(other.message, message) || other.message == message)&&(identical(other.startTime, startTime) || other.startTime == startTime));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,message,startTime);
}

@override
String toString() {
    return 'GameStartData(message: $message, startTime: $startTime)';
}


}

/// @nodoc
abstract mixin class _$GameStartDataCopyWith<$Res> implements $GameStartDataCopyWith<$Res> {
  factory _$GameStartDataCopyWith(_GameStartData value, $Res Function(_GameStartData) _then) = __$GameStartDataCopyWithImpl;
@override @useResult
$Res call({
 String message, String startTime
});




}
/// @nodoc
class __$GameStartDataCopyWithImpl<$Res>
    implements _$GameStartDataCopyWith<$Res> {
  __$GameStartDataCopyWithImpl(this._self, this._then);

  final _GameStartData _self;
  final $Res Function(_GameStartData) _then;

/// Create a copy of GameStartData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,Object? startTime = null,}) {
  return _then(_GameStartData(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,startTime: null == startTime ? _self.startTime : startTime // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$LobbyParticipantInfo {

 int get participantId; String get nickname; String get team;/// 다음 판에 쓸 티켓이 있는지. 서버가 안 보내면 null이고 준비된 것으로 본다
 bool? get ticketReady;/// 맛보기 티켓이 있는지. 서버가 안 보내면 null이고 없는 것으로 본다 (#818)
 bool? get trialReady;
/// Create a copy of LobbyParticipantInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LobbyParticipantInfoCopyWith<LobbyParticipantInfo> get copyWith => _$LobbyParticipantInfoCopyWithImpl<LobbyParticipantInfo>(this as LobbyParticipantInfo, _$identity);

  /// Serializes this LobbyParticipantInfo to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LobbyParticipantInfo;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LobbyParticipantInfo&&(identical(other.participantId, _this.participantId) || other.participantId == _this.participantId)&&(identical(other.nickname, _this.nickname) || other.nickname == _this.nickname)&&(identical(other.team, _this.team) || other.team == _this.team)&&(identical(other.ticketReady, _this.ticketReady) || other.ticketReady == _this.ticketReady)&&(identical(other.trialReady, _this.trialReady) || other.trialReady == _this.trialReady));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LobbyParticipantInfo;
  return Object.hash(runtimeType,_this.participantId,_this.nickname,_this.team,_this.ticketReady,_this.trialReady);
}

@override
String toString() {
  final _this = this as LobbyParticipantInfo;
  return 'LobbyParticipantInfo(participantId: ${_this.participantId}, nickname: ${_this.nickname}, team: ${_this.team}, ticketReady: ${_this.ticketReady}, trialReady: ${_this.trialReady})';
}


}

/// @nodoc
abstract mixin class $LobbyParticipantInfoCopyWith<$Res>  {
  factory $LobbyParticipantInfoCopyWith(LobbyParticipantInfo value, $Res Function(LobbyParticipantInfo) _then) = _$LobbyParticipantInfoCopyWithImpl;
@useResult
$Res call({
 int participantId, String nickname, String team, bool? ticketReady, bool? trialReady
});




}
/// @nodoc
class _$LobbyParticipantInfoCopyWithImpl<$Res>
    implements $LobbyParticipantInfoCopyWith<$Res> {
  _$LobbyParticipantInfoCopyWithImpl(this._self, this._then);

  final LobbyParticipantInfo _self;
  final $Res Function(LobbyParticipantInfo) _then;

/// Create a copy of LobbyParticipantInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? participantId = null,Object? nickname = null,Object? team = null,Object? ticketReady = freezed,Object? trialReady = freezed,}) {
  return _then(LobbyParticipantInfo(
participantId: null == participantId ? _self.participantId : participantId // ignore: cast_nullable_to_non_nullable
as int,nickname: null == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String,team: null == team ? _self.team : team // ignore: cast_nullable_to_non_nullable
as String,ticketReady: freezed == ticketReady ? _self.ticketReady : ticketReady // ignore: cast_nullable_to_non_nullable
as bool?,trialReady: freezed == trialReady ? _self.trialReady : trialReady // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [LobbyParticipantInfo].
extension LobbyParticipantInfoPatterns on LobbyParticipantInfo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LobbyParticipantInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LobbyParticipantInfo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LobbyParticipantInfo value)  $default,){
final _that = this;
switch (_that) {
case _LobbyParticipantInfo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LobbyParticipantInfo value)?  $default,){
final _that = this;
switch (_that) {
case _LobbyParticipantInfo() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int participantId,  String nickname,  String team,  bool? ticketReady,  bool? trialReady)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LobbyParticipantInfo() when $default != null:
return $default(_that.participantId,_that.nickname,_that.team,_that.ticketReady,_that.trialReady);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int participantId,  String nickname,  String team,  bool? ticketReady,  bool? trialReady)  $default,) {final _that = this;
switch (_that) {
case _LobbyParticipantInfo():
return $default(_that.participantId,_that.nickname,_that.team,_that.ticketReady,_that.trialReady);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int participantId,  String nickname,  String team,  bool? ticketReady,  bool? trialReady)?  $default,) {final _that = this;
switch (_that) {
case _LobbyParticipantInfo() when $default != null:
return $default(_that.participantId,_that.nickname,_that.team,_that.ticketReady,_that.trialReady);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LobbyParticipantInfo implements LobbyParticipantInfo {
  const _LobbyParticipantInfo({required this.participantId, required this.nickname, required this.team, this.ticketReady, this.trialReady});
  factory _LobbyParticipantInfo.fromJson(Map<String, dynamic> json) => _$LobbyParticipantInfoFromJson(json);

@override final  int participantId;
@override final  String nickname;
@override final  String team;
/// 다음 판에 쓸 티켓이 있는지. 서버가 안 보내면 null이고 준비된 것으로 본다
@override final  bool? ticketReady;
/// 맛보기 티켓이 있는지. 서버가 안 보내면 null이고 없는 것으로 본다 (#818)
@override final  bool? trialReady;

/// Create a copy of LobbyParticipantInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LobbyParticipantInfoCopyWith<_LobbyParticipantInfo> get copyWith => __$LobbyParticipantInfoCopyWithImpl<_LobbyParticipantInfo>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LobbyParticipantInfoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LobbyParticipantInfo&&(identical(other.participantId, participantId) || other.participantId == participantId)&&(identical(other.nickname, nickname) || other.nickname == nickname)&&(identical(other.team, team) || other.team == team)&&(identical(other.ticketReady, ticketReady) || other.ticketReady == ticketReady)&&(identical(other.trialReady, trialReady) || other.trialReady == trialReady));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,participantId,nickname,team,ticketReady,trialReady);
}

@override
String toString() {
    return 'LobbyParticipantInfo(participantId: $participantId, nickname: $nickname, team: $team, ticketReady: $ticketReady, trialReady: $trialReady)';
}


}

/// @nodoc
abstract mixin class _$LobbyParticipantInfoCopyWith<$Res> implements $LobbyParticipantInfoCopyWith<$Res> {
  factory _$LobbyParticipantInfoCopyWith(_LobbyParticipantInfo value, $Res Function(_LobbyParticipantInfo) _then) = __$LobbyParticipantInfoCopyWithImpl;
@override @useResult
$Res call({
 int participantId, String nickname, String team, bool? ticketReady, bool? trialReady
});




}
/// @nodoc
class __$LobbyParticipantInfoCopyWithImpl<$Res>
    implements _$LobbyParticipantInfoCopyWith<$Res> {
  __$LobbyParticipantInfoCopyWithImpl(this._self, this._then);

  final _LobbyParticipantInfo _self;
  final $Res Function(_LobbyParticipantInfo) _then;

/// Create a copy of LobbyParticipantInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? participantId = null,Object? nickname = null,Object? team = null,Object? ticketReady = freezed,Object? trialReady = freezed,}) {
  return _then(_LobbyParticipantInfo(
participantId: null == participantId ? _self.participantId : participantId // ignore: cast_nullable_to_non_nullable
as int,nickname: null == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String,team: null == team ? _self.team : team // ignore: cast_nullable_to_non_nullable
as String,ticketReady: freezed == ticketReady ? _self.ticketReady : ticketReady // ignore: cast_nullable_to_non_nullable
as bool?,trialReady: freezed == trialReady ? _self.trialReady : trialReady // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}

// dart format on
