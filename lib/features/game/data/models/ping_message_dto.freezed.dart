// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ping_message_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PingMessageDto {

 String get id; int get gameId; String get pingType; PingLocationDto get location; PingSenderDto get pingSender; String get timestamp;
/// Create a copy of PingMessageDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PingMessageDtoCopyWith<PingMessageDto> get copyWith => _$PingMessageDtoCopyWithImpl<PingMessageDto>(this as PingMessageDto, _$identity);

  /// Serializes this PingMessageDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PingMessageDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PingMessageDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.gameId, _this.gameId) || other.gameId == _this.gameId)&&(identical(other.pingType, _this.pingType) || other.pingType == _this.pingType)&&(identical(other.location, _this.location) || other.location == _this.location)&&(identical(other.pingSender, _this.pingSender) || other.pingSender == _this.pingSender)&&(identical(other.timestamp, _this.timestamp) || other.timestamp == _this.timestamp));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PingMessageDto;
  return Object.hash(runtimeType,_this.id,_this.gameId,_this.pingType,_this.location,_this.pingSender,_this.timestamp);
}

@override
String toString() {
  final _this = this as PingMessageDto;
  return 'PingMessageDto(id: ${_this.id}, gameId: ${_this.gameId}, pingType: ${_this.pingType}, location: ${_this.location}, pingSender: ${_this.pingSender}, timestamp: ${_this.timestamp})';
}


}

/// @nodoc
abstract mixin class $PingMessageDtoCopyWith<$Res>  {
  factory $PingMessageDtoCopyWith(PingMessageDto value, $Res Function(PingMessageDto) _then) = _$PingMessageDtoCopyWithImpl;
@useResult
$Res call({
 String id, int gameId, String pingType, PingLocationDto location, PingSenderDto pingSender, String timestamp
});


$PingLocationDtoCopyWith<$Res> get location;$PingSenderDtoCopyWith<$Res> get pingSender;

}
/// @nodoc
class _$PingMessageDtoCopyWithImpl<$Res>
    implements $PingMessageDtoCopyWith<$Res> {
  _$PingMessageDtoCopyWithImpl(this._self, this._then);

  final PingMessageDto _self;
  final $Res Function(PingMessageDto) _then;

/// Create a copy of PingMessageDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? gameId = null,Object? pingType = null,Object? location = null,Object? pingSender = null,Object? timestamp = null,}) {
  return _then(PingMessageDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,gameId: null == gameId ? _self.gameId : gameId // ignore: cast_nullable_to_non_nullable
as int,pingType: null == pingType ? _self.pingType : pingType // ignore: cast_nullable_to_non_nullable
as String,location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as PingLocationDto,pingSender: null == pingSender ? _self.pingSender : pingSender // ignore: cast_nullable_to_non_nullable
as PingSenderDto,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as String,
  ));
}
/// Create a copy of PingMessageDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PingLocationDtoCopyWith<$Res> get location {
  
  return $PingLocationDtoCopyWith<$Res>(_self.location, (value) {
    return _then(_self.copyWith(location: value));
  });
}/// Create a copy of PingMessageDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PingSenderDtoCopyWith<$Res> get pingSender {
  
  return $PingSenderDtoCopyWith<$Res>(_self.pingSender, (value) {
    return _then(_self.copyWith(pingSender: value));
  });
}
}


