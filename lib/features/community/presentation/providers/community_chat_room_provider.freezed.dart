// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'community_chat_room_provider.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CommunityChatRoomState implements DiagnosticableTreeMixin {

 CommunityChatTimeline get timeline; CommunityChatConnectionState get connection;/// 목록(`GET /chat/rooms`)에서 찾은 인원수. 못 찾으면 null — 헤더가 정원만 그린다.
 int? get memberCount; int? get nextCursor; bool get hasNext; bool get loadingOlder;/// 방 멤버가 아니라는 소켓 에러(다른 기기에서 나감). 화면이 목록으로 나간다.
 bool get evicted;/// 가장 최근 소켓 에러 코드. [errorSeq]가 바뀔 때마다 화면이 한 번 알린다.
 String? get lastErrorCode; int get errorSeq;
/// Create a copy of CommunityChatRoomState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommunityChatRoomStateCopyWith<CommunityChatRoomState> get copyWith => _$CommunityChatRoomStateCopyWithImpl<CommunityChatRoomState>(this as CommunityChatRoomState, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as CommunityChatRoomState;
  properties
    ..add(DiagnosticsProperty('type', 'CommunityChatRoomState'))
    ..add(DiagnosticsProperty('timeline', _this.timeline))..add(DiagnosticsProperty('connection', _this.connection))..add(DiagnosticsProperty('memberCount', _this.memberCount))..add(DiagnosticsProperty('nextCursor', _this.nextCursor))..add(DiagnosticsProperty('hasNext', _this.hasNext))..add(DiagnosticsProperty('loadingOlder', _this.loadingOlder))..add(DiagnosticsProperty('evicted', _this.evicted))..add(DiagnosticsProperty('lastErrorCode', _this.lastErrorCode))..add(DiagnosticsProperty('errorSeq', _this.errorSeq));
}

@override
bool operator ==(Object other) {
  final _this = this as CommunityChatRoomState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CommunityChatRoomState&&(identical(other.timeline, _this.timeline) || other.timeline == _this.timeline)&&(identical(other.connection, _this.connection) || other.connection == _this.connection)&&(identical(other.memberCount, _this.memberCount) || other.memberCount == _this.memberCount)&&(identical(other.nextCursor, _this.nextCursor) || other.nextCursor == _this.nextCursor)&&(identical(other.hasNext, _this.hasNext) || other.hasNext == _this.hasNext)&&(identical(other.loadingOlder, _this.loadingOlder) || other.loadingOlder == _this.loadingOlder)&&(identical(other.evicted, _this.evicted) || other.evicted == _this.evicted)&&(identical(other.lastErrorCode, _this.lastErrorCode) || other.lastErrorCode == _this.lastErrorCode)&&(identical(other.errorSeq, _this.errorSeq) || other.errorSeq == _this.errorSeq));
}


@override
int get hashCode {
  final _this = this as CommunityChatRoomState;
  return Object.hash(runtimeType,_this.timeline,_this.connection,_this.memberCount,_this.nextCursor,_this.hasNext,_this.loadingOlder,_this.evicted,_this.lastErrorCode,_this.errorSeq);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as CommunityChatRoomState;
  return 'CommunityChatRoomState(timeline: ${_this.timeline}, connection: ${_this.connection}, memberCount: ${_this.memberCount}, nextCursor: ${_this.nextCursor}, hasNext: ${_this.hasNext}, loadingOlder: ${_this.loadingOlder}, evicted: ${_this.evicted}, lastErrorCode: ${_this.lastErrorCode}, errorSeq: ${_this.errorSeq})';
}


}

