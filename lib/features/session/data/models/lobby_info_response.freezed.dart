// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'lobby_info_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LobbyInfoResponse {

/// 내 participantId
 int get myParticipantId;/// 방장 participantId
 int get hostParticipantId;/// 전체 참가자 목록
 List<LobbyParticipantInfo> get participants;/// 초대 코드 (재접속 시 AppBar 표시용)
 String? get inviteCode;/// 시작할 때 필요한 티켓. 티켓을 모르는 서버면 none
@JsonKey(fromJson: TicketPolicy.fromJson) TicketPolicy get ticketPolicy;
/// Create a copy of LobbyInfoResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LobbyInfoResponseCopyWith<LobbyInfoResponse> get copyWith => _$LobbyInfoResponseCopyWithImpl<LobbyInfoResponse>(this as LobbyInfoResponse, _$identity);

  /// Serializes this LobbyInfoResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LobbyInfoResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LobbyInfoResponse&&(identical(other.myParticipantId, _this.myParticipantId) || other.myParticipantId == _this.myParticipantId)&&(identical(other.hostParticipantId, _this.hostParticipantId) || other.hostParticipantId == _this.hostParticipantId)&&const DeepCollectionEquality().equals(other.participants, _this.participants)&&(identical(other.inviteCode, _this.inviteCode) || other.inviteCode == _this.inviteCode)&&(identical(other.ticketPolicy, _this.ticketPolicy) || other.ticketPolicy == _this.ticketPolicy));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LobbyInfoResponse;
  return Object.hash(runtimeType,_this.myParticipantId,_this.hostParticipantId,const DeepCollectionEquality().hash(_this.participants),_this.inviteCode,_this.ticketPolicy);
}

@override
String toString() {
  final _this = this as LobbyInfoResponse;
  return 'LobbyInfoResponse(myParticipantId: ${_this.myParticipantId}, hostParticipantId: ${_this.hostParticipantId}, participants: ${_this.participants}, inviteCode: ${_this.inviteCode}, ticketPolicy: ${_this.ticketPolicy})';
}


}

/// @nodoc
abstract mixin class $LobbyInfoResponseCopyWith<$Res>  {
  factory $LobbyInfoResponseCopyWith(LobbyInfoResponse value, $Res Function(LobbyInfoResponse) _then) = _$LobbyInfoResponseCopyWithImpl;
@useResult
$Res call({
 int myParticipantId, int hostParticipantId, List<LobbyParticipantInfo> participants, String? inviteCode,@JsonKey(fromJson: TicketPolicy.fromJson) TicketPolicy ticketPolicy
});




}
/// @nodoc
class _$LobbyInfoResponseCopyWithImpl<$Res>
    implements $LobbyInfoResponseCopyWith<$Res> {
  _$LobbyInfoResponseCopyWithImpl(this._self, this._then);

  final LobbyInfoResponse _self;
  final $Res Function(LobbyInfoResponse) _then;

/// Create a copy of LobbyInfoResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? myParticipantId = null,Object? hostParticipantId = null,Object? participants = null,Object? inviteCode = freezed,Object? ticketPolicy = null,}) {
  return _then(LobbyInfoResponse(
myParticipantId: null == myParticipantId ? _self.myParticipantId : myParticipantId // ignore: cast_nullable_to_non_nullable
as int,hostParticipantId: null == hostParticipantId ? _self.hostParticipantId : hostParticipantId // ignore: cast_nullable_to_non_nullable
as int,participants: null == participants ? _self.participants : participants // ignore: cast_nullable_to_non_nullable
as List<LobbyParticipantInfo>,inviteCode: freezed == inviteCode ? _self.inviteCode : inviteCode // ignore: cast_nullable_to_non_nullable
as String?,ticketPolicy: null == ticketPolicy ? _self.ticketPolicy : ticketPolicy // ignore: cast_nullable_to_non_nullable
as TicketPolicy,
  ));
}

}


