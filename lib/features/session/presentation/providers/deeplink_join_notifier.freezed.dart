// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'deeplink_join_notifier.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DeepLinkJoinOutcome implements DiagnosticableTreeMixin {




@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'DeepLinkJoinOutcome'))
    ;
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DeepLinkJoinOutcome);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'DeepLinkJoinOutcome()';
}


}

/// @nodoc
class $DeepLinkJoinOutcomeCopyWith<$Res>  {
$DeepLinkJoinOutcomeCopyWith(DeepLinkJoinOutcome _, $Res Function(DeepLinkJoinOutcome) __);
}


/// Adds pattern-matching-related methods to [DeepLinkJoinOutcome].
extension DeepLinkJoinOutcomePatterns on DeepLinkJoinOutcome {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( LoginRedirectOutcome value)?  loginRedirect,TResult Function( JoinedRoomOutcome value)?  joinedRoom,TResult Function( AlreadyInRoomOutcome value)?  alreadyInRoom,TResult Function( FailureOutcome value)?  failure,required TResult orElse(),}){
final _that = this;
switch (_that) {
case LoginRedirectOutcome() when loginRedirect != null:
return loginRedirect(_that);case JoinedRoomOutcome() when joinedRoom != null:
return joinedRoom(_that);case AlreadyInRoomOutcome() when alreadyInRoom != null:
return alreadyInRoom(_that);case FailureOutcome() when failure != null:
return failure(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( LoginRedirectOutcome value)  loginRedirect,required TResult Function( JoinedRoomOutcome value)  joinedRoom,required TResult Function( AlreadyInRoomOutcome value)  alreadyInRoom,required TResult Function( FailureOutcome value)  failure,}){
final _that = this;
switch (_that) {
case LoginRedirectOutcome():
return loginRedirect(_that);case JoinedRoomOutcome():
return joinedRoom(_that);case AlreadyInRoomOutcome():
return alreadyInRoom(_that);case FailureOutcome():
return failure(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( LoginRedirectOutcome value)?  loginRedirect,TResult? Function( JoinedRoomOutcome value)?  joinedRoom,TResult? Function( AlreadyInRoomOutcome value)?  alreadyInRoom,TResult? Function( FailureOutcome value)?  failure,}){
final _that = this;
switch (_that) {
case LoginRedirectOutcome() when loginRedirect != null:
return loginRedirect(_that);case JoinedRoomOutcome() when joinedRoom != null:
return joinedRoom(_that);case AlreadyInRoomOutcome() when alreadyInRoom != null:
return alreadyInRoom(_that);case FailureOutcome() when failure != null:
return failure(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loginRedirect,TResult Function( int gameId,  int participantId,  bool isEventGame)?  joinedRoom,TResult Function( UserGameParticipationEntity? participation)?  alreadyInRoom,TResult Function( String? messageKey,  String? errorCode)?  failure,required TResult orElse(),}) {final _that = this;
switch (_that) {
case LoginRedirectOutcome() when loginRedirect != null:
return loginRedirect();case JoinedRoomOutcome() when joinedRoom != null:
return joinedRoom(_that.gameId,_that.participantId,_that.isEventGame);case AlreadyInRoomOutcome() when alreadyInRoom != null:
return alreadyInRoom(_that.participation);case FailureOutcome() when failure != null:
return failure(_that.messageKey,_that.errorCode);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loginRedirect,required TResult Function( int gameId,  int participantId,  bool isEventGame)  joinedRoom,required TResult Function( UserGameParticipationEntity? participation)  alreadyInRoom,required TResult Function( String? messageKey,  String? errorCode)  failure,}) {final _that = this;
switch (_that) {
case LoginRedirectOutcome():
return loginRedirect();case JoinedRoomOutcome():
return joinedRoom(_that.gameId,_that.participantId,_that.isEventGame);case AlreadyInRoomOutcome():
return alreadyInRoom(_that.participation);case FailureOutcome():
return failure(_that.messageKey,_that.errorCode);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loginRedirect,TResult? Function( int gameId,  int participantId,  bool isEventGame)?  joinedRoom,TResult? Function( UserGameParticipationEntity? participation)?  alreadyInRoom,TResult? Function( String? messageKey,  String? errorCode)?  failure,}) {final _that = this;
switch (_that) {
case LoginRedirectOutcome() when loginRedirect != null:
return loginRedirect();case JoinedRoomOutcome() when joinedRoom != null:
return joinedRoom(_that.gameId,_that.participantId,_that.isEventGame);case AlreadyInRoomOutcome() when alreadyInRoom != null:
return alreadyInRoom(_that.participation);case FailureOutcome() when failure != null:
return failure(_that.messageKey,_that.errorCode);case _:
  return null;

}
}

}

/// @nodoc


class LoginRedirectOutcome with DiagnosticableTreeMixin implements DeepLinkJoinOutcome {
  const LoginRedirectOutcome();
  





@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'DeepLinkJoinOutcome.loginRedirect'))
    ;
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LoginRedirectOutcome);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'DeepLinkJoinOutcome.loginRedirect()';
}


}




