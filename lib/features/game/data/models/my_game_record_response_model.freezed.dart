// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'my_game_record_response_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MyGameRecordResponseModel {

/// 게임 시작 시점 닉네임
 String get nickname;/// 팀 ("POLICE" | "ROBBER")
 String get team;/// 종료 시점 상태 ("WAITING" | "ALIVE" | "JAILED" | "POLICE_WAITING")
 String get status;/// 내가 체포한 횟수 (경찰 행만 증가)
 int get arrestCount;/// 내가 잡힌 횟수 (도둑 행만 증가)
 int get arrestedCount;/// 게임 중 퇴장한 시각. 끝까지 있었으면 null
 String? get leftAt;/// 내가 우리 팀 MVP인지 (BE #212). 팀당 1명만 true다(동점은 서버가 이동 거리로 가린다).
/// 필드가 없는 구버전 서버 응답은 false로 읽는다.
 bool get isMvp;
/// Create a copy of MyGameRecordResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MyGameRecordResponseModelCopyWith<MyGameRecordResponseModel> get copyWith => _$MyGameRecordResponseModelCopyWithImpl<MyGameRecordResponseModel>(this as MyGameRecordResponseModel, _$identity);

  /// Serializes this MyGameRecordResponseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MyGameRecordResponseModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MyGameRecordResponseModel&&(identical(other.nickname, _this.nickname) || other.nickname == _this.nickname)&&(identical(other.team, _this.team) || other.team == _this.team)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.arrestCount, _this.arrestCount) || other.arrestCount == _this.arrestCount)&&(identical(other.arrestedCount, _this.arrestedCount) || other.arrestedCount == _this.arrestedCount)&&(identical(other.leftAt, _this.leftAt) || other.leftAt == _this.leftAt)&&(identical(other.isMvp, _this.isMvp) || other.isMvp == _this.isMvp));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MyGameRecordResponseModel;
  return Object.hash(runtimeType,_this.nickname,_this.team,_this.status,_this.arrestCount,_this.arrestedCount,_this.leftAt,_this.isMvp);
}

@override
String toString() {
  final _this = this as MyGameRecordResponseModel;
  return 'MyGameRecordResponseModel(nickname: ${_this.nickname}, team: ${_this.team}, status: ${_this.status}, arrestCount: ${_this.arrestCount}, arrestedCount: ${_this.arrestedCount}, leftAt: ${_this.leftAt}, isMvp: ${_this.isMvp})';
}


}

