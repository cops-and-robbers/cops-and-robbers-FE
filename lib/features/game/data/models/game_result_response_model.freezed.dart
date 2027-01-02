// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'game_result_response_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GameResultResponseModel {

/// 승리 팀 ("POLICE" | "ROBBER"). 현상수배는 승리 팀이 없다
 String? get winnerTeam;/// 게임 진행 시간(초)
 int get durationSeconds;/// 총 체포 횟수
 int get totalArrestCount;/// 남은 도둑 수
 int get remainingRobberCount;/// 팀 MVP (BE #212). 팀당 1명이고, 후보가 없거나(전원 중도 퇴장)
/// 필드가 없는 구버전 서버 응답이면 null이다.
 GameMvpModel? get policeMvp; GameMvpModel? get robberMvp;/// 현상수배의 순위와 판별 결과. 다른 모드는 비어 있다
 List<WantedRankModel> get ranking;@JsonKey(fromJson: wantedRoundsFromJson) List<WantedRoundResultModel> get rounds;
/// Create a copy of GameResultResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GameResultResponseModelCopyWith<GameResultResponseModel> get copyWith => _$GameResultResponseModelCopyWithImpl<GameResultResponseModel>(this as GameResultResponseModel, _$identity);

  /// Serializes this GameResultResponseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as GameResultResponseModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GameResultResponseModel&&(identical(other.winnerTeam, _this.winnerTeam) || other.winnerTeam == _this.winnerTeam)&&(identical(other.durationSeconds, _this.durationSeconds) || other.durationSeconds == _this.durationSeconds)&&(identical(other.totalArrestCount, _this.totalArrestCount) || other.totalArrestCount == _this.totalArrestCount)&&(identical(other.remainingRobberCount, _this.remainingRobberCount) || other.remainingRobberCount == _this.remainingRobberCount)&&(identical(other.policeMvp, _this.policeMvp) || other.policeMvp == _this.policeMvp)&&(identical(other.robberMvp, _this.robberMvp) || other.robberMvp == _this.robberMvp)&&const DeepCollectionEquality().equals(other.ranking, _this.ranking)&&const DeepCollectionEquality().equals(other.rounds, _this.rounds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as GameResultResponseModel;
  return Object.hash(runtimeType,_this.winnerTeam,_this.durationSeconds,_this.totalArrestCount,_this.remainingRobberCount,_this.policeMvp,_this.robberMvp,const DeepCollectionEquality().hash(_this.ranking),const DeepCollectionEquality().hash(_this.rounds));
}

@override
String toString() {
  final _this = this as GameResultResponseModel;
  return 'GameResultResponseModel(winnerTeam: ${_this.winnerTeam}, durationSeconds: ${_this.durationSeconds}, totalArrestCount: ${_this.totalArrestCount}, remainingRobberCount: ${_this.remainingRobberCount}, policeMvp: ${_this.policeMvp}, robberMvp: ${_this.robberMvp}, ranking: ${_this.ranking}, rounds: ${_this.rounds})';
}


}

/// @nodoc
abstract mixin class $GameResultResponseModelCopyWith<$Res>  {
  factory $GameResultResponseModelCopyWith(GameResultResponseModel value, $Res Function(GameResultResponseModel) _then) = _$GameResultResponseModelCopyWithImpl;
@useResult
$Res call({
 String? winnerTeam, int durationSeconds, int totalArrestCount, int remainingRobberCount, GameMvpModel? policeMvp, GameMvpModel? robberMvp, List<WantedRankModel> ranking,@JsonKey(fromJson: wantedRoundsFromJson) List<WantedRoundResultModel> rounds
});


$GameMvpModelCopyWith<$Res>? get policeMvp;$GameMvpModelCopyWith<$Res>? get robberMvp;

}
/// @nodoc
class _$GameResultResponseModelCopyWithImpl<$Res>
    implements $GameResultResponseModelCopyWith<$Res> {
  _$GameResultResponseModelCopyWithImpl(this._self, this._then);

  final GameResultResponseModel _self;
  final $Res Function(GameResultResponseModel) _then;

/// Create a copy of GameResultResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? winnerTeam = freezed,Object? durationSeconds = null,Object? totalArrestCount = null,Object? remainingRobberCount = null,Object? policeMvp = freezed,Object? robberMvp = freezed,Object? ranking = null,Object? rounds = null,}) {
  return _then(GameResultResponseModel(
winnerTeam: freezed == winnerTeam ? _self.winnerTeam : winnerTeam // ignore: cast_nullable_to_non_nullable
as String?,durationSeconds: null == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as int,totalArrestCount: null == totalArrestCount ? _self.totalArrestCount : totalArrestCount // ignore: cast_nullable_to_non_nullable
as int,remainingRobberCount: null == remainingRobberCount ? _self.remainingRobberCount : remainingRobberCount // ignore: cast_nullable_to_non_nullable
as int,policeMvp: freezed == policeMvp ? _self.policeMvp : policeMvp // ignore: cast_nullable_to_non_nullable
as GameMvpModel?,robberMvp: freezed == robberMvp ? _self.robberMvp : robberMvp // ignore: cast_nullable_to_non_nullable
as GameMvpModel?,ranking: null == ranking ? _self.ranking : ranking // ignore: cast_nullable_to_non_nullable
as List<WantedRankModel>,rounds: null == rounds ? _self.rounds : rounds // ignore: cast_nullable_to_non_nullable
as List<WantedRoundResultModel>,
  ));
}
/// Create a copy of GameResultResponseModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GameMvpModelCopyWith<$Res>? get policeMvp {
    if (_self.policeMvp == null) {
    return null;
  }

  return $GameMvpModelCopyWith<$Res>(_self.policeMvp!, (value) {
    return _then(_self.copyWith(policeMvp: value));
  });
}/// Create a copy of GameResultResponseModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GameMvpModelCopyWith<$Res>? get robberMvp {
    if (_self.robberMvp == null) {
    return null;
  }

  return $GameMvpModelCopyWith<$Res>(_self.robberMvp!, (value) {
    return _then(_self.copyWith(robberMvp: value));
  });
}
}