/// @nodoc
abstract mixin class $CommunityChatRoomStateCopyWith<$Res>  {
  factory $CommunityChatRoomStateCopyWith(CommunityChatRoomState value, $Res Function(CommunityChatRoomState) _then) = _$CommunityChatRoomStateCopyWithImpl;
@useResult
$Res call({
 CommunityChatTimeline timeline, CommunityChatConnectionState connection, int? memberCount, int? nextCursor, bool hasNext, bool loadingOlder, bool evicted, String? lastErrorCode, int errorSeq
});




}
/// @nodoc
class _$CommunityChatRoomStateCopyWithImpl<$Res>
    implements $CommunityChatRoomStateCopyWith<$Res> {
  _$CommunityChatRoomStateCopyWithImpl(this._self, this._then);

  final CommunityChatRoomState _self;
  final $Res Function(CommunityChatRoomState) _then;

/// Create a copy of CommunityChatRoomState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? timeline = null,Object? connection = null,Object? memberCount = freezed,Object? nextCursor = freezed,Object? hasNext = null,Object? loadingOlder = null,Object? evicted = null,Object? lastErrorCode = freezed,Object? errorSeq = null,}) {
  return _then(CommunityChatRoomState(
timeline: null == timeline ? _self.timeline : timeline // ignore: cast_nullable_to_non_nullable
as CommunityChatTimeline,connection: null == connection ? _self.connection : connection // ignore: cast_nullable_to_non_nullable
as CommunityChatConnectionState,memberCount: freezed == memberCount ? _self.memberCount : memberCount // ignore: cast_nullable_to_non_nullable
as int?,nextCursor: freezed == nextCursor ? _self.nextCursor : nextCursor // ignore: cast_nullable_to_non_nullable
as int?,hasNext: null == hasNext ? _self.hasNext : hasNext // ignore: cast_nullable_to_non_nullable
as bool,loadingOlder: null == loadingOlder ? _self.loadingOlder : loadingOlder // ignore: cast_nullable_to_non_nullable
as bool,evicted: null == evicted ? _self.evicted : evicted // ignore: cast_nullable_to_non_nullable
as bool,lastErrorCode: freezed == lastErrorCode ? _self.lastErrorCode : lastErrorCode // ignore: cast_nullable_to_non_nullable
as String?,errorSeq: null == errorSeq ? _self.errorSeq : errorSeq // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [CommunityChatRoomState].
extension CommunityChatRoomStatePatterns on CommunityChatRoomState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CommunityChatRoomState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CommunityChatRoomState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CommunityChatRoomState value)  $default,){
final _that = this;
switch (_that) {
case _CommunityChatRoomState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CommunityChatRoomState value)?  $default,){
final _that = this;
switch (_that) {
case _CommunityChatRoomState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CommunityChatTimeline timeline,  CommunityChatConnectionState connection,  int? memberCount,  int? nextCursor,  bool hasNext,  bool loadingOlder,  bool evicted,  String? lastErrorCode,  int errorSeq)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CommunityChatRoomState() when $default != null:
return $default(_that.timeline,_that.connection,_that.memberCount,_that.nextCursor,_that.hasNext,_that.loadingOlder,_that.evicted,_that.lastErrorCode,_that.errorSeq);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CommunityChatTimeline timeline,  CommunityChatConnectionState connection,  int? memberCount,  int? nextCursor,  bool hasNext,  bool loadingOlder,  bool evicted,  String? lastErrorCode,  int errorSeq)  $default,) {final _that = this;
switch (_that) {
case _CommunityChatRoomState():
return $default(_that.timeline,_that.connection,_that.memberCount,_that.nextCursor,_that.hasNext,_that.loadingOlder,_that.evicted,_that.lastErrorCode,_that.errorSeq);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CommunityChatTimeline timeline,  CommunityChatConnectionState connection,  int? memberCount,  int? nextCursor,  bool hasNext,  bool loadingOlder,  bool evicted,  String? lastErrorCode,  int errorSeq)?  $default,) {final _that = this;
switch (_that) {
case _CommunityChatRoomState() when $default != null:
return $default(_that.timeline,_that.connection,_that.memberCount,_that.nextCursor,_that.hasNext,_that.loadingOlder,_that.evicted,_that.lastErrorCode,_that.errorSeq);case _:
  return null;

}
}

}

/// @nodoc