/// @nodoc


class JoinedRoomOutcome with DiagnosticableTreeMixin implements DeepLinkJoinOutcome {
  const JoinedRoomOutcome({required this.gameId, required this.participantId, this.isEventGame = false});
  

 final  int gameId;
 final  int participantId;
@JsonKey() final  bool isEventGame;

/// Create a copy of DeepLinkJoinOutcome
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JoinedRoomOutcomeCopyWith<JoinedRoomOutcome> get copyWith => _$JoinedRoomOutcomeCopyWithImpl<JoinedRoomOutcome>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'DeepLinkJoinOutcome.joinedRoom'))
    ..add(DiagnosticsProperty('gameId', gameId))..add(DiagnosticsProperty('participantId', participantId))..add(DiagnosticsProperty('isEventGame', isEventGame));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is JoinedRoomOutcome&&(identical(other.gameId, gameId) || other.gameId == gameId)&&(identical(other.participantId, participantId) || other.participantId == participantId)&&(identical(other.isEventGame, isEventGame) || other.isEventGame == isEventGame));
}


@override
int get hashCode {
    return Object.hash(runtimeType,gameId,participantId,isEventGame);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'DeepLinkJoinOutcome.joinedRoom(gameId: $gameId, participantId: $participantId, isEventGame: $isEventGame)';
}


}

/// @nodoc
abstract mixin class $JoinedRoomOutcomeCopyWith<$Res> implements $DeepLinkJoinOutcomeCopyWith<$Res> {
  factory $JoinedRoomOutcomeCopyWith(JoinedRoomOutcome value, $Res Function(JoinedRoomOutcome) _then) = _$JoinedRoomOutcomeCopyWithImpl;
@useResult
$Res call({
 int gameId, int participantId, bool isEventGame
});




}
/// @nodoc
class _$JoinedRoomOutcomeCopyWithImpl<$Res>
    implements $JoinedRoomOutcomeCopyWith<$Res> {
  _$JoinedRoomOutcomeCopyWithImpl(this._self, this._then);

  final JoinedRoomOutcome _self;
  final $Res Function(JoinedRoomOutcome) _then;

/// Create a copy of DeepLinkJoinOutcome
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? gameId = null,Object? participantId = null,Object? isEventGame = null,}) {
  return _then(JoinedRoomOutcome(
gameId: null == gameId ? _self.gameId : gameId // ignore: cast_nullable_to_non_nullable
as int,participantId: null == participantId ? _self.participantId : participantId // ignore: cast_nullable_to_non_nullable
as int,isEventGame: null == isEventGame ? _self.isEventGame : isEventGame // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class AlreadyInRoomOutcome with DiagnosticableTreeMixin implements DeepLinkJoinOutcome {
  const AlreadyInRoomOutcome({this.participation});
  

 final  UserGameParticipationEntity? participation;

/// Create a copy of DeepLinkJoinOutcome
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AlreadyInRoomOutcomeCopyWith<AlreadyInRoomOutcome> get copyWith => _$AlreadyInRoomOutcomeCopyWithImpl<AlreadyInRoomOutcome>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'DeepLinkJoinOutcome.alreadyInRoom'))
    ..add(DiagnosticsProperty('participation', participation));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AlreadyInRoomOutcome&&(identical(other.participation, participation) || other.participation == participation));
}