/// Adds pattern-matching-related methods to [GameResultResponseModel].
extension GameResultResponseModelPatterns on GameResultResponseModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GameResultResponseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GameResultResponseModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GameResultResponseModel value)  $default,){
final _that = this;
switch (_that) {
case _GameResultResponseModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GameResultResponseModel value)?  $default,){
final _that = this;
switch (_that) {
case _GameResultResponseModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? winnerTeam,  int durationSeconds,  int totalArrestCount,  int remainingRobberCount,  GameMvpModel? policeMvp,  GameMvpModel? robberMvp,  List<WantedRankModel> ranking, @JsonKey(fromJson: wantedRoundsFromJson)  List<WantedRoundResultModel> rounds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GameResultResponseModel() when $default != null:
return $default(_that.winnerTeam,_that.durationSeconds,_that.totalArrestCount,_that.remainingRobberCount,_that.policeMvp,_that.robberMvp,_that.ranking,_that.rounds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? winnerTeam,  int durationSeconds,  int totalArrestCount,  int remainingRobberCount,  GameMvpModel? policeMvp,  GameMvpModel? robberMvp,  List<WantedRankModel> ranking, @JsonKey(fromJson: wantedRoundsFromJson)  List<WantedRoundResultModel> rounds)  $default,) {final _that = this;
switch (_that) {
case _GameResultResponseModel():
return $default(_that.winnerTeam,_that.durationSeconds,_that.totalArrestCount,_that.remainingRobberCount,_that.policeMvp,_that.robberMvp,_that.ranking,_that.rounds);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? winnerTeam,  int durationSeconds,  int totalArrestCount,  int remainingRobberCount,  GameMvpModel? policeMvp,  GameMvpModel? robberMvp,  List<WantedRankModel> ranking, @JsonKey(fromJson: wantedRoundsFromJson)  List<WantedRoundResultModel> rounds)?  $default,) {final _that = this;
switch (_that) {
case _GameResultResponseModel() when $default != null:
return $default(_that.winnerTeam,_that.durationSeconds,_that.totalArrestCount,_that.remainingRobberCount,_that.policeMvp,_that.robberMvp,_that.ranking,_that.rounds);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GameResultResponseModel implements GameResultResponseModel {
  const _GameResultResponseModel({this.winnerTeam, required this.durationSeconds, required this.totalArrestCount, required this.remainingRobberCount, this.policeMvp, this.robberMvp,  List<WantedRankModel> ranking = const <WantedRankModel>[], @JsonKey(fromJson: wantedRoundsFromJson)  List<WantedRoundResultModel> rounds = const <WantedRoundResultModel>[]}): _ranking = ranking,_rounds = rounds;
  factory _GameResultResponseModel.fromJson(Map<String, dynamic> json) => _$GameResultResponseModelFromJson(json);

/// 승리 팀 ("POLICE" | "ROBBER"). 현상수배는 승리 팀이 없다
@override final  String? winnerTeam;
/// 게임 진행 시간(초)
@override final  int durationSeconds;
/// 총 체포 횟수
@override final  int totalArrestCount;
/// 남은 도둑 수
@override final  int remainingRobberCount;
/// 팀 MVP (BE #212). 팀당 1명이고, 후보가 없거나(전원 중도 퇴장)
/// 필드가 없는 구버전 서버 응답이면 null이다.
@override final  GameMvpModel? policeMvp;
@override final  GameMvpModel? robberMvp;
/// 현상수배의 순위와 판별 결과. 다른 모드는 비어 있다
 final  List<WantedRankModel> _ranking;
/// 현상수배의 순위와 판별 결과. 다른 모드는 비어 있다
@override@JsonKey() List<WantedRankModel> get ranking {
  if (_ranking is EqualUnmodifiableListView) return _ranking;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_ranking);
}

 final  List<WantedRoundResultModel> _rounds;
@override@JsonKey(fromJson: wantedRoundsFromJson) List<WantedRoundResultModel> get rounds {
  if (_rounds is EqualUnmodifiableListView) return _rounds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_rounds);
}


/// Create a copy of GameResultResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GameResultResponseModelCopyWith<_GameResultResponseModel> get copyWith => __$GameResultResponseModelCopyWithImpl<_GameResultResponseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GameResultResponseModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GameResultResponseModel&&(identical(other.winnerTeam, winnerTeam) || other.winnerTeam == winnerTeam)&&(identical(other.durationSeconds, durationSeconds) || other.durationSeconds == durationSeconds)&&(identical(other.totalArrestCount, totalArrestCount) || other.totalArrestCount == totalArrestCount)&&(identical(other.remainingRobberCount, remainingRobberCount) || other.remainingRobberCount == remainingRobberCount)&&(identical(other.policeMvp, policeMvp) || other.policeMvp == policeMvp)&&(identical(other.robberMvp, robberMvp) || other.robberMvp == robberMvp)&&const DeepCollectionEquality().equals(other.ranking, _ranking)&&const DeepCollectionEquality().equals(other.rounds, _rounds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,winnerTeam,durationSeconds,totalArrestCount,remainingRobberCount,policeMvp,robberMvp,const DeepCollectionEquality().hash(_ranking),const DeepCollectionEquality().hash(_rounds));
}

@override
String toString() {
    return 'GameResultResponseModel(winnerTeam: $winnerTeam, durationSeconds: $durationSeconds, totalArrestCount: $totalArrestCount, remainingRobberCount: $remainingRobberCount, policeMvp: $policeMvp, robberMvp: $robberMvp, ranking: $ranking, rounds: $rounds)';
}


}

