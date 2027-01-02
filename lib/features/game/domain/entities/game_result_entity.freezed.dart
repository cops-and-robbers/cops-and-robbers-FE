// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'game_result_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$GameResultEntity {

/// 승리 팀 ("POLICE" | "ROBBER"). 현상수배는 null
 String? get winnerTeam;/// 게임 진행 시간(초)
 int get durationSeconds;/// 총 체포 횟수
 int get totalArrestCount;/// 남은 도둑 수
 int get remainingRobberCount;/// 경찰·도둑 팀 MVP 닉네임 — 없으면 null (MVP 공개 화면은 null 팀을 건너뛴다)
 String? get policeMvpNickname; String? get robberMvpNickname;/// 현상수배의 순위와 판별 결과. 순위가 없으면 null
 WantedResultModel? get wantedResult;
/// Create a copy of GameResultEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GameResultEntityCopyWith<GameResultEntity> get copyWith => _$GameResultEntityCopyWithImpl<GameResultEntity>(this as GameResultEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as GameResultEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GameResultEntity&&(identical(other.winnerTeam, _this.winnerTeam) || other.winnerTeam == _this.winnerTeam)&&(identical(other.durationSeconds, _this.durationSeconds) || other.durationSeconds == _this.durationSeconds)&&(identical(other.totalArrestCount, _this.totalArrestCount) || other.totalArrestCount == _this.totalArrestCount)&&(identical(other.remainingRobberCount, _this.remainingRobberCount) || other.remainingRobberCount == _this.remainingRobberCount)&&(identical(other.policeMvpNickname, _this.policeMvpNickname) || other.policeMvpNickname == _this.policeMvpNickname)&&(identical(other.robberMvpNickname, _this.robberMvpNickname) || other.robberMvpNickname == _this.robberMvpNickname)&&(identical(other.wantedResult, _this.wantedResult) || other.wantedResult == _this.wantedResult));
}


@override
int get hashCode {
  final _this = this as GameResultEntity;
  return Object.hash(runtimeType,_this.winnerTeam,_this.durationSeconds,_this.totalArrestCount,_this.remainingRobberCount,_this.policeMvpNickname,_this.robberMvpNickname,_this.wantedResult);
}

@override
String toString() {
  final _this = this as GameResultEntity;
  return 'GameResultEntity(winnerTeam: ${_this.winnerTeam}, durationSeconds: ${_this.durationSeconds}, totalArrestCount: ${_this.totalArrestCount}, remainingRobberCount: ${_this.remainingRobberCount}, policeMvpNickname: ${_this.policeMvpNickname}, robberMvpNickname: ${_this.robberMvpNickname}, wantedResult: ${_this.wantedResult})';
}


}

/// @nodoc
abstract mixin class $GameResultEntityCopyWith<$Res>  {
  factory $GameResultEntityCopyWith(GameResultEntity value, $Res Function(GameResultEntity) _then) = _$GameResultEntityCopyWithImpl;
@useResult
$Res call({
 String? winnerTeam, int durationSeconds, int totalArrestCount, int remainingRobberCount, String? policeMvpNickname, String? robberMvpNickname, WantedResultModel? wantedResult
});


$WantedResultModelCopyWith<$Res>? get wantedResult;

}
/// @nodoc
class _$GameResultEntityCopyWithImpl<$Res>
    implements $GameResultEntityCopyWith<$Res> {
  _$GameResultEntityCopyWithImpl(this._self, this._then);

  final GameResultEntity _self;
  final $Res Function(GameResultEntity) _then;

/// Create a copy of GameResultEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? winnerTeam = freezed,Object? durationSeconds = null,Object? totalArrestCount = null,Object? remainingRobberCount = null,Object? policeMvpNickname = freezed,Object? robberMvpNickname = freezed,Object? wantedResult = freezed,}) {
  return _then(GameResultEntity(
winnerTeam: freezed == winnerTeam ? _self.winnerTeam : winnerTeam // ignore: cast_nullable_to_non_nullable
as String?,durationSeconds: null == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as int,totalArrestCount: null == totalArrestCount ? _self.totalArrestCount : totalArrestCount // ignore: cast_nullable_to_non_nullable
as int,remainingRobberCount: null == remainingRobberCount ? _self.remainingRobberCount : remainingRobberCount // ignore: cast_nullable_to_non_nullable
as int,policeMvpNickname: freezed == policeMvpNickname ? _self.policeMvpNickname : policeMvpNickname // ignore: cast_nullable_to_non_nullable
as String?,robberMvpNickname: freezed == robberMvpNickname ? _self.robberMvpNickname : robberMvpNickname // ignore: cast_nullable_to_non_nullable
as String?,wantedResult: freezed == wantedResult ? _self.wantedResult : wantedResult // ignore: cast_nullable_to_non_nullable
as WantedResultModel?,
  ));
}
/// Create a copy of GameResultEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WantedResultModelCopyWith<$Res>? get wantedResult {
    if (_self.wantedResult == null) {
    return null;
  }

  return $WantedResultModelCopyWith<$Res>(_self.wantedResult!, (value) {
    return _then(_self.copyWith(wantedResult: value));
  });
}
}