/// @nodoc
abstract mixin class $MyGameRecordResponseModelCopyWith<$Res>  {
  factory $MyGameRecordResponseModelCopyWith(MyGameRecordResponseModel value, $Res Function(MyGameRecordResponseModel) _then) = _$MyGameRecordResponseModelCopyWithImpl;
@useResult
$Res call({
 String nickname, String team, String status, int arrestCount, int arrestedCount, String? leftAt, bool isMvp
});




}
/// @nodoc
class _$MyGameRecordResponseModelCopyWithImpl<$Res>
    implements $MyGameRecordResponseModelCopyWith<$Res> {
  _$MyGameRecordResponseModelCopyWithImpl(this._self, this._then);

  final MyGameRecordResponseModel _self;
  final $Res Function(MyGameRecordResponseModel) _then;

/// Create a copy of MyGameRecordResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? nickname = null,Object? team = null,Object? status = null,Object? arrestCount = null,Object? arrestedCount = null,Object? leftAt = freezed,Object? isMvp = null,}) {
  return _then(MyGameRecordResponseModel(
nickname: null == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String,team: null == team ? _self.team : team // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,arrestCount: null == arrestCount ? _self.arrestCount : arrestCount // ignore: cast_nullable_to_non_nullable
as int,arrestedCount: null == arrestedCount ? _self.arrestedCount : arrestedCount // ignore: cast_nullable_to_non_nullable
as int,leftAt: freezed == leftAt ? _self.leftAt : leftAt // ignore: cast_nullable_to_non_nullable
as String?,isMvp: null == isMvp ? _self.isMvp : isMvp // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [MyGameRecordResponseModel].
extension MyGameRecordResponseModelPatterns on MyGameRecordResponseModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MyGameRecordResponseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MyGameRecordResponseModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MyGameRecordResponseModel value)  $default,){
final _that = this;
switch (_that) {
case _MyGameRecordResponseModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MyGameRecordResponseModel value)?  $default,){
final _that = this;
switch (_that) {
case _MyGameRecordResponseModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String nickname,  String team,  String status,  int arrestCount,  int arrestedCount,  String? leftAt,  bool isMvp)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MyGameRecordResponseModel() when $default != null:
return $default(_that.nickname,_that.team,_that.status,_that.arrestCount,_that.arrestedCount,_that.leftAt,_that.isMvp);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String nickname,  String team,  String status,  int arrestCount,  int arrestedCount,  String? leftAt,  bool isMvp)  $default,) {final _that = this;
switch (_that) {
case _MyGameRecordResponseModel():
return $default(_that.nickname,_that.team,_that.status,_that.arrestCount,_that.arrestedCount,_that.leftAt,_that.isMvp);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String nickname,  String team,  String status,  int arrestCount,  int arrestedCount,  String? leftAt,  bool isMvp)?  $default,) {final _that = this;
switch (_that) {
case _MyGameRecordResponseModel() when $default != null:
return $default(_that.nickname,_that.team,_that.status,_that.arrestCount,_that.arrestedCount,_that.leftAt,_that.isMvp);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MyGameRecordResponseModel implements MyGameRecordResponseModel {
  const _MyGameRecordResponseModel({required this.nickname, required this.team, required this.status, required this.arrestCount, required this.arrestedCount, this.leftAt, this.isMvp = false});
  factory _MyGameRecordResponseModel.fromJson(Map<String, dynamic> json) => _$MyGameRecordResponseModelFromJson(json);

/// 게임 시작 시점 닉네임
@override final  String nickname;
/// 팀 ("POLICE" | "ROBBER")
@override final  String team;
/// 종료 시점 상태 ("WAITING" | "ALIVE" | "JAILED" | "POLICE_WAITING")
@override final  String status;
/// 내가 체포한 횟수 (경찰 행만 증가)
@override final  int arrestCount;
/// 내가 잡힌 횟수 (도둑 행만 증가)
@override final  int arrestedCount;
/// 게임 중 퇴장한 시각. 끝까지 있었으면 null
@override final  String? leftAt;
/// 내가 우리 팀 MVP인지 (BE #212). 팀당 1명만 true다(동점은 서버가 이동 거리로 가린다).
/// 필드가 없는 구버전 서버 응답은 false로 읽는다.
@override@JsonKey() final  bool isMvp;

/// Create a copy of MyGameRecordResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MyGameRecordResponseModelCopyWith<_MyGameRecordResponseModel> get copyWith => __$MyGameRecordResponseModelCopyWithImpl<_MyGameRecordResponseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MyGameRecordResponseModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MyGameRecordResponseModel&&(identical(other.nickname, nickname) || other.nickname == nickname)&&(identical(other.team, team) || other.team == team)&&(identical(other.status, status) || other.status == status)&&(identical(other.arrestCount, arrestCount) || other.arrestCount == arrestCount)&&(identical(other.arrestedCount, arrestedCount) || other.arrestedCount == arrestedCount)&&(identical(other.leftAt, leftAt) || other.leftAt == leftAt)&&(identical(other.isMvp, isMvp) || other.isMvp == isMvp));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,nickname,team,status,arrestCount,arrestedCount,leftAt,isMvp);
}

@override
String toString() {
    return 'MyGameRecordResponseModel(nickname: $nickname, team: $team, status: $status, arrestCount: $arrestCount, arrestedCount: $arrestedCount, leftAt: $leftAt, isMvp: $isMvp)';
}


}

/// @nodoc
abstract mixin class _$MyGameRecordResponseModelCopyWith<$Res> implements $MyGameRecordResponseModelCopyWith<$Res> {
  factory _$MyGameRecordResponseModelCopyWith(_MyGameRecordResponseModel value, $Res Function(_MyGameRecordResponseModel) _then) = __$MyGameRecordResponseModelCopyWithImpl;
@override @useResult
$Res call({
 String nickname, String team, String status, int arrestCount, int arrestedCount, String? leftAt, bool isMvp
});




}
/// @nodoc
class __$MyGameRecordResponseModelCopyWithImpl<$Res>
    implements _$MyGameRecordResponseModelCopyWith<$Res> {
  __$MyGameRecordResponseModelCopyWithImpl(this._self, this._then);

  final _MyGameRecordResponseModel _self;
  final $Res Function(_MyGameRecordResponseModel) _then;

/// Create a copy of MyGameRecordResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? nickname = null,Object? team = null,Object? status = null,Object? arrestCount = null,Object? arrestedCount = null,Object? leftAt = freezed,Object? isMvp = null,}) {
  return _then(_MyGameRecordResponseModel(
nickname: null == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String,team: null == team ? _self.team : team // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,arrestCount: null == arrestCount ? _self.arrestCount : arrestCount // ignore: cast_nullable_to_non_nullable
as int,arrestedCount: null == arrestedCount ? _self.arrestedCount : arrestedCount // ignore: cast_nullable_to_non_nullable
as int,leftAt: freezed == leftAt ? _self.leftAt : leftAt // ignore: cast_nullable_to_non_nullable
as String?,isMvp: null == isMvp ? _self.isMvp : isMvp // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
