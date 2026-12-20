// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'session_settings.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SessionSettings {

 int get maxPlayers; int get roundTimeMinutes; int get locationShareMinutes; int get policeStartDelayMinutes;/// 시작 좀비 수. 좀비 모드가 아니면 null이라 설정 카드에 줄이 없다.
 int? get startZombieCount;
/// Create a copy of SessionSettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SessionSettingsCopyWith<SessionSettings> get copyWith => _$SessionSettingsCopyWithImpl<SessionSettings>(this as SessionSettings, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SessionSettings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionSettings&&(identical(other.maxPlayers, _this.maxPlayers) || other.maxPlayers == _this.maxPlayers)&&(identical(other.roundTimeMinutes, _this.roundTimeMinutes) || other.roundTimeMinutes == _this.roundTimeMinutes)&&(identical(other.locationShareMinutes, _this.locationShareMinutes) || other.locationShareMinutes == _this.locationShareMinutes)&&(identical(other.policeStartDelayMinutes, _this.policeStartDelayMinutes) || other.policeStartDelayMinutes == _this.policeStartDelayMinutes)&&(identical(other.startZombieCount, _this.startZombieCount) || other.startZombieCount == _this.startZombieCount));
}


@override
int get hashCode {
  final _this = this as SessionSettings;
  return Object.hash(runtimeType,_this.maxPlayers,_this.roundTimeMinutes,_this.locationShareMinutes,_this.policeStartDelayMinutes,_this.startZombieCount);
}

@override
String toString() {
  final _this = this as SessionSettings;
  return 'SessionSettings(maxPlayers: ${_this.maxPlayers}, roundTimeMinutes: ${_this.roundTimeMinutes}, locationShareMinutes: ${_this.locationShareMinutes}, policeStartDelayMinutes: ${_this.policeStartDelayMinutes}, startZombieCount: ${_this.startZombieCount})';
}


}