/// Adds pattern-matching-related methods to [GameResultEntity].
extension GameResultEntityPatterns on GameResultEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GameResultEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GameResultEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GameResultEntity value)  $default,){
final _that = this;
switch (_that) {
case _GameResultEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GameResultEntity value)?  $default,){
final _that = this;
switch (_that) {
case _GameResultEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? winnerTeam,  int durationSeconds,  int totalArrestCount,  int remainingRobberCount,  String? policeMvpNickname,  String? robberMvpNickname,  WantedResultModel? wantedResult)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GameResultEntity() when $default != null:
return $default(_that.winnerTeam,_that.durationSeconds,_that.totalArrestCount,_that.remainingRobberCount,_that.policeMvpNickname,_that.robberMvpNickname,_that.wantedResult);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? winnerTeam,  int durationSeconds,  int totalArrestCount,  int remainingRobberCount,  String? policeMvpNickname,  String? robberMvpNickname,  WantedResultModel? wantedResult)  $default,) {final _that = this;
switch (_that) {
case _GameResultEntity():
return $default(_that.winnerTeam,_that.durationSeconds,_that.totalArrestCount,_that.remainingRobberCount,_that.policeMvpNickname,_that.robberMvpNickname,_that.wantedResult);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? winnerTeam,  int durationSeconds,  int totalArrestCount,  int remainingRobberCount,  String? policeMvpNickname,  String? robberMvpNickname,  WantedResultModel? wantedResult)?  $default,) {final _that = this;
switch (_that) {
case _GameResultEntity() when $default != null:
return $default(_that.winnerTeam,_that.durationSeconds,_that.totalArrestCount,_that.remainingRobberCount,_that.policeMvpNickname,_that.robberMvpNickname,_that.wantedResult);case _:
  return null;

}
}

}

/// @nodoc


class _GameResultEntity implements GameResultEntity {
  const _GameResultEntity({this.winnerTeam, required this.durationSeconds, required this.totalArrestCount, required this.remainingRobberCount, this.policeMvpNickname, this.robberMvpNickname, this.wantedResult});
  

/// 승리 팀 ("POLICE" | "ROBBER"). 현상수배는 null
@override final  String? winnerTeam;
/// 게임 진행 시간(초)
@override final  int durationSeconds;
/// 총 체포 횟수
@override final  int totalArrestCount;
/// 남은 도둑 수
@override final  int remainingRobberCount;
/// 경찰·도둑 팀 MVP 닉네임 — 없으면 null (MVP 공개 화면은 null 팀을 건너뛴다)
@override final  String? policeMvpNickname;
@override final  String? robberMvpNickname;
/// 현상수배의 순위와 판별 결과. 순위가 없으면 null
@override final  WantedResultModel? wantedResult;

/// Create a copy of GameResultEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GameResultEntityCopyWith<_GameResultEntity> get copyWith => __$GameResultEntityCopyWithImpl<_GameResultEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GameResultEntity&&(identical(other.winnerTeam, winnerTeam) || other.winnerTeam == winnerTeam)&&(identical(other.durationSeconds, durationSeconds) || other.durationSeconds == durationSeconds)&&(identical(other.totalArrestCount, totalArrestCount) || other.totalArrestCount == totalArrestCount)&&(identical(other.remainingRobberCount, remainingRobberCount) || other.remainingRobberCount == remainingRobberCount)&&(identical(other.policeMvpNickname, policeMvpNickname) || other.policeMvpNickname == policeMvpNickname)&&(identical(other.robberMvpNickname, robberMvpNickname) || other.robberMvpNickname == robberMvpNickname)&&(identical(other.wantedResult, wantedResult) || other.wantedResult == wantedResult));
}