/// Adds pattern-matching-related methods to [PingMessageDto].
extension PingMessageDtoPatterns on PingMessageDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PingMessageDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PingMessageDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PingMessageDto value)  $default,){
final _that = this;
switch (_that) {
case _PingMessageDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PingMessageDto value)?  $default,){
final _that = this;
switch (_that) {
case _PingMessageDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  int gameId,  String pingType,  PingLocationDto location,  PingSenderDto pingSender,  String timestamp)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PingMessageDto() when $default != null:
return $default(_that.id,_that.gameId,_that.pingType,_that.location,_that.pingSender,_that.timestamp);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  int gameId,  String pingType,  PingLocationDto location,  PingSenderDto pingSender,  String timestamp)  $default,) {final _that = this;
switch (_that) {
case _PingMessageDto():
return $default(_that.id,_that.gameId,_that.pingType,_that.location,_that.pingSender,_that.timestamp);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  int gameId,  String pingType,  PingLocationDto location,  PingSenderDto pingSender,  String timestamp)?  $default,) {final _that = this;
switch (_that) {
case _PingMessageDto() when $default != null:
return $default(_that.id,_that.gameId,_that.pingType,_that.location,_that.pingSender,_that.timestamp);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PingMessageDto implements PingMessageDto {
  const _PingMessageDto({required this.id, required this.gameId, required this.pingType, required this.location, required this.pingSender, required this.timestamp});
  factory _PingMessageDto.fromJson(Map<String, dynamic> json) => _$PingMessageDtoFromJson(json);

@override final  String id;
@override final  int gameId;
@override final  String pingType;
@override final  PingLocationDto location;
@override final  PingSenderDto pingSender;
@override final  String timestamp;

/// Create a copy of PingMessageDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PingMessageDtoCopyWith<_PingMessageDto> get copyWith => __$PingMessageDtoCopyWithImpl<_PingMessageDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PingMessageDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PingMessageDto&&(identical(other.id, id) || other.id == id)&&(identical(other.gameId, gameId) || other.gameId == gameId)&&(identical(other.pingType, pingType) || other.pingType == pingType)&&(identical(other.location, location) || other.location == location)&&(identical(other.pingSender, pingSender) || other.pingSender == pingSender)&&(identical(other.timestamp, timestamp) || other.timestamp == timestamp));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,gameId,pingType,location,pingSender,timestamp);
}

@override
String toString() {
    return 'PingMessageDto(id: $id, gameId: $gameId, pingType: $pingType, location: $location, pingSender: $pingSender, timestamp: $timestamp)';
}


}

/// @nodoc
abstract mixin class _$PingMessageDtoCopyWith<$Res> implements $PingMessageDtoCopyWith<$Res> {
  factory _$PingMessageDtoCopyWith(_PingMessageDto value, $Res Function(_PingMessageDto) _then) = __$PingMessageDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, int gameId, String pingType, PingLocationDto location, PingSenderDto pingSender, String timestamp
});


@override $PingLocationDtoCopyWith<$Res> get location;@override $PingSenderDtoCopyWith<$Res> get pingSender;

}
/// @nodoc
class __$PingMessageDtoCopyWithImpl<$Res>
    implements _$PingMessageDtoCopyWith<$Res> {
  __$PingMessageDtoCopyWithImpl(this._self, this._then);

  final _PingMessageDto _self;
  final $Res Function(_PingMessageDto) _then;

/// Create a copy of PingMessageDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? gameId = null,Object? pingType = null,Object? location = null,Object? pingSender = null,Object? timestamp = null,}) {
  return _then(_PingMessageDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,gameId: null == gameId ? _self.gameId : gameId // ignore: cast_nullable_to_non_nullable
as int,pingType: null == pingType ? _self.pingType : pingType // ignore: cast_nullable_to_non_nullable
as String,location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as PingLocationDto,pingSender: null == pingSender ? _self.pingSender : pingSender // ignore: cast_nullable_to_non_nullable
as PingSenderDto,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

/// Create a copy of PingMessageDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PingLocationDtoCopyWith<$Res> get location {
  
  return $PingLocationDtoCopyWith<$Res>(_self.location, (value) {
    return _then(_self.copyWith(location: value));
  });
}/// Create a copy of PingMessageDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PingSenderDtoCopyWith<$Res> get pingSender {
  
  return $PingSenderDtoCopyWith<$Res>(_self.pingSender, (value) {
    return _then(_self.copyWith(pingSender: value));
  });
}
}


