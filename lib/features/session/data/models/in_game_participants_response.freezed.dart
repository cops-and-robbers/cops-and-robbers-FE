// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'in_game_participants_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$InGameParticipant {

/// 참가자 ID
 int get participantId;/// 닉네임
 String get nickname;/// 상태 ("POLICE_WAITING" / "ALIVE" / "JAILED")
 String get status;
/// Create a copy of InGameParticipant
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InGameParticipantCopyWith<InGameParticipant> get copyWith => _$InGameParticipantCopyWithImpl<InGameParticipant>(this as InGameParticipant, _$identity);

  /// Serializes this InGameParticipant to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as InGameParticipant;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InGameParticipant&&(identical(other.participantId, _this.participantId) || other.participantId == _this.participantId)&&(identical(other.nickname, _this.nickname) || other.nickname == _this.nickname)&&(identical(other.status, _this.status) || other.status == _this.status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as InGameParticipant;
  return Object.hash(runtimeType,_this.participantId,_this.nickname,_this.status);
}

@override
String toString() {
  final _this = this as InGameParticipant;
  return 'InGameParticipant(participantId: ${_this.participantId}, nickname: ${_this.nickname}, status: ${_this.status})';
}


}

/// @nodoc
abstract mixin class $InGameParticipantCopyWith<$Res>  {
  factory $InGameParticipantCopyWith(InGameParticipant value, $Res Function(InGameParticipant) _then) = _$InGameParticipantCopyWithImpl;
@useResult
$Res call({
 int participantId, String nickname, String status
});




}
/// @nodoc
class _$InGameParticipantCopyWithImpl<$Res>
    implements $InGameParticipantCopyWith<$Res> {
  _$InGameParticipantCopyWithImpl(this._self, this._then);

  final InGameParticipant _self;
  final $Res Function(InGameParticipant) _then;

/// Create a copy of InGameParticipant
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? participantId = null,Object? nickname = null,Object? status = null,}) {
  return _then(InGameParticipant(
participantId: null == participantId ? _self.participantId : participantId // ignore: cast_nullable_to_non_nullable
as int,nickname: null == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [InGameParticipant].
extension InGameParticipantPatterns on InGameParticipant {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InGameParticipant value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InGameParticipant() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InGameParticipant value)  $default,){
final _that = this;
switch (_that) {
case _InGameParticipant():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InGameParticipant value)?  $default,){
final _that = this;
switch (_that) {
case _InGameParticipant() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int participantId,  String nickname,  String status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InGameParticipant() when $default != null:
return $default(_that.participantId,_that.nickname,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int participantId,  String nickname,  String status)  $default,) {final _that = this;
switch (_that) {
case _InGameParticipant():
return $default(_that.participantId,_that.nickname,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int participantId,  String nickname,  String status)?  $default,) {final _that = this;
switch (_that) {
case _InGameParticipant() when $default != null:
return $default(_that.participantId,_that.nickname,_that.status);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _InGameParticipant implements InGameParticipant {
  const _InGameParticipant({required this.participantId, required this.nickname, required this.status});
  factory _InGameParticipant.fromJson(Map<String, dynamic> json) => _$InGameParticipantFromJson(json);

/// 참가자 ID
@override final  int participantId;
/// 닉네임
@override final  String nickname;
/// 상태 ("POLICE_WAITING" / "ALIVE" / "JAILED")
@override final  String status;

/// Create a copy of InGameParticipant
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InGameParticipantCopyWith<_InGameParticipant> get copyWith => __$InGameParticipantCopyWithImpl<_InGameParticipant>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InGameParticipantToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _InGameParticipant&&(identical(other.participantId, participantId) || other.participantId == participantId)&&(identical(other.nickname, nickname) || other.nickname == nickname)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,participantId,nickname,status);
}

@override
String toString() {
    return 'InGameParticipant(participantId: $participantId, nickname: $nickname, status: $status)';
}


}

/// @nodoc
abstract mixin class _$InGameParticipantCopyWith<$Res> implements $InGameParticipantCopyWith<$Res> {
  factory _$InGameParticipantCopyWith(_InGameParticipant value, $Res Function(_InGameParticipant) _then) = __$InGameParticipantCopyWithImpl;
@override @useResult
$Res call({
 int participantId, String nickname, String status
});




}
/// @nodoc
class __$InGameParticipantCopyWithImpl<$Res>
    implements _$InGameParticipantCopyWith<$Res> {
  __$InGameParticipantCopyWithImpl(this._self, this._then);

  final _InGameParticipant _self;
  final $Res Function(_InGameParticipant) _then;

/// Create a copy of InGameParticipant
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? participantId = null,Object? nickname = null,Object? status = null,}) {
  return _then(_InGameParticipant(
participantId: null == participantId ? _self.participantId : participantId // ignore: cast_nullable_to_non_nullable
as int,nickname: null == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$InGameParticipantsResponse {

/// 경찰 목록
 List<InGameParticipant> get police;/// 도둑 목록
 List<InGameParticipant> get robbers;
/// Create a copy of InGameParticipantsResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InGameParticipantsResponseCopyWith<InGameParticipantsResponse> get copyWith => _$InGameParticipantsResponseCopyWithImpl<InGameParticipantsResponse>(this as InGameParticipantsResponse, _$identity);

  /// Serializes this InGameParticipantsResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as InGameParticipantsResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InGameParticipantsResponse&&const DeepCollectionEquality().equals(other.police, _this.police)&&const DeepCollectionEquality().equals(other.robbers, _this.robbers));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as InGameParticipantsResponse;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.police),const DeepCollectionEquality().hash(_this.robbers));
}

@override
String toString() {
  final _this = this as InGameParticipantsResponse;
  return 'InGameParticipantsResponse(police: ${_this.police}, robbers: ${_this.robbers})';
}


}

/// @nodoc
abstract mixin class $InGameParticipantsResponseCopyWith<$Res>  {
  factory $InGameParticipantsResponseCopyWith(InGameParticipantsResponse value, $Res Function(InGameParticipantsResponse) _then) = _$InGameParticipantsResponseCopyWithImpl;
@useResult
$Res call({
 List<InGameParticipant> police, List<InGameParticipant> robbers
});




}
/// @nodoc
class _$InGameParticipantsResponseCopyWithImpl<$Res>
    implements $InGameParticipantsResponseCopyWith<$Res> {
  _$InGameParticipantsResponseCopyWithImpl(this._self, this._then);

  final InGameParticipantsResponse _self;
  final $Res Function(InGameParticipantsResponse) _then;

/// Create a copy of InGameParticipantsResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? police = null,Object? robbers = null,}) {
  return _then(InGameParticipantsResponse(
police: null == police ? _self.police : police // ignore: cast_nullable_to_non_nullable
as List<InGameParticipant>,robbers: null == robbers ? _self.robbers : robbers // ignore: cast_nullable_to_non_nullable
as List<InGameParticipant>,
  ));
}

}


/// Adds pattern-matching-related methods to [InGameParticipantsResponse].
extension InGameParticipantsResponsePatterns on InGameParticipantsResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InGameParticipantsResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InGameParticipantsResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InGameParticipantsResponse value)  $default,){
final _that = this;
switch (_that) {
case _InGameParticipantsResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InGameParticipantsResponse value)?  $default,){
final _that = this;
switch (_that) {
case _InGameParticipantsResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<InGameParticipant> police,  List<InGameParticipant> robbers)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InGameParticipantsResponse() when $default != null:
return $default(_that.police,_that.robbers);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<InGameParticipant> police,  List<InGameParticipant> robbers)  $default,) {final _that = this;
switch (_that) {
case _InGameParticipantsResponse():
return $default(_that.police,_that.robbers);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<InGameParticipant> police,  List<InGameParticipant> robbers)?  $default,) {final _that = this;
switch (_that) {
case _InGameParticipantsResponse() when $default != null:
return $default(_that.police,_that.robbers);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _InGameParticipantsResponse implements InGameParticipantsResponse {
  const _InGameParticipantsResponse({required  List<InGameParticipant> police, required  List<InGameParticipant> robbers}): _police = police,_robbers = robbers;
  factory _InGameParticipantsResponse.fromJson(Map<String, dynamic> json) => _$InGameParticipantsResponseFromJson(json);

/// 경찰 목록
 final  List<InGameParticipant> _police;
/// 경찰 목록
@override List<InGameParticipant> get police {
  if (_police is EqualUnmodifiableListView) return _police;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_police);
}

/// 도둑 목록
 final  List<InGameParticipant> _robbers;
/// 도둑 목록
@override List<InGameParticipant> get robbers {
  if (_robbers is EqualUnmodifiableListView) return _robbers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_robbers);
}


/// Create a copy of InGameParticipantsResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InGameParticipantsResponseCopyWith<_InGameParticipantsResponse> get copyWith => __$InGameParticipantsResponseCopyWithImpl<_InGameParticipantsResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InGameParticipantsResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _InGameParticipantsResponse&&const DeepCollectionEquality().equals(other.police, _police)&&const DeepCollectionEquality().equals(other.robbers, _robbers));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_police),const DeepCollectionEquality().hash(_robbers));
}

@override
String toString() {
    return 'InGameParticipantsResponse(police: $police, robbers: $robbers)';
}


}

/// @nodoc
abstract mixin class _$InGameParticipantsResponseCopyWith<$Res> implements $InGameParticipantsResponseCopyWith<$Res> {
  factory _$InGameParticipantsResponseCopyWith(_InGameParticipantsResponse value, $Res Function(_InGameParticipantsResponse) _then) = __$InGameParticipantsResponseCopyWithImpl;
@override @useResult
$Res call({
 List<InGameParticipant> police, List<InGameParticipant> robbers
});




}
/// @nodoc
class __$InGameParticipantsResponseCopyWithImpl<$Res>
    implements _$InGameParticipantsResponseCopyWith<$Res> {
  __$InGameParticipantsResponseCopyWithImpl(this._self, this._then);

  final _InGameParticipantsResponse _self;
  final $Res Function(_InGameParticipantsResponse) _then;

/// Create a copy of InGameParticipantsResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? police = null,Object? robbers = null,}) {
  return _then(_InGameParticipantsResponse(
police: null == police ? _self._police : police // ignore: cast_nullable_to_non_nullable
as List<InGameParticipant>,robbers: null == robbers ? _self._robbers : robbers // ignore: cast_nullable_to_non_nullable
as List<InGameParticipant>,
  ));
}


}

// dart format on
