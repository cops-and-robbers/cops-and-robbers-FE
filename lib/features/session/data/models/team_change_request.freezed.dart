// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'team_change_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TeamChangeRequest {

/// 변경할 팀 ("POLICE" 또는 "ROBBER")
/// 앱 값(POLICE/ROBBER)을 서버 새 값(CHASER/RUNNER)으로 보낸다 (BE #254)
@JsonKey(toJson: toServerTeam) String get targetTeam;
/// Create a copy of TeamChangeRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TeamChangeRequestCopyWith<TeamChangeRequest> get copyWith => _$TeamChangeRequestCopyWithImpl<TeamChangeRequest>(this as TeamChangeRequest, _$identity);

  /// Serializes this TeamChangeRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TeamChangeRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TeamChangeRequest&&(identical(other.targetTeam, _this.targetTeam) || other.targetTeam == _this.targetTeam));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TeamChangeRequest;
  return Object.hash(runtimeType,_this.targetTeam);
}

@override
String toString() {
  final _this = this as TeamChangeRequest;
  return 'TeamChangeRequest(targetTeam: ${_this.targetTeam})';
}


}

/// @nodoc
abstract mixin class $TeamChangeRequestCopyWith<$Res>  {
  factory $TeamChangeRequestCopyWith(TeamChangeRequest value, $Res Function(TeamChangeRequest) _then) = _$TeamChangeRequestCopyWithImpl;
@useResult
$Res call({
@JsonKey(toJson: toServerTeam) String targetTeam
});




}
/// @nodoc
class _$TeamChangeRequestCopyWithImpl<$Res>
    implements $TeamChangeRequestCopyWith<$Res> {
  _$TeamChangeRequestCopyWithImpl(this._self, this._then);

  final TeamChangeRequest _self;
  final $Res Function(TeamChangeRequest) _then;

/// Create a copy of TeamChangeRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? targetTeam = null,}) {
  return _then(TeamChangeRequest(
targetTeam: null == targetTeam ? _self.targetTeam : targetTeam // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [TeamChangeRequest].
extension TeamChangeRequestPatterns on TeamChangeRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TeamChangeRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TeamChangeRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TeamChangeRequest value)  $default,){
final _that = this;
switch (_that) {
case _TeamChangeRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TeamChangeRequest value)?  $default,){
final _that = this;
switch (_that) {
case _TeamChangeRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(toJson: toServerTeam)  String targetTeam)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TeamChangeRequest() when $default != null:
return $default(_that.targetTeam);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(toJson: toServerTeam)  String targetTeam)  $default,) {final _that = this;
switch (_that) {
case _TeamChangeRequest():
return $default(_that.targetTeam);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(toJson: toServerTeam)  String targetTeam)?  $default,) {final _that = this;
switch (_that) {
case _TeamChangeRequest() when $default != null:
return $default(_that.targetTeam);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TeamChangeRequest implements TeamChangeRequest {
  const _TeamChangeRequest({@JsonKey(toJson: toServerTeam) required this.targetTeam});
  factory _TeamChangeRequest.fromJson(Map<String, dynamic> json) => _$TeamChangeRequestFromJson(json);

/// 변경할 팀 ("POLICE" 또는 "ROBBER")
/// 앱 값(POLICE/ROBBER)을 서버 새 값(CHASER/RUNNER)으로 보낸다 (BE #254)
@override@JsonKey(toJson: toServerTeam) final  String targetTeam;

/// Create a copy of TeamChangeRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TeamChangeRequestCopyWith<_TeamChangeRequest> get copyWith => __$TeamChangeRequestCopyWithImpl<_TeamChangeRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TeamChangeRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TeamChangeRequest&&(identical(other.targetTeam, targetTeam) || other.targetTeam == targetTeam));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,targetTeam);
}

@override
String toString() {
    return 'TeamChangeRequest(targetTeam: $targetTeam)';
}


}

/// @nodoc
abstract mixin class _$TeamChangeRequestCopyWith<$Res> implements $TeamChangeRequestCopyWith<$Res> {
  factory _$TeamChangeRequestCopyWith(_TeamChangeRequest value, $Res Function(_TeamChangeRequest) _then) = __$TeamChangeRequestCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(toJson: toServerTeam) String targetTeam
});




}
/// @nodoc
class __$TeamChangeRequestCopyWithImpl<$Res>
    implements _$TeamChangeRequestCopyWith<$Res> {
  __$TeamChangeRequestCopyWithImpl(this._self, this._then);

  final _TeamChangeRequest _self;
  final $Res Function(_TeamChangeRequest) _then;

/// Create a copy of TeamChangeRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? targetTeam = null,}) {
  return _then(_TeamChangeRequest(
targetTeam: null == targetTeam ? _self.targetTeam : targetTeam // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