/// Adds pattern-matching-related methods to [LobbyInfoResponse].
extension LobbyInfoResponsePatterns on LobbyInfoResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LobbyInfoResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LobbyInfoResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LobbyInfoResponse value)  $default,){
final _that = this;
switch (_that) {
case _LobbyInfoResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LobbyInfoResponse value)?  $default,){
final _that = this;
switch (_that) {
case _LobbyInfoResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int myParticipantId,  int hostParticipantId,  List<LobbyParticipantInfo> participants,  String? inviteCode, @JsonKey(fromJson: TicketPolicy.fromJson)  TicketPolicy ticketPolicy)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LobbyInfoResponse() when $default != null:
return $default(_that.myParticipantId,_that.hostParticipantId,_that.participants,_that.inviteCode,_that.ticketPolicy);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int myParticipantId,  int hostParticipantId,  List<LobbyParticipantInfo> participants,  String? inviteCode, @JsonKey(fromJson: TicketPolicy.fromJson)  TicketPolicy ticketPolicy)  $default,) {final _that = this;
switch (_that) {
case _LobbyInfoResponse():
return $default(_that.myParticipantId,_that.hostParticipantId,_that.participants,_that.inviteCode,_that.ticketPolicy);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int myParticipantId,  int hostParticipantId,  List<LobbyParticipantInfo> participants,  String? inviteCode, @JsonKey(fromJson: TicketPolicy.fromJson)  TicketPolicy ticketPolicy)?  $default,) {final _that = this;
switch (_that) {
case _LobbyInfoResponse() when $default != null:
return $default(_that.myParticipantId,_that.hostParticipantId,_that.participants,_that.inviteCode,_that.ticketPolicy);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LobbyInfoResponse implements LobbyInfoResponse {
  const _LobbyInfoResponse({required this.myParticipantId, required this.hostParticipantId, required  List<LobbyParticipantInfo> participants, this.inviteCode, @JsonKey(fromJson: TicketPolicy.fromJson) this.ticketPolicy = TicketPolicy.none}): _participants = participants;
  factory _LobbyInfoResponse.fromJson(Map<String, dynamic> json) => _$LobbyInfoResponseFromJson(json);

/// 내 participantId
@override final  int myParticipantId;
/// 방장 participantId
@override final  int hostParticipantId;
/// 전체 참가자 목록
 final  List<LobbyParticipantInfo> _participants;
/// 전체 참가자 목록
@override List<LobbyParticipantInfo> get participants {
  if (_participants is EqualUnmodifiableListView) return _participants;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_participants);
}

/// 초대 코드 (재접속 시 AppBar 표시용)
@override final  String? inviteCode;
/// 시작할 때 필요한 티켓. 티켓을 모르는 서버면 none
@override@JsonKey(fromJson: TicketPolicy.fromJson) final  TicketPolicy ticketPolicy;

/// Create a copy of LobbyInfoResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LobbyInfoResponseCopyWith<_LobbyInfoResponse> get copyWith => __$LobbyInfoResponseCopyWithImpl<_LobbyInfoResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LobbyInfoResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LobbyInfoResponse&&(identical(other.myParticipantId, myParticipantId) || other.myParticipantId == myParticipantId)&&(identical(other.hostParticipantId, hostParticipantId) || other.hostParticipantId == hostParticipantId)&&const DeepCollectionEquality().equals(other.participants, _participants)&&(identical(other.inviteCode, inviteCode) || other.inviteCode == inviteCode)&&(identical(other.ticketPolicy, ticketPolicy) || other.ticketPolicy == ticketPolicy));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,myParticipantId,hostParticipantId,const DeepCollectionEquality().hash(_participants),inviteCode,ticketPolicy);
}

@override
String toString() {
    return 'LobbyInfoResponse(myParticipantId: $myParticipantId, hostParticipantId: $hostParticipantId, participants: $participants, inviteCode: $inviteCode, ticketPolicy: $ticketPolicy)';
}


}

/// @nodoc
abstract mixin class _$LobbyInfoResponseCopyWith<$Res> implements $LobbyInfoResponseCopyWith<$Res> {
  factory _$LobbyInfoResponseCopyWith(_LobbyInfoResponse value, $Res Function(_LobbyInfoResponse) _then) = __$LobbyInfoResponseCopyWithImpl;
@override @useResult
$Res call({
 int myParticipantId, int hostParticipantId, List<LobbyParticipantInfo> participants, String? inviteCode,@JsonKey(fromJson: TicketPolicy.fromJson) TicketPolicy ticketPolicy
});




}
/// @nodoc
class __$LobbyInfoResponseCopyWithImpl<$Res>
    implements _$LobbyInfoResponseCopyWith<$Res> {
  __$LobbyInfoResponseCopyWithImpl(this._self, this._then);

  final _LobbyInfoResponse _self;
  final $Res Function(_LobbyInfoResponse) _then;

/// Create a copy of LobbyInfoResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? myParticipantId = null,Object? hostParticipantId = null,Object? participants = null,Object? inviteCode = freezed,Object? ticketPolicy = null,}) {
  return _then(_LobbyInfoResponse(
myParticipantId: null == myParticipantId ? _self.myParticipantId : myParticipantId // ignore: cast_nullable_to_non_nullable
as int,hostParticipantId: null == hostParticipantId ? _self.hostParticipantId : hostParticipantId // ignore: cast_nullable_to_non_nullable
as int,participants: null == participants ? _self._participants : participants // ignore: cast_nullable_to_non_nullable
as List<LobbyParticipantInfo>,inviteCode: freezed == inviteCode ? _self.inviteCode : inviteCode // ignore: cast_nullable_to_non_nullable
as String?,ticketPolicy: null == ticketPolicy ? _self.ticketPolicy : ticketPolicy // ignore: cast_nullable_to_non_nullable
as TicketPolicy,
  ));
}


}

// dart format on