/// @nodoc
abstract mixin class _$GameResultResponseModelCopyWith<$Res> implements $GameResultResponseModelCopyWith<$Res> {
  factory _$GameResultResponseModelCopyWith(_GameResultResponseModel value, $Res Function(_GameResultResponseModel) _then) = __$GameResultResponseModelCopyWithImpl;
@override @useResult
$Res call({
 String? winnerTeam, int durationSeconds, int totalArrestCount, int remainingRobberCount, GameMvpModel? policeMvp, GameMvpModel? robberMvp, List<WantedRankModel> ranking,@JsonKey(fromJson: wantedRoundsFromJson) List<WantedRoundResultModel> rounds
});


@override $GameMvpModelCopyWith<$Res>? get policeMvp;@override $GameMvpModelCopyWith<$Res>? get robberMvp;

}
/// @nodoc
class __$GameResultResponseModelCopyWithImpl<$Res>
    implements _$GameResultResponseModelCopyWith<$Res> {
  __$GameResultResponseModelCopyWithImpl(this._self, this._then);

  final _GameResultResponseModel _self;
  final $Res Function(_GameResultResponseModel) _then;

/// Create a copy of GameResultResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? winnerTeam = freezed,Object? durationSeconds = null,Object? totalArrestCount = null,Object? remainingRobberCount = null,Object? policeMvp = freezed,Object? robberMvp = freezed,Object? ranking = null,Object? rounds = null,}) {
  return _then(_GameResultResponseModel(
winnerTeam: freezed == winnerTeam ? _self.winnerTeam : winnerTeam // ignore: cast_nullable_to_non_nullable
as String?,durationSeconds: null == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as int,totalArrestCount: null == totalArrestCount ? _self.totalArrestCount : totalArrestCount // ignore: cast_nullable_to_non_nullable
as int,remainingRobberCount: null == remainingRobberCount ? _self.remainingRobberCount : remainingRobberCount // ignore: cast_nullable_to_non_nullable
as int,policeMvp: freezed == policeMvp ? _self.policeMvp : policeMvp // ignore: cast_nullable_to_non_nullable
as GameMvpModel?,robberMvp: freezed == robberMvp ? _self.robberMvp : robberMvp // ignore: cast_nullable_to_non_nullable
as GameMvpModel?,ranking: null == ranking ? _self._ranking : ranking // ignore: cast_nullable_to_non_nullable
as List<WantedRankModel>,rounds: null == rounds ? _self._rounds : rounds // ignore: cast_nullable_to_non_nullable
as List<WantedRoundResultModel>,
  ));
}

