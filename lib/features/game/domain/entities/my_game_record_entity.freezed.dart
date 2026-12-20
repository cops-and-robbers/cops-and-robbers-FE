// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'my_game_record_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MyGameRecordEntity {

/// 게임 시작 시점 닉네임 (개인 탭 1행)
 String get nickname;/// 팀 ("POLICE" | "ROBBER")
 String get team;/// 종료 시점 상태 ("ALIVE" | "JAILED" 등)
 String get status;/// 내가 체포한 횟수
 int get arrestCount;/// 내가 잡힌 횟수
 int get arrestedCount;/// 내가 우리 팀 MVP인지 — true일 때만 개인 탭에 배너를 띄운다
 bool get isMvp;
/// Create a copy of MyGameRecordEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MyGameRecordEntityCopyWith<MyGameRecordEntity> get copyWith => _$MyGameRecordEntityCopyWithImpl<MyGameRecordEntity>(this as MyGameRecordEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MyGameRecordEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MyGameRecordEntity&&(identical(other.nickname, _this.nickname) || other.nickname == _this.nickname)&&(identical(other.team, _this.team) || other.team == _this.team)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.arrestCount, _this.arrestCount) || other.arrestCount == _this.arrestCount)&&(identical(other.arrestedCount, _this.arrestedCount) || other.arrestedCount == _this.arrestedCount)&&(identical(other.isMvp, _this.isMvp) || other.isMvp == _this.isMvp));
}


@override
int get hashCode {
  final _this = this as MyGameRecordEntity;
  return Object.hash(runtimeType,_this.nickname,_this.team,_this.status,_this.arrestCount,_this.arrestedCount,_this.isMvp);
}

@override
String toString() {
  final _this = this as MyGameRecordEntity;
  return 'MyGameRecordEntity(nickname: ${_this.nickname}, team: ${_this.team}, status: ${_this.status}, arrestCount: ${_this.arrestCount}, arrestedCount: ${_this.arrestedCount}, isMvp: ${_this.isMvp})';
}


}

/// @nodoc
abstract mixin class $MyGameRecordEntityCopyWith<$Res>  {
  factory $MyGameRecordEntityCopyWith(MyGameRecordEntity value, $Res Function(MyGameRecordEntity) _then) = _$MyGameRecordEntityCopyWithImpl;
@useResult
$Res call({
 String nickname, String team, String status, int arrestCount, int arrestedCount, bool isMvp
});




}
/// @nodoc
class _$MyGameRecordEntityCopyWithImpl<$Res>
    implements $MyGameRecordEntityCopyWith<$Res> {
  _$MyGameRecordEntityCopyWithImpl(this._self, this._then);

  final MyGameRecordEntity _self;
  final $Res Function(MyGameRecordEntity) _then;

/// Create a copy of MyGameRecordEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? nickname = null,Object? team = null,Object? status = null,Object? arrestCount = null,Object? arrestedCount = null,Object? isMvp = null,}) {
  return _then(MyGameRecordEntity(
nickname: null == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String,team: null == team ? _self.team : team // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,arrestCount: null == arrestCount ? _self.arrestCount : arrestCount // ignore: cast_nullable_to_non_nullable
as int,arrestedCount: null == arrestedCount ? _self.arrestedCount : arrestedCount // ignore: cast_nullable_to_non_nullable
as int,isMvp: null == isMvp ? _self.isMvp : isMvp // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [MyGameRecordEntity].
extension MyGameRecordEntityPatterns on MyGameRecordEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MyGameRecordEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MyGameRecordEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MyGameRecordEntity value)  $default,){
final _that = this;
switch (_that) {
case _MyGameRecordEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MyGameRecordEntity value)?  $default,){
final _that = this;
switch (_that) {
case _MyGameRecordEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String nickname,  String team,  String status,  int arrestCount,  int arrestedCount,  bool isMvp)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MyGameRecordEntity() when $default != null:
return $default(_that.nickname,_that.team,_that.status,_that.arrestCount,_that.arrestedCount,_that.isMvp);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String nickname,  String team,  String status,  int arrestCount,  int arrestedCount,  bool isMvp)  $default,) {final _that = this;
switch (_that) {
case _MyGameRecordEntity():
return $default(_that.nickname,_that.team,_that.status,_that.arrestCount,_that.arrestedCount,_that.isMvp);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String nickname,  String team,  String status,  int arrestCount,  int arrestedCount,  bool isMvp)?  $default,) {final _that = this;
switch (_that) {
case _MyGameRecordEntity() when $default != null:
return $default(_that.nickname,_that.team,_that.status,_that.arrestCount,_that.arrestedCount,_that.isMvp);case _:
  return null;

}
}

}