/// @nodoc
mixin _$PingLocationDto {

 double get latitude; double get longitude;
/// Create a copy of PingLocationDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PingLocationDtoCopyWith<PingLocationDto> get copyWith => _$PingLocationDtoCopyWithImpl<PingLocationDto>(this as PingLocationDto, _$identity);

  /// Serializes this PingLocationDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PingLocationDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PingLocationDto&&(identical(other.latitude, _this.latitude) || other.latitude == _this.latitude)&&(identical(other.longitude, _this.longitude) || other.longitude == _this.longitude));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PingLocationDto;
  return Object.hash(runtimeType,_this.latitude,_this.longitude);
}

@override
String toString() {
  final _this = this as PingLocationDto;
  return 'PingLocationDto(latitude: ${_this.latitude}, longitude: ${_this.longitude})';
}


}

/// @nodoc
abstract mixin class $PingLocationDtoCopyWith<$Res>  {
  factory $PingLocationDtoCopyWith(PingLocationDto value, $Res Function(PingLocationDto) _then) = _$PingLocationDtoCopyWithImpl;
@useResult
$Res call({
 double latitude, double longitude
});




}
/// @nodoc
class _$PingLocationDtoCopyWithImpl<$Res>
    implements $PingLocationDtoCopyWith<$Res> {
  _$PingLocationDtoCopyWithImpl(this._self, this._then);

  final PingLocationDto _self;
  final $Res Function(PingLocationDto) _then;

/// Create a copy of PingLocationDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? latitude = null,Object? longitude = null,}) {
  return _then(PingLocationDto(
latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [PingLocationDto].
extension PingLocationDtoPatterns on PingLocationDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PingLocationDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PingLocationDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PingLocationDto value)  $default,){
final _that = this;
switch (_that) {
case _PingLocationDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PingLocationDto value)?  $default,){
final _that = this;
switch (_that) {
case _PingLocationDto() when $default != null:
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
case _PingLocationDto() when $default != null:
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
case _PingLocationDto():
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
case _PingLocationDto() when $default != null:
return $default(_that.latitude,_that.longitude);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PingLocationDto implements PingLocationDto {
  const _PingLocationDto({required this.latitude, required this.longitude});
  factory _PingLocationDto.fromJson(Map<String, dynamic> json) => _$PingLocationDtoFromJson(json);

@override final  double latitude;
@override final  double longitude;

/// Create a copy of PingLocationDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PingLocationDtoCopyWith<_PingLocationDto> get copyWith => __$PingLocationDtoCopyWithImpl<_PingLocationDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PingLocationDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PingLocationDto&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,latitude,longitude);
}

@override
String toString() {
    return 'PingLocationDto(latitude: $latitude, longitude: $longitude)';
}


}

/// @nodoc
abstract mixin class _$PingLocationDtoCopyWith<$Res> implements $PingLocationDtoCopyWith<$Res> {
  factory _$PingLocationDtoCopyWith(_PingLocationDto value, $Res Function(_PingLocationDto) _then) = __$PingLocationDtoCopyWithImpl;
@override @useResult
$Res call({
 double latitude, double longitude
});




}
/// @nodoc
class __$PingLocationDtoCopyWithImpl<$Res>
    implements _$PingLocationDtoCopyWith<$Res> {
  __$PingLocationDtoCopyWithImpl(this._self, this._then);

  final _PingLocationDto _self;
  final $Res Function(_PingLocationDto) _then;

/// Create a copy of PingLocationDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? latitude = null,Object? longitude = null,}) {
  return _then(_PingLocationDto(
latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$PingSenderDto {

 int get participantId; String get nickname;
/// Create a copy of PingSenderDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PingSenderDtoCopyWith<PingSenderDto> get copyWith => _$PingSenderDtoCopyWithImpl<PingSenderDto>(this as PingSenderDto, _$identity);

  /// Serializes this PingSenderDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PingSenderDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PingSenderDto&&(identical(other.participantId, _this.participantId) || other.participantId == _this.participantId)&&(identical(other.nickname, _this.nickname) || other.nickname == _this.nickname));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PingSenderDto;
  return Object.hash(runtimeType,_this.participantId,_this.nickname);
}

@override
String toString() {
  final _this = this as PingSenderDto;
  return 'PingSenderDto(participantId: ${_this.participantId}, nickname: ${_this.nickname})';
}


}

/// @nodoc
abstract mixin class $PingSenderDtoCopyWith<$Res>  {
  factory $PingSenderDtoCopyWith(PingSenderDto value, $Res Function(PingSenderDto) _then) = _$PingSenderDtoCopyWithImpl;
@useResult
$Res call({
 int participantId, String nickname
});




}
/// @nodoc
class _$PingSenderDtoCopyWithImpl<$Res>
    implements $PingSenderDtoCopyWith<$Res> {
  _$PingSenderDtoCopyWithImpl(this._self, this._then);

  final PingSenderDto _self;
  final $Res Function(PingSenderDto) _then;

/// Create a copy of PingSenderDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? participantId = null,Object? nickname = null,}) {
  return _then(PingSenderDto(
participantId: null == participantId ? _self.participantId : participantId // ignore: cast_nullable_to_non_nullable
as int,nickname: null == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [PingSenderDto].
extension PingSenderDtoPatterns on PingSenderDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PingSenderDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PingSenderDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PingSenderDto value)  $default,){
final _that = this;
switch (_that) {
case _PingSenderDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PingSenderDto value)?  $default,){
final _that = this;
switch (_that) {
case _PingSenderDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int participantId,  String nickname)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PingSenderDto() when $default != null:
return $default(_that.participantId,_that.nickname);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int participantId,  String nickname)  $default,) {final _that = this;
switch (_that) {
case _PingSenderDto():
return $default(_that.participantId,_that.nickname);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int participantId,  String nickname)?  $default,) {final _that = this;
switch (_that) {
case _PingSenderDto() when $default != null:
return $default(_that.participantId,_that.nickname);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PingSenderDto implements PingSenderDto {
  const _PingSenderDto({required this.participantId, required this.nickname});
  factory _PingSenderDto.fromJson(Map<String, dynamic> json) => _$PingSenderDtoFromJson(json);

@override final  int participantId;
@override final  String nickname;

/// Create a copy of PingSenderDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PingSenderDtoCopyWith<_PingSenderDto> get copyWith => __$PingSenderDtoCopyWithImpl<_PingSenderDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PingSenderDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PingSenderDto&&(identical(other.participantId, participantId) || other.participantId == participantId)&&(identical(other.nickname, nickname) || other.nickname == nickname));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,participantId,nickname);
}

@override
String toString() {
    return 'PingSenderDto(participantId: $participantId, nickname: $nickname)';
}


}

/// @nodoc
abstract mixin class _$PingSenderDtoCopyWith<$Res> implements $PingSenderDtoCopyWith<$Res> {
  factory _$PingSenderDtoCopyWith(_PingSenderDto value, $Res Function(_PingSenderDto) _then) = __$PingSenderDtoCopyWithImpl;
@override @useResult
$Res call({
 int participantId, String nickname
});




}
/// @nodoc
class __$PingSenderDtoCopyWithImpl<$Res>
    implements _$PingSenderDtoCopyWith<$Res> {
  __$PingSenderDtoCopyWithImpl(this._self, this._then);

  final _PingSenderDto _self;
  final $Res Function(_PingSenderDto) _then;

/// Create a copy of PingSenderDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? participantId = null,Object? nickname = null,}) {
  return _then(_PingSenderDto(
participantId: null == participantId ? _self.participantId : participantId // ignore: cast_nullable_to_non_nullable
as int,nickname: null == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