/// @nodoc
abstract mixin class $SessionSettingsCopyWith<$Res>  {
  factory $SessionSettingsCopyWith(SessionSettings value, $Res Function(SessionSettings) _then) = _$SessionSettingsCopyWithImpl;
@useResult
$Res call({
 int maxPlayers, int roundTimeMinutes, int locationShareMinutes, int policeStartDelayMinutes, int? startZombieCount
});




}
/// @nodoc
class _$SessionSettingsCopyWithImpl<$Res>
    implements $SessionSettingsCopyWith<$Res> {
  _$SessionSettingsCopyWithImpl(this._self, this._then);

  final SessionSettings _self;
  final $Res Function(SessionSettings) _then;

/// Create a copy of SessionSettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? maxPlayers = null,Object? roundTimeMinutes = null,Object? locationShareMinutes = null,Object? policeStartDelayMinutes = null,Object? startZombieCount = freezed,}) {
  return _then(SessionSettings(
maxPlayers: null == maxPlayers ? _self.maxPlayers : maxPlayers // ignore: cast_nullable_to_non_nullable
as int,roundTimeMinutes: null == roundTimeMinutes ? _self.roundTimeMinutes : roundTimeMinutes // ignore: cast_nullable_to_non_nullable
as int,locationShareMinutes: null == locationShareMinutes ? _self.locationShareMinutes : locationShareMinutes // ignore: cast_nullable_to_non_nullable
as int,policeStartDelayMinutes: null == policeStartDelayMinutes ? _self.policeStartDelayMinutes : policeStartDelayMinutes // ignore: cast_nullable_to_non_nullable
as int,startZombieCount: freezed == startZombieCount ? _self.startZombieCount : startZombieCount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [SessionSettings].
extension SessionSettingsPatterns on SessionSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SessionSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SessionSettings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SessionSettings value)  $default,){
final _that = this;
switch (_that) {
case _SessionSettings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SessionSettings value)?  $default,){
final _that = this;
switch (_that) {
case _SessionSettings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int maxPlayers,  int roundTimeMinutes,  int locationShareMinutes,  int policeStartDelayMinutes,  int? startZombieCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SessionSettings() when $default != null:
return $default(_that.maxPlayers,_that.roundTimeMinutes,_that.locationShareMinutes,_that.policeStartDelayMinutes,_that.startZombieCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int maxPlayers,  int roundTimeMinutes,  int locationShareMinutes,  int policeStartDelayMinutes,  int? startZombieCount)  $default,) {final _that = this;
switch (_that) {
case _SessionSettings():
return $default(_that.maxPlayers,_that.roundTimeMinutes,_that.locationShareMinutes,_that.policeStartDelayMinutes,_that.startZombieCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int maxPlayers,  int roundTimeMinutes,  int locationShareMinutes,  int policeStartDelayMinutes,  int? startZombieCount)?  $default,) {final _that = this;
switch (_that) {
case _SessionSettings() when $default != null:
return $default(_that.maxPlayers,_that.roundTimeMinutes,_that.locationShareMinutes,_that.policeStartDelayMinutes,_that.startZombieCount);case _:
  return null;

}
}

}

/// @nodoc


class _SessionSettings extends SessionSettings {
  const _SessionSettings({required this.maxPlayers, required this.roundTimeMinutes, required this.locationShareMinutes, required this.policeStartDelayMinutes, this.startZombieCount}): super._();
  

@override final  int maxPlayers;
@override final  int roundTimeMinutes;
@override final  int locationShareMinutes;
@override final  int policeStartDelayMinutes;
/// 시작 좀비 수. 좀비 모드가 아니면 null이라 설정 카드에 줄이 없다.
@override final  int? startZombieCount;

/// Create a copy of SessionSettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SessionSettingsCopyWith<_SessionSettings> get copyWith => __$SessionSettingsCopyWithImpl<_SessionSettings>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SessionSettings&&(identical(other.maxPlayers, maxPlayers) || other.maxPlayers == maxPlayers)&&(identical(other.roundTimeMinutes, roundTimeMinutes) || other.roundTimeMinutes == roundTimeMinutes)&&(identical(other.locationShareMinutes, locationShareMinutes) || other.locationShareMinutes == locationShareMinutes)&&(identical(other.policeStartDelayMinutes, policeStartDelayMinutes) || other.policeStartDelayMinutes == policeStartDelayMinutes)&&(identical(other.startZombieCount, startZombieCount) || other.startZombieCount == startZombieCount));
}


@override
int get hashCode {
    return Object.hash(runtimeType,maxPlayers,roundTimeMinutes,locationShareMinutes,policeStartDelayMinutes,startZombieCount);
}

@override
String toString() {
    return 'SessionSettings(maxPlayers: $maxPlayers, roundTimeMinutes: $roundTimeMinutes, locationShareMinutes: $locationShareMinutes, policeStartDelayMinutes: $policeStartDelayMinutes, startZombieCount: $startZombieCount)';
}


}

/// @nodoc
abstract mixin class _$SessionSettingsCopyWith<$Res> implements $SessionSettingsCopyWith<$Res> {
  factory _$SessionSettingsCopyWith(_SessionSettings value, $Res Function(_SessionSettings) _then) = __$SessionSettingsCopyWithImpl;
@override @useResult
$Res call({
 int maxPlayers, int roundTimeMinutes, int locationShareMinutes, int policeStartDelayMinutes, int? startZombieCount
});




}
/// @nodoc
class __$SessionSettingsCopyWithImpl<$Res>
    implements _$SessionSettingsCopyWith<$Res> {
  __$SessionSettingsCopyWithImpl(this._self, this._then);

  final _SessionSettings _self;
  final $Res Function(_SessionSettings) _then;

/// Create a copy of SessionSettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? maxPlayers = null,Object? roundTimeMinutes = null,Object? locationShareMinutes = null,Object? policeStartDelayMinutes = null,Object? startZombieCount = freezed,}) {
  return _then(_SessionSettings(
maxPlayers: null == maxPlayers ? _self.maxPlayers : maxPlayers // ignore: cast_nullable_to_non_nullable
as int,roundTimeMinutes: null == roundTimeMinutes ? _self.roundTimeMinutes : roundTimeMinutes // ignore: cast_nullable_to_non_nullable
as int,locationShareMinutes: null == locationShareMinutes ? _self.locationShareMinutes : locationShareMinutes // ignore: cast_nullable_to_non_nullable
as int,policeStartDelayMinutes: null == policeStartDelayMinutes ? _self.policeStartDelayMinutes : policeStartDelayMinutes // ignore: cast_nullable_to_non_nullable
as int,startZombieCount: freezed == startZombieCount ? _self.startZombieCount : startZombieCount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