/// Create a copy of GameResultResponseModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GameMvpModelCopyWith<$Res>? get policeMvp {
    if (_self.policeMvp == null) {
    return null;
  }

  return $GameMvpModelCopyWith<$Res>(_self.policeMvp!, (value) {
    return _then(_self.copyWith(policeMvp: value));
  });
}/// Create a copy of GameResultResponseModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GameMvpModelCopyWith<$Res>? get robberMvp {
    if (_self.robberMvp == null) {
    return null;
  }

  return $GameMvpModelCopyWith<$Res>(_self.robberMvp!, (value) {
    return _then(_self.copyWith(robberMvp: value));
  });
}
}


/// @nodoc
mixin _$GameMvpModel {

 String get nickname;
/// Create a copy of GameMvpModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GameMvpModelCopyWith<GameMvpModel> get copyWith => _$GameMvpModelCopyWithImpl<GameMvpModel>(this as GameMvpModel, _$identity);

  /// Serializes this GameMvpModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as GameMvpModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GameMvpModel&&(identical(other.nickname, _this.nickname) || other.nickname == _this.nickname));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as GameMvpModel;
  return Object.hash(runtimeType,_this.nickname);
}

@override
String toString() {
  final _this = this as GameMvpModel;
  return 'GameMvpModel(nickname: ${_this.nickname})';
}


}

/// @nodoc
abstract mixin class $GameMvpModelCopyWith<$Res>  {
  factory $GameMvpModelCopyWith(GameMvpModel value, $Res Function(GameMvpModel) _then) = _$GameMvpModelCopyWithImpl;
@useResult
$Res call({
 String nickname
});




}
/// @nodoc
class _$GameMvpModelCopyWithImpl<$Res>
    implements $GameMvpModelCopyWith<$Res> {
  _$GameMvpModelCopyWithImpl(this._self, this._then);

  final GameMvpModel _self;
  final $Res Function(GameMvpModel) _then;

/// Create a copy of GameMvpModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? nickname = null,}) {
  return _then(GameMvpModel(
nickname: null == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [GameMvpModel].
extension GameMvpModelPatterns on GameMvpModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GameMvpModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GameMvpModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GameMvpModel value)  $default,){
final _that = this;
switch (_that) {
case _GameMvpModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GameMvpModel value)?  $default,){
final _that = this;
switch (_that) {
case _GameMvpModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String nickname)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GameMvpModel() when $default != null:
return $default(_that.nickname);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String nickname)  $default,) {final _that = this;
switch (_that) {
case _GameMvpModel():
return $default(_that.nickname);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String nickname)?  $default,) {final _that = this;
switch (_that) {
case _GameMvpModel() when $default != null:
return $default(_that.nickname);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GameMvpModel implements GameMvpModel {
  const _GameMvpModel({required this.nickname});
  factory _GameMvpModel.fromJson(Map<String, dynamic> json) => _$GameMvpModelFromJson(json);

@override final  String nickname;

/// Create a copy of GameMvpModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GameMvpModelCopyWith<_GameMvpModel> get copyWith => __$GameMvpModelCopyWithImpl<_GameMvpModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GameMvpModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GameMvpModel&&(identical(other.nickname, nickname) || other.nickname == nickname));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,nickname);
}

@override
String toString() {
    return 'GameMvpModel(nickname: $nickname)';
}


}

/// @nodoc
abstract mixin class _$GameMvpModelCopyWith<$Res> implements $GameMvpModelCopyWith<$Res> {
  factory _$GameMvpModelCopyWith(_GameMvpModel value, $Res Function(_GameMvpModel) _then) = __$GameMvpModelCopyWithImpl;
@override @useResult
$Res call({
 String nickname
});




}
/// @nodoc
class __$GameMvpModelCopyWithImpl<$Res>
    implements _$GameMvpModelCopyWith<$Res> {
  __$GameMvpModelCopyWithImpl(this._self, this._then);

  final _GameMvpModel _self;
  final $Res Function(_GameMvpModel) _then;

/// Create a copy of GameMvpModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? nickname = null,}) {
  return _then(_GameMvpModel(
nickname: null == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