@override
int get hashCode {
    return Object.hash(runtimeType,winnerTeam,durationSeconds,totalArrestCount,remainingRobberCount,policeMvpNickname,robberMvpNickname,wantedResult);
}

@override
String toString() {
    return 'GameResultEntity(winnerTeam: $winnerTeam, durationSeconds: $durationSeconds, totalArrestCount: $totalArrestCount, remainingRobberCount: $remainingRobberCount, policeMvpNickname: $policeMvpNickname, robberMvpNickname: $robberMvpNickname, wantedResult: $wantedResult)';
}


}

/// @nodoc
abstract mixin class _$GameResultEntityCopyWith<$Res> implements $GameResultEntityCopyWith<$Res> {
  factory _$GameResultEntityCopyWith(_GameResultEntity value, $Res Function(_GameResultEntity) _then) = __$GameResultEntityCopyWithImpl;
@override @useResult
$Res call({
 String? winnerTeam, int durationSeconds, int totalArrestCount, int remainingRobberCount, String? policeMvpNickname, String? robberMvpNickname, WantedResultModel? wantedResult
});


@override $WantedResultModelCopyWith<$Res>? get wantedResult;

}
/// @nodoc
class __$GameResultEntityCopyWithImpl<$Res>
    implements _$GameResultEntityCopyWith<$Res> {
  __$GameResultEntityCopyWithImpl(this._self, this._then);

  final _GameResultEntity _self;
  final $Res Function(_GameResultEntity) _then;

/// Create a copy of GameResultEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? winnerTeam = freezed,Object? durationSeconds = null,Object? totalArrestCount = null,Object? remainingRobberCount = null,Object? policeMvpNickname = freezed,Object? robberMvpNickname = freezed,Object? wantedResult = freezed,}) {
  return _then(_GameResultEntity(
winnerTeam: freezed == winnerTeam ? _self.winnerTeam : winnerTeam // ignore: cast_nullable_to_non_nullable
as String?,durationSeconds: null == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as int,totalArrestCount: null == totalArrestCount ? _self.totalArrestCount : totalArrestCount // ignore: cast_nullable_to_non_nullable
as int,remainingRobberCount: null == remainingRobberCount ? _self.remainingRobberCount : remainingRobberCount // ignore: cast_nullable_to_non_nullable
as int,policeMvpNickname: freezed == policeMvpNickname ? _self.policeMvpNickname : policeMvpNickname // ignore: cast_nullable_to_non_nullable
as String?,robberMvpNickname: freezed == robberMvpNickname ? _self.robberMvpNickname : robberMvpNickname // ignore: cast_nullable_to_non_nullable
as String?,wantedResult: freezed == wantedResult ? _self.wantedResult : wantedResult // ignore: cast_nullable_to_non_nullable
as WantedResultModel?,
  ));
}

/// Create a copy of GameResultEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WantedResultModelCopyWith<$Res>? get wantedResult {
    if (_self.wantedResult == null) {
    return null;
  }

  return $WantedResultModelCopyWith<$Res>(_self.wantedResult!, (value) {
    return _then(_self.copyWith(wantedResult: value));
  });
}
}

// dart format on