class _CommunityChatRoomState with DiagnosticableTreeMixin implements CommunityChatRoomState {
  const _CommunityChatRoomState({required this.timeline, this.connection = CommunityChatConnectionState.connecting, this.memberCount, this.nextCursor, this.hasNext = false, this.loadingOlder = false, this.evicted = false, this.lastErrorCode, this.errorSeq = 0});
  

@override final  CommunityChatTimeline timeline;
@override@JsonKey() final  CommunityChatConnectionState connection;
/// 목록(`GET /chat/rooms`)에서 찾은 인원수. 못 찾으면 null — 헤더가 정원만 그린다.
@override final  int? memberCount;
@override final  int? nextCursor;
@override@JsonKey() final  bool hasNext;
@override@JsonKey() final  bool loadingOlder;
/// 방 멤버가 아니라는 소켓 에러(다른 기기에서 나감). 화면이 목록으로 나간다.
@override@JsonKey() final  bool evicted;
/// 가장 최근 소켓 에러 코드. [errorSeq]가 바뀔 때마다 화면이 한 번 알린다.
@override final  String? lastErrorCode;
@override@JsonKey() final  int errorSeq;

/// Create a copy of CommunityChatRoomState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CommunityChatRoomStateCopyWith<_CommunityChatRoomState> get copyWith => __$CommunityChatRoomStateCopyWithImpl<_CommunityChatRoomState>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'CommunityChatRoomState'))
    ..add(DiagnosticsProperty('timeline', timeline))..add(DiagnosticsProperty('connection', connection))..add(DiagnosticsProperty('memberCount', memberCount))..add(DiagnosticsProperty('nextCursor', nextCursor))..add(DiagnosticsProperty('hasNext', hasNext))..add(DiagnosticsProperty('loadingOlder', loadingOlder))..add(DiagnosticsProperty('evicted', evicted))..add(DiagnosticsProperty('lastErrorCode', lastErrorCode))..add(DiagnosticsProperty('errorSeq', errorSeq));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CommunityChatRoomState&&(identical(other.timeline, timeline) || other.timeline == timeline)&&(identical(other.connection, connection) || other.connection == connection)&&(identical(other.memberCount, memberCount) || other.memberCount == memberCount)&&(identical(other.nextCursor, nextCursor) || other.nextCursor == nextCursor)&&(identical(other.hasNext, hasNext) || other.hasNext == hasNext)&&(identical(other.loadingOlder, loadingOlder) || other.loadingOlder == loadingOlder)&&(identical(other.evicted, evicted) || other.evicted == evicted)&&(identical(other.lastErrorCode, lastErrorCode) || other.lastErrorCode == lastErrorCode)&&(identical(other.errorSeq, errorSeq) || other.errorSeq == errorSeq));
}


@override
int get hashCode {
    return Object.hash(runtimeType,timeline,connection,memberCount,nextCursor,hasNext,loadingOlder,evicted,lastErrorCode,errorSeq);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'CommunityChatRoomState(timeline: $timeline, connection: $connection, memberCount: $memberCount, nextCursor: $nextCursor, hasNext: $hasNext, loadingOlder: $loadingOlder, evicted: $evicted, lastErrorCode: $lastErrorCode, errorSeq: $errorSeq)';
}


}

/// @nodoc
abstract mixin class _$CommunityChatRoomStateCopyWith<$Res> implements $CommunityChatRoomStateCopyWith<$Res> {
  factory _$CommunityChatRoomStateCopyWith(_CommunityChatRoomState value, $Res Function(_CommunityChatRoomState) _then) = __$CommunityChatRoomStateCopyWithImpl;
@override @useResult
$Res call({
 CommunityChatTimeline timeline, CommunityChatConnectionState connection, int? memberCount, int? nextCursor, bool hasNext, bool loadingOlder, bool evicted, String? lastErrorCode, int errorSeq
});




}
/// @nodoc
class __$CommunityChatRoomStateCopyWithImpl<$Res>
    implements _$CommunityChatRoomStateCopyWith<$Res> {
  __$CommunityChatRoomStateCopyWithImpl(this._self, this._then);

  final _CommunityChatRoomState _self;
  final $Res Function(_CommunityChatRoomState) _then;

/// Create a copy of CommunityChatRoomState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? timeline = null,Object? connection = null,Object? memberCount = freezed,Object? nextCursor = freezed,Object? hasNext = null,Object? loadingOlder = null,Object? evicted = null,Object? lastErrorCode = freezed,Object? errorSeq = null,}) {
  return _then(_CommunityChatRoomState(
timeline: null == timeline ? _self.timeline : timeline // ignore: cast_nullable_to_non_nullable
as CommunityChatTimeline,connection: null == connection ? _self.connection : connection // ignore: cast_nullable_to_non_nullable
as CommunityChatConnectionState,memberCount: freezed == memberCount ? _self.memberCount : memberCount // ignore: cast_nullable_to_non_nullable
as int?,nextCursor: freezed == nextCursor ? _self.nextCursor : nextCursor // ignore: cast_nullable_to_non_nullable
as int?,hasNext: null == hasNext ? _self.hasNext : hasNext // ignore: cast_nullable_to_non_nullable
as bool,loadingOlder: null == loadingOlder ? _self.loadingOlder : loadingOlder // ignore: cast_nullable_to_non_nullable
as bool,evicted: null == evicted ? _self.evicted : evicted // ignore: cast_nullable_to_non_nullable
as bool,lastErrorCode: freezed == lastErrorCode ? _self.lastErrorCode : lastErrorCode // ignore: cast_nullable_to_non_nullable
as String?,errorSeq: null == errorSeq ? _self.errorSeq : errorSeq // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