/// @nodoc


class _MyGameRecordEntity implements MyGameRecordEntity {
  const _MyGameRecordEntity({required this.nickname, required this.team, required this.status, required this.arrestCount, required this.arrestedCount, this.isMvp = false});
  

/// 게임 시작 시점 닉네임 (개인 탭 1행)
@override final  String nickname;
/// 팀 ("POLICE" | "ROBBER")
@override final  String team;
/// 종료 시점 상태 ("ALIVE" | "JAILED" 등)
@override final  String status;
/// 내가 체포한 횟수
@override final  int arrestCount;
/// 내가 잡힌 횟수
@override final  int arrestedCount;
/// 내가 우리 팀 MVP인지 — true일 때만 개인 탭에 배너를 띄운다
@override@JsonKey() final  bool isMvp;

/// Create a copy of MyGameRecordEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MyGameRecordEntityCopyWith<_MyGameRecordEntity> get copyWith => __$MyGameRecordEntityCopyWithImpl<_MyGameRecordEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MyGameRecordEntity&&(identical(other.nickname, nickname) || other.nickname == nickname)&&(identical(other.team, team) || other.team == team)&&(identical(other.status, status) || other.status == status)&&(identical(other.arrestCount, arrestCount) || other.arrestCount == arrestCount)&&(identical(other.arrestedCount, arrestedCount) || other.arrestedCount == arrestedCount)&&(identical(other.isMvp, isMvp) || other.isMvp == isMvp));
}


@override
int get hashCode {
    return Object.hash(runtimeType,nickname,team,status,arrestCount,arrestedCount,isMvp);
}

@override
String toString() {
    return 'MyGameRecordEntity(nickname: $nickname, team: $team, status: $status, arrestCount: $arrestCount, arrestedCount: $arrestedCount, isMvp: $isMvp)';
}


}

/// @nodoc
abstract mixin class _$MyGameRecordEntityCopyWith<$Res> implements $MyGameRecordEntityCopyWith<$Res> {
  factory _$MyGameRecordEntityCopyWith(_MyGameRecordEntity value, $Res Function(_MyGameRecordEntity) _then) = __$MyGameRecordEntityCopyWithImpl;
@override @useResult
$Res call({
 String nickname, String team, String status, int arrestCount, int arrestedCount, bool isMvp
});




}
/// @nodoc
class __$MyGameRecordEntityCopyWithImpl<$Res>
    implements _$MyGameRecordEntityCopyWith<$Res> {
  __$MyGameRecordEntityCopyWithImpl(this._self, this._then);

  final _MyGameRecordEntity _self;
  final $Res Function(_MyGameRecordEntity) _then;

/// Create a copy of MyGameRecordEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? nickname = null,Object? team = null,Object? status = null,Object? arrestCount = null,Object? arrestedCount = null,Object? isMvp = null,}) {
  return _then(_MyGameRecordEntity(
nickname: null == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String,team: null == team ? _self.team : team // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,arrestCount: null == arrestCount ? _self.arrestCount : arrestCount // ignore: cast_nullable_to_non_nullable
as int,arrestedCount: null == arrestedCount ? _self.arrestedCount : arrestedCount // ignore: cast_nullable_to_non_nullable
as int,isMvp: null == isMvp ? _self.isMvp : isMvp // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