@override
int get hashCode {
    return Object.hash(runtimeType,participation);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'DeepLinkJoinOutcome.alreadyInRoom(participation: $participation)';
}


}

/// @nodoc
abstract mixin class $AlreadyInRoomOutcomeCopyWith<$Res> implements $DeepLinkJoinOutcomeCopyWith<$Res> {
  factory $AlreadyInRoomOutcomeCopyWith(AlreadyInRoomOutcome value, $Res Function(AlreadyInRoomOutcome) _then) = _$AlreadyInRoomOutcomeCopyWithImpl;
@useResult
$Res call({
 UserGameParticipationEntity? participation
});


$UserGameParticipationEntityCopyWith<$Res>? get participation;

}
/// @nodoc
class _$AlreadyInRoomOutcomeCopyWithImpl<$Res>
    implements $AlreadyInRoomOutcomeCopyWith<$Res> {
  _$AlreadyInRoomOutcomeCopyWithImpl(this._self, this._then);

  final AlreadyInRoomOutcome _self;
  final $Res Function(AlreadyInRoomOutcome) _then;

/// Create a copy of DeepLinkJoinOutcome
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? participation = freezed,}) {
  return _then(AlreadyInRoomOutcome(
participation: freezed == participation ? _self.participation : participation // ignore: cast_nullable_to_non_nullable
as UserGameParticipationEntity?,
  ));
}

/// Create a copy of DeepLinkJoinOutcome
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserGameParticipationEntityCopyWith<$Res>? get participation {
    if (_self.participation == null) {
    return null;
  }

  return $UserGameParticipationEntityCopyWith<$Res>(_self.participation!, (value) {
    return _then(_self.copyWith(participation: value));
  });
}
}

/// @nodoc


class FailureOutcome with DiagnosticableTreeMixin implements DeepLinkJoinOutcome {
  const FailureOutcome({this.messageKey, this.errorCode});
  

 final  String? messageKey;
 final  String? errorCode;

/// Create a copy of DeepLinkJoinOutcome
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FailureOutcomeCopyWith<FailureOutcome> get copyWith => _$FailureOutcomeCopyWithImpl<FailureOutcome>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'DeepLinkJoinOutcome.failure'))
    ..add(DiagnosticsProperty('messageKey', messageKey))..add(DiagnosticsProperty('errorCode', errorCode));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is FailureOutcome&&(identical(other.messageKey, messageKey) || other.messageKey == messageKey)&&(identical(other.errorCode, errorCode) || other.errorCode == errorCode));
}


@override
int get hashCode {
    return Object.hash(runtimeType,messageKey,errorCode);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'DeepLinkJoinOutcome.failure(messageKey: $messageKey, errorCode: $errorCode)';
}


}

/// @nodoc
abstract mixin class $FailureOutcomeCopyWith<$Res> implements $DeepLinkJoinOutcomeCopyWith<$Res> {
  factory $FailureOutcomeCopyWith(FailureOutcome value, $Res Function(FailureOutcome) _then) = _$FailureOutcomeCopyWithImpl;
@useResult
$Res call({
 String? messageKey, String? errorCode
});




}
/// @nodoc
class _$FailureOutcomeCopyWithImpl<$Res>
    implements $FailureOutcomeCopyWith<$Res> {
  _$FailureOutcomeCopyWithImpl(this._self, this._then);

  final FailureOutcome _self;
  final $Res Function(FailureOutcome) _then;

/// Create a copy of DeepLinkJoinOutcome
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? messageKey = freezed,Object? errorCode = freezed,}) {
  return _then(FailureOutcome(
messageKey: freezed == messageKey ? _self.messageKey : messageKey // ignore: cast_nullable_to_non_nullable
as String?,errorCode: freezed == errorCode ? _self.errorCode : errorCode // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
