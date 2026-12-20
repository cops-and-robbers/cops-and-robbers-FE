// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'game_event_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GameEventModel {

 String get eventId;@JsonKey(unknownEnumValue: GameEventType.unknown) GameEventType get type; String get timestamp; Map<String, dynamic> get data;
/// Create a copy of GameEventModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GameEventModelCopyWith<GameEventModel> get copyWith => _$GameEventModelCopyWithImpl<GameEventModel>(this as GameEventModel, _$identity);

  /// Serializes this GameEventModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as GameEventModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GameEventModel&&(identical(other.eventId, _this.eventId) || other.eventId == _this.eventId)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.timestamp, _this.timestamp) || other.timestamp == _this.timestamp)&&const DeepCollectionEquality().equals(other.data, _this.data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as GameEventModel;
  return Object.hash(runtimeType,_this.eventId,_this.type,_this.timestamp,const DeepCollectionEquality().hash(_this.data));
}

@override
String toString() {
  final _this = this as GameEventModel;
  return 'GameEventModel(eventId: ${_this.eventId}, type: ${_this.type}, timestamp: ${_this.timestamp}, data: ${_this.data})';
}


}

/// @nodoc
abstract mixin class $GameEventModelCopyWith<$Res>  {
  factory $GameEventModelCopyWith(GameEventModel value, $Res Function(GameEventModel) _then) = _$GameEventModelCopyWithImpl;
@useResult
$Res call({
 String eventId,@JsonKey(unknownEnumValue: GameEventType.unknown) GameEventType type, String timestamp, Map<String, dynamic> data
});




}
/// @nodoc
class _$GameEventModelCopyWithImpl<$Res>
    implements $GameEventModelCopyWith<$Res> {
  _$GameEventModelCopyWithImpl(this._self, this._then);

  final GameEventModel _self;
  final $Res Function(GameEventModel) _then;

/// Create a copy of GameEventModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? eventId = null,Object? type = null,Object? timestamp = null,Object? data = null,}) {
  return _then(GameEventModel(
eventId: null == eventId ? _self.eventId : eventId // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as GameEventType,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as String,data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}

}


/// Adds pattern-matching-related methods to [GameEventModel].
extension GameEventModelPatterns on GameEventModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GameEventModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GameEventModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GameEventModel value)  $default,){
final _that = this;
switch (_that) {
case _GameEventModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GameEventModel value)?  $default,){
final _that = this;
switch (_that) {
case _GameEventModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String eventId, @JsonKey(unknownEnumValue: GameEventType.unknown)  GameEventType type,  String timestamp,  Map<String, dynamic> data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GameEventModel() when $default != null:
return $default(_that.eventId,_that.type,_that.timestamp,_that.data);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String eventId, @JsonKey(unknownEnumValue: GameEventType.unknown)  GameEventType type,  String timestamp,  Map<String, dynamic> data)  $default,) {final _that = this;
switch (_that) {
case _GameEventModel():
return $default(_that.eventId,_that.type,_that.timestamp,_that.data);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String eventId, @JsonKey(unknownEnumValue: GameEventType.unknown)  GameEventType type,  String timestamp,  Map<String, dynamic> data)?  $default,) {final _that = this;
switch (_that) {
case _GameEventModel() when $default != null:
return $default(_that.eventId,_that.type,_that.timestamp,_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GameEventModel implements GameEventModel {
  const _GameEventModel({this.eventId = '', @JsonKey(unknownEnumValue: GameEventType.unknown) required this.type, this.timestamp = '',  Map<String, dynamic> data = const {}}): _data = data;
  factory _GameEventModel.fromJson(Map<String, dynamic> json) => _$GameEventModelFromJson(json);

@override@JsonKey() final  String eventId;
@override@JsonKey(unknownEnumValue: GameEventType.unknown) final  GameEventType type;
@override@JsonKey() final  String timestamp;
 final  Map<String, dynamic> _data;
@override@JsonKey() Map<String, dynamic> get data {
  if (_data is EqualUnmodifiableMapView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_data);
}


/// Create a copy of GameEventModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GameEventModelCopyWith<_GameEventModel> get copyWith => __$GameEventModelCopyWithImpl<_GameEventModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GameEventModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GameEventModel&&(identical(other.eventId, eventId) || other.eventId == eventId)&&(identical(other.type, type) || other.type == type)&&(identical(other.timestamp, timestamp) || other.timestamp == timestamp)&&const DeepCollectionEquality().equals(other.data, _data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,eventId,type,timestamp,const DeepCollectionEquality().hash(_data));
}

@override
String toString() {
    return 'GameEventModel(eventId: $eventId, type: $type, timestamp: $timestamp, data: $data)';
}


}

/// @nodoc
abstract mixin class _$GameEventModelCopyWith<$Res> implements $GameEventModelCopyWith<$Res> {
  factory _$GameEventModelCopyWith(_GameEventModel value, $Res Function(_GameEventModel) _then) = __$GameEventModelCopyWithImpl;
@override @useResult
$Res call({
 String eventId,@JsonKey(unknownEnumValue: GameEventType.unknown) GameEventType type, String timestamp, Map<String, dynamic> data
});




}
/// @nodoc
class __$GameEventModelCopyWithImpl<$Res>
    implements _$GameEventModelCopyWith<$Res> {
  __$GameEventModelCopyWithImpl(this._self, this._then);

  final _GameEventModel _self;
  final $Res Function(_GameEventModel) _then;

/// Create a copy of GameEventModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? eventId = null,Object? type = null,Object? timestamp = null,Object? data = null,}) {
  return _then(_GameEventModel(
eventId: null == eventId ? _self.eventId : eventId // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as GameEventType,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as String,data: null == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}


}

// dart format on
