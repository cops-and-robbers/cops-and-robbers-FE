// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'wanted_settings.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WantedSettings {

/// 판 수
 int get rounds;/// 수배 시간 — 도망 시간은 들어 있지 않다
 int get roundSeconds;/// 도망 시간 — 보안관이 출동하기 전
 int get headStartSeconds;/// 수배범 위치 공개 간격
 int get revealIntervalSeconds;
/// Create a copy of WantedSettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WantedSettingsCopyWith<WantedSettings> get copyWith => _$WantedSettingsCopyWithImpl<WantedSettings>(this as WantedSettings, _$identity);

  /// Serializes this WantedSettings to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WantedSettings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WantedSettings&&(identical(other.rounds, _this.rounds) || other.rounds == _this.rounds)&&(identical(other.roundSeconds, _this.roundSeconds) || other.roundSeconds == _this.roundSeconds)&&(identical(other.headStartSeconds, _this.headStartSeconds) || other.headStartSeconds == _this.headStartSeconds)&&(identical(other.revealIntervalSeconds, _this.revealIntervalSeconds) || other.revealIntervalSeconds == _this.revealIntervalSeconds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WantedSettings;
  return Object.hash(runtimeType,_this.rounds,_this.roundSeconds,_this.headStartSeconds,_this.revealIntervalSeconds);
}

@override
String toString() {
  final _this = this as WantedSettings;
  return 'WantedSettings(rounds: ${_this.rounds}, roundSeconds: ${_this.roundSeconds}, headStartSeconds: ${_this.headStartSeconds}, revealIntervalSeconds: ${_this.revealIntervalSeconds})';
}


}

/// @nodoc
abstract mixin class $WantedSettingsCopyWith<$Res>  {
  factory $WantedSettingsCopyWith(WantedSettings value, $Res Function(WantedSettings) _then) = _$WantedSettingsCopyWithImpl;
@useResult
$Res call({
 int rounds, int roundSeconds, int headStartSeconds, int revealIntervalSeconds
});




}
/// @nodoc
class _$WantedSettingsCopyWithImpl<$Res>
    implements $WantedSettingsCopyWith<$Res> {
  _$WantedSettingsCopyWithImpl(this._self, this._then);

  final WantedSettings _self;
  final $Res Function(WantedSettings) _then;

/// Create a copy of WantedSettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? rounds = null,Object? roundSeconds = null,Object? headStartSeconds = null,Object? revealIntervalSeconds = null,}) {
  return _then(WantedSettings(
rounds: null == rounds ? _self.rounds : rounds // ignore: cast_nullable_to_non_nullable
as int,roundSeconds: null == roundSeconds ? _self.roundSeconds : roundSeconds // ignore: cast_nullable_to_non_nullable
as int,headStartSeconds: null == headStartSeconds ? _self.headStartSeconds : headStartSeconds // ignore: cast_nullable_to_non_nullable
as int,revealIntervalSeconds: null == revealIntervalSeconds ? _self.revealIntervalSeconds : revealIntervalSeconds // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [WantedSettings].
extension WantedSettingsPatterns on WantedSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WantedSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WantedSettings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WantedSettings value)  $default,){
final _that = this;
switch (_that) {
case _WantedSettings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WantedSettings value)?  $default,){
final _that = this;
switch (_that) {
case _WantedSettings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int rounds,  int roundSeconds,  int headStartSeconds,  int revealIntervalSeconds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WantedSettings() when $default != null:
return $default(_that.rounds,_that.roundSeconds,_that.headStartSeconds,_that.revealIntervalSeconds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int rounds,  int roundSeconds,  int headStartSeconds,  int revealIntervalSeconds)  $default,) {final _that = this;
switch (_that) {
case _WantedSettings():
return $default(_that.rounds,_that.roundSeconds,_that.headStartSeconds,_that.revealIntervalSeconds);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int rounds,  int roundSeconds,  int headStartSeconds,  int revealIntervalSeconds)?  $default,) {final _that = this;
switch (_that) {
case _WantedSettings() when $default != null:
return $default(_that.rounds,_that.roundSeconds,_that.headStartSeconds,_that.revealIntervalSeconds);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WantedSettings extends WantedSettings {
  const _WantedSettings({required this.rounds, required this.roundSeconds, required this.headStartSeconds, required this.revealIntervalSeconds}): super._();
  factory _WantedSettings.fromJson(Map<String, dynamic> json) => _$WantedSettingsFromJson(json);

/// 판 수
@override final  int rounds;
/// 수배 시간 — 도망 시간은 들어 있지 않다
@override final  int roundSeconds;
/// 도망 시간 — 보안관이 출동하기 전
@override final  int headStartSeconds;
/// 수배범 위치 공개 간격
@override final  int revealIntervalSeconds;

/// Create a copy of WantedSettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WantedSettingsCopyWith<_WantedSettings> get copyWith => __$WantedSettingsCopyWithImpl<_WantedSettings>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WantedSettingsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WantedSettings&&(identical(other.rounds, rounds) || other.rounds == rounds)&&(identical(other.roundSeconds, roundSeconds) || other.roundSeconds == roundSeconds)&&(identical(other.headStartSeconds, headStartSeconds) || other.headStartSeconds == headStartSeconds)&&(identical(other.revealIntervalSeconds, revealIntervalSeconds) || other.revealIntervalSeconds == revealIntervalSeconds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,rounds,roundSeconds,headStartSeconds,revealIntervalSeconds);
}

@override
String toString() {
    return 'WantedSettings(rounds: $rounds, roundSeconds: $roundSeconds, headStartSeconds: $headStartSeconds, revealIntervalSeconds: $revealIntervalSeconds)';
}


}

/// @nodoc
abstract mixin class _$WantedSettingsCopyWith<$Res> implements $WantedSettingsCopyWith<$Res> {
  factory _$WantedSettingsCopyWith(_WantedSettings value, $Res Function(_WantedSettings) _then) = __$WantedSettingsCopyWithImpl;
@override @useResult
$Res call({
 int rounds, int roundSeconds, int headStartSeconds, int revealIntervalSeconds
});




}
/// @nodoc
class __$WantedSettingsCopyWithImpl<$Res>
    implements _$WantedSettingsCopyWith<$Res> {
  __$WantedSettingsCopyWithImpl(this._self, this._then);

  final _WantedSettings _self;
  final $Res Function(_WantedSettings) _then;

/// Create a copy of WantedSettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? rounds = null,Object? roundSeconds = null,Object? headStartSeconds = null,Object? revealIntervalSeconds = null,}) {
  return _then(_WantedSettings(
rounds: null == rounds ? _self.rounds : rounds // ignore: cast_nullable_to_non_nullable
as int,roundSeconds: null == roundSeconds ? _self.roundSeconds : roundSeconds // ignore: cast_nullable_to_non_nullable
as int,headStartSeconds: null == headStartSeconds ? _self.headStartSeconds : headStartSeconds // ignore: cast_nullable_to_non_nullable
as int,revealIntervalSeconds: null == revealIntervalSeconds ? _self.revealIntervalSeconds : revealIntervalSeconds // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
