// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'wanted_result_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WantedResultModel implements DiagnosticableTreeMixin {

 List<WantedRankModel> get ranking;@JsonKey(fromJson: wantedRoundsFromJson) List<WantedRoundResultModel> get rounds;
/// Create a copy of WantedResultModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WantedResultModelCopyWith<WantedResultModel> get copyWith => _$WantedResultModelCopyWithImpl<WantedResultModel>(this as WantedResultModel, _$identity);

  /// Serializes this WantedResultModel to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as WantedResultModel;
  properties
    ..add(DiagnosticsProperty('type', 'WantedResultModel'))
    ..add(DiagnosticsProperty('ranking', _this.ranking))..add(DiagnosticsProperty('rounds', _this.rounds));
}

@override
bool operator ==(Object other) {
  final _this = this as WantedResultModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WantedResultModel&&const DeepCollectionEquality().equals(other.ranking, _this.ranking)&&const DeepCollectionEquality().equals(other.rounds, _this.rounds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WantedResultModel;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.ranking),const DeepCollectionEquality().hash(_this.rounds));
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as WantedResultModel;
  return 'WantedResultModel(ranking: ${_this.ranking}, rounds: ${_this.rounds})';
}


}

/// @nodoc
abstract mixin class $WantedResultModelCopyWith<$Res>  {
  factory $WantedResultModelCopyWith(WantedResultModel value, $Res Function(WantedResultModel) _then) = _$WantedResultModelCopyWithImpl;
@useResult
$Res call({
 List<WantedRankModel> ranking,@JsonKey(fromJson: wantedRoundsFromJson) List<WantedRoundResultModel> rounds
});




}
/// @nodoc
class _$WantedResultModelCopyWithImpl<$Res>
    implements $WantedResultModelCopyWith<$Res> {
  _$WantedResultModelCopyWithImpl(this._self, this._then);

  final WantedResultModel _self;
  final $Res Function(WantedResultModel) _then;

/// Create a copy of WantedResultModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? ranking = null,Object? rounds = null,}) {
  return _then(WantedResultModel(
ranking: null == ranking ? _self.ranking : ranking // ignore: cast_nullable_to_non_nullable
as List<WantedRankModel>,rounds: null == rounds ? _self.rounds : rounds // ignore: cast_nullable_to_non_nullable
as List<WantedRoundResultModel>,
  ));
}

}


/// Adds pattern-matching-related methods to [WantedResultModel].
extension WantedResultModelPatterns on WantedResultModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WantedResultModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WantedResultModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WantedResultModel value)  $default,){
final _that = this;
switch (_that) {
case _WantedResultModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WantedResultModel value)?  $default,){
final _that = this;
switch (_that) {
case _WantedResultModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<WantedRankModel> ranking, @JsonKey(fromJson: wantedRoundsFromJson)  List<WantedRoundResultModel> rounds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WantedResultModel() when $default != null:
return $default(_that.ranking,_that.rounds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<WantedRankModel> ranking, @JsonKey(fromJson: wantedRoundsFromJson)  List<WantedRoundResultModel> rounds)  $default,) {final _that = this;
switch (_that) {
case _WantedResultModel():
return $default(_that.ranking,_that.rounds);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<WantedRankModel> ranking, @JsonKey(fromJson: wantedRoundsFromJson)  List<WantedRoundResultModel> rounds)?  $default,) {final _that = this;
switch (_that) {
case _WantedResultModel() when $default != null:
return $default(_that.ranking,_that.rounds);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WantedResultModel with DiagnosticableTreeMixin implements WantedResultModel {
  const _WantedResultModel({ List<WantedRankModel> ranking = const <WantedRankModel>[], @JsonKey(fromJson: wantedRoundsFromJson)  List<WantedRoundResultModel> rounds = const <WantedRoundResultModel>[]}): _ranking = ranking,_rounds = rounds;
  factory _WantedResultModel.fromJson(Map<String, dynamic> json) => _$WantedResultModelFromJson(json);

 final  List<WantedRankModel> _ranking;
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


/// Create a copy of WantedResultModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WantedResultModelCopyWith<_WantedResultModel> get copyWith => __$WantedResultModelCopyWithImpl<_WantedResultModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WantedResultModelToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'WantedResultModel'))
    ..add(DiagnosticsProperty('ranking', ranking))..add(DiagnosticsProperty('rounds', rounds));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WantedResultModel&&const DeepCollectionEquality().equals(other.ranking, _ranking)&&const DeepCollectionEquality().equals(other.rounds, _rounds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_ranking),const DeepCollectionEquality().hash(_rounds));
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'WantedResultModel(ranking: $ranking, rounds: $rounds)';
}


}

/// @nodoc
abstract mixin class _$WantedResultModelCopyWith<$Res> implements $WantedResultModelCopyWith<$Res> {
  factory _$WantedResultModelCopyWith(_WantedResultModel value, $Res Function(_WantedResultModel) _then) = __$WantedResultModelCopyWithImpl;
@override @useResult
$Res call({
 List<WantedRankModel> ranking,@JsonKey(fromJson: wantedRoundsFromJson) List<WantedRoundResultModel> rounds
});




}
/// @nodoc
class __$WantedResultModelCopyWithImpl<$Res>
    implements _$WantedResultModelCopyWith<$Res> {
  __$WantedResultModelCopyWithImpl(this._self, this._then);

  final _WantedResultModel _self;
  final $Res Function(_WantedResultModel) _then;

/// Create a copy of WantedResultModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? ranking = null,Object? rounds = null,}) {
  return _then(_WantedResultModel(
ranking: null == ranking ? _self._ranking : ranking // ignore: cast_nullable_to_non_nullable
as List<WantedRankModel>,rounds: null == rounds ? _self._rounds : rounds // ignore: cast_nullable_to_non_nullable
as List<WantedRoundResultModel>,
  ));
}


}


/// @nodoc
mixin _$WantedRankModel implements DiagnosticableTreeMixin {

 int get participantId; String get nickname; int get score; int get rank;
/// Create a copy of WantedRankModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WantedRankModelCopyWith<WantedRankModel> get copyWith => _$WantedRankModelCopyWithImpl<WantedRankModel>(this as WantedRankModel, _$identity);

  /// Serializes this WantedRankModel to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as WantedRankModel;
  properties
    ..add(DiagnosticsProperty('type', 'WantedRankModel'))
    ..add(DiagnosticsProperty('participantId', _this.participantId))..add(DiagnosticsProperty('nickname', _this.nickname))..add(DiagnosticsProperty('score', _this.score))..add(DiagnosticsProperty('rank', _this.rank));
}

@override
bool operator ==(Object other) {
  final _this = this as WantedRankModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WantedRankModel&&(identical(other.participantId, _this.participantId) || other.participantId == _this.participantId)&&(identical(other.nickname, _this.nickname) || other.nickname == _this.nickname)&&(identical(other.score, _this.score) || other.score == _this.score)&&(identical(other.rank, _this.rank) || other.rank == _this.rank));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WantedRankModel;
  return Object.hash(runtimeType,_this.participantId,_this.nickname,_this.score,_this.rank);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as WantedRankModel;
  return 'WantedRankModel(participantId: ${_this.participantId}, nickname: ${_this.nickname}, score: ${_this.score}, rank: ${_this.rank})';
}


}

/// @nodoc
abstract mixin class $WantedRankModelCopyWith<$Res>  {
  factory $WantedRankModelCopyWith(WantedRankModel value, $Res Function(WantedRankModel) _then) = _$WantedRankModelCopyWithImpl;
@useResult
$Res call({
 int participantId, String nickname, int score, int rank
});




}
/// @nodoc
class _$WantedRankModelCopyWithImpl<$Res>
    implements $WantedRankModelCopyWith<$Res> {
  _$WantedRankModelCopyWithImpl(this._self, this._then);

  final WantedRankModel _self;
  final $Res Function(WantedRankModel) _then;

/// Create a copy of WantedRankModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? participantId = null,Object? nickname = null,Object? score = null,Object? rank = null,}) {
  return _then(WantedRankModel(
participantId: null == participantId ? _self.participantId : participantId // ignore: cast_nullable_to_non_nullable
as int,nickname: null == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String,score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as int,rank: null == rank ? _self.rank : rank // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [WantedRankModel].
extension WantedRankModelPatterns on WantedRankModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WantedRankModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WantedRankModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WantedRankModel value)  $default,){
final _that = this;
switch (_that) {
case _WantedRankModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WantedRankModel value)?  $default,){
final _that = this;
switch (_that) {
case _WantedRankModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int participantId,  String nickname,  int score,  int rank)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WantedRankModel() when $default != null:
return $default(_that.participantId,_that.nickname,_that.score,_that.rank);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int participantId,  String nickname,  int score,  int rank)  $default,) {final _that = this;
switch (_that) {
case _WantedRankModel():
return $default(_that.participantId,_that.nickname,_that.score,_that.rank);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int participantId,  String nickname,  int score,  int rank)?  $default,) {final _that = this;
switch (_that) {
case _WantedRankModel() when $default != null:
return $default(_that.participantId,_that.nickname,_that.score,_that.rank);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WantedRankModel with DiagnosticableTreeMixin implements WantedRankModel {
  const _WantedRankModel({required this.participantId, this.nickname = '', this.score = 0, required this.rank});
  factory _WantedRankModel.fromJson(Map<String, dynamic> json) => _$WantedRankModelFromJson(json);

@override final  int participantId;
@override@JsonKey() final  String nickname;
@override@JsonKey() final  int score;
@override final  int rank;

/// Create a copy of WantedRankModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WantedRankModelCopyWith<_WantedRankModel> get copyWith => __$WantedRankModelCopyWithImpl<_WantedRankModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WantedRankModelToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'WantedRankModel'))
    ..add(DiagnosticsProperty('participantId', participantId))..add(DiagnosticsProperty('nickname', nickname))..add(DiagnosticsProperty('score', score))..add(DiagnosticsProperty('rank', rank));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WantedRankModel&&(identical(other.participantId, participantId) || other.participantId == participantId)&&(identical(other.nickname, nickname) || other.nickname == nickname)&&(identical(other.score, score) || other.score == score)&&(identical(other.rank, rank) || other.rank == rank));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,participantId,nickname,score,rank);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'WantedRankModel(participantId: $participantId, nickname: $nickname, score: $score, rank: $rank)';
}


}

/// @nodoc
abstract mixin class _$WantedRankModelCopyWith<$Res> implements $WantedRankModelCopyWith<$Res> {
  factory _$WantedRankModelCopyWith(_WantedRankModel value, $Res Function(_WantedRankModel) _then) = __$WantedRankModelCopyWithImpl;
@override @useResult
$Res call({
 int participantId, String nickname, int score, int rank
});




}
/// @nodoc
class __$WantedRankModelCopyWithImpl<$Res>
    implements _$WantedRankModelCopyWith<$Res> {
  __$WantedRankModelCopyWithImpl(this._self, this._then);

  final _WantedRankModel _self;
  final $Res Function(_WantedRankModel) _then;

/// Create a copy of WantedRankModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? participantId = null,Object? nickname = null,Object? score = null,Object? rank = null,}) {
  return _then(_WantedRankModel(
participantId: null == participantId ? _self.participantId : participantId // ignore: cast_nullable_to_non_nullable
as int,nickname: null == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String,score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as int,rank: null == rank ? _self.rank : rank // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$WantedRoundResultModel implements DiagnosticableTreeMixin {

 int get roundNumber; int get wantedParticipantId; String get wantedNickname;/// 현상금을 가져간 사람. 버틴 수배범이면 수배범 자신, 아무도 못 받았으면 null
 int? get winnerParticipantId; String? get winnerNickname; String get reason; int get bounty;
/// Create a copy of WantedRoundResultModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WantedRoundResultModelCopyWith<WantedRoundResultModel> get copyWith => _$WantedRoundResultModelCopyWithImpl<WantedRoundResultModel>(this as WantedRoundResultModel, _$identity);

  /// Serializes this WantedRoundResultModel to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as WantedRoundResultModel;
  properties
    ..add(DiagnosticsProperty('type', 'WantedRoundResultModel'))
    ..add(DiagnosticsProperty('roundNumber', _this.roundNumber))..add(DiagnosticsProperty('wantedParticipantId', _this.wantedParticipantId))..add(DiagnosticsProperty('wantedNickname', _this.wantedNickname))..add(DiagnosticsProperty('winnerParticipantId', _this.winnerParticipantId))..add(DiagnosticsProperty('winnerNickname', _this.winnerNickname))..add(DiagnosticsProperty('reason', _this.reason))..add(DiagnosticsProperty('bounty', _this.bounty));
}

@override
bool operator ==(Object other) {
  final _this = this as WantedRoundResultModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WantedRoundResultModel&&(identical(other.roundNumber, _this.roundNumber) || other.roundNumber == _this.roundNumber)&&(identical(other.wantedParticipantId, _this.wantedParticipantId) || other.wantedParticipantId == _this.wantedParticipantId)&&(identical(other.wantedNickname, _this.wantedNickname) || other.wantedNickname == _this.wantedNickname)&&(identical(other.winnerParticipantId, _this.winnerParticipantId) || other.winnerParticipantId == _this.winnerParticipantId)&&(identical(other.winnerNickname, _this.winnerNickname) || other.winnerNickname == _this.winnerNickname)&&(identical(other.reason, _this.reason) || other.reason == _this.reason)&&(identical(other.bounty, _this.bounty) || other.bounty == _this.bounty));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WantedRoundResultModel;
  return Object.hash(runtimeType,_this.roundNumber,_this.wantedParticipantId,_this.wantedNickname,_this.winnerParticipantId,_this.winnerNickname,_this.reason,_this.bounty);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as WantedRoundResultModel;
  return 'WantedRoundResultModel(roundNumber: ${_this.roundNumber}, wantedParticipantId: ${_this.wantedParticipantId}, wantedNickname: ${_this.wantedNickname}, winnerParticipantId: ${_this.winnerParticipantId}, winnerNickname: ${_this.winnerNickname}, reason: ${_this.reason}, bounty: ${_this.bounty})';
}


}

/// @nodoc
abstract mixin class $WantedRoundResultModelCopyWith<$Res>  {
  factory $WantedRoundResultModelCopyWith(WantedRoundResultModel value, $Res Function(WantedRoundResultModel) _then) = _$WantedRoundResultModelCopyWithImpl;
@useResult
$Res call({
 int roundNumber, int wantedParticipantId, String wantedNickname, int? winnerParticipantId, String? winnerNickname, String reason, int bounty
});




}
/// @nodoc
class _$WantedRoundResultModelCopyWithImpl<$Res>
    implements $WantedRoundResultModelCopyWith<$Res> {
  _$WantedRoundResultModelCopyWithImpl(this._self, this._then);

  final WantedRoundResultModel _self;
  final $Res Function(WantedRoundResultModel) _then;

/// Create a copy of WantedRoundResultModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? roundNumber = null,Object? wantedParticipantId = null,Object? wantedNickname = null,Object? winnerParticipantId = freezed,Object? winnerNickname = freezed,Object? reason = null,Object? bounty = null,}) {
  return _then(WantedRoundResultModel(
roundNumber: null == roundNumber ? _self.roundNumber : roundNumber // ignore: cast_nullable_to_non_nullable
as int,wantedParticipantId: null == wantedParticipantId ? _self.wantedParticipantId : wantedParticipantId // ignore: cast_nullable_to_non_nullable
as int,wantedNickname: null == wantedNickname ? _self.wantedNickname : wantedNickname // ignore: cast_nullable_to_non_nullable
as String,winnerParticipantId: freezed == winnerParticipantId ? _self.winnerParticipantId : winnerParticipantId // ignore: cast_nullable_to_non_nullable
as int?,winnerNickname: freezed == winnerNickname ? _self.winnerNickname : winnerNickname // ignore: cast_nullable_to_non_nullable
as String?,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,bounty: null == bounty ? _self.bounty : bounty // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [WantedRoundResultModel].
extension WantedRoundResultModelPatterns on WantedRoundResultModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WantedRoundResultModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WantedRoundResultModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WantedRoundResultModel value)  $default,){
final _that = this;
switch (_that) {
case _WantedRoundResultModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WantedRoundResultModel value)?  $default,){
final _that = this;
switch (_that) {
case _WantedRoundResultModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int roundNumber,  int wantedParticipantId,  String wantedNickname,  int? winnerParticipantId,  String? winnerNickname,  String reason,  int bounty)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WantedRoundResultModel() when $default != null:
return $default(_that.roundNumber,_that.wantedParticipantId,_that.wantedNickname,_that.winnerParticipantId,_that.winnerNickname,_that.reason,_that.bounty);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int roundNumber,  int wantedParticipantId,  String wantedNickname,  int? winnerParticipantId,  String? winnerNickname,  String reason,  int bounty)  $default,) {final _that = this;
switch (_that) {
case _WantedRoundResultModel():
return $default(_that.roundNumber,_that.wantedParticipantId,_that.wantedNickname,_that.winnerParticipantId,_that.winnerNickname,_that.reason,_that.bounty);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int roundNumber,  int wantedParticipantId,  String wantedNickname,  int? winnerParticipantId,  String? winnerNickname,  String reason,  int bounty)?  $default,) {final _that = this;
switch (_that) {
case _WantedRoundResultModel() when $default != null:
return $default(_that.roundNumber,_that.wantedParticipantId,_that.wantedNickname,_that.winnerParticipantId,_that.winnerNickname,_that.reason,_that.bounty);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WantedRoundResultModel with DiagnosticableTreeMixin implements WantedRoundResultModel {
  const _WantedRoundResultModel({required this.roundNumber, required this.wantedParticipantId, this.wantedNickname = '', this.winnerParticipantId, this.winnerNickname, this.reason = '', this.bounty = 0});
  factory _WantedRoundResultModel.fromJson(Map<String, dynamic> json) => _$WantedRoundResultModelFromJson(json);

@override final  int roundNumber;
@override final  int wantedParticipantId;
@override@JsonKey() final  String wantedNickname;
/// 현상금을 가져간 사람. 버틴 수배범이면 수배범 자신, 아무도 못 받았으면 null
@override final  int? winnerParticipantId;
@override final  String? winnerNickname;
@override@JsonKey() final  String reason;
@override@JsonKey() final  int bounty;

/// Create a copy of WantedRoundResultModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WantedRoundResultModelCopyWith<_WantedRoundResultModel> get copyWith => __$WantedRoundResultModelCopyWithImpl<_WantedRoundResultModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WantedRoundResultModelToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'WantedRoundResultModel'))
    ..add(DiagnosticsProperty('roundNumber', roundNumber))..add(DiagnosticsProperty('wantedParticipantId', wantedParticipantId))..add(DiagnosticsProperty('wantedNickname', wantedNickname))..add(DiagnosticsProperty('winnerParticipantId', winnerParticipantId))..add(DiagnosticsProperty('winnerNickname', winnerNickname))..add(DiagnosticsProperty('reason', reason))..add(DiagnosticsProperty('bounty', bounty));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WantedRoundResultModel&&(identical(other.roundNumber, roundNumber) || other.roundNumber == roundNumber)&&(identical(other.wantedParticipantId, wantedParticipantId) || other.wantedParticipantId == wantedParticipantId)&&(identical(other.wantedNickname, wantedNickname) || other.wantedNickname == wantedNickname)&&(identical(other.winnerParticipantId, winnerParticipantId) || other.winnerParticipantId == winnerParticipantId)&&(identical(other.winnerNickname, winnerNickname) || other.winnerNickname == winnerNickname)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.bounty, bounty) || other.bounty == bounty));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,roundNumber,wantedParticipantId,wantedNickname,winnerParticipantId,winnerNickname,reason,bounty);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'WantedRoundResultModel(roundNumber: $roundNumber, wantedParticipantId: $wantedParticipantId, wantedNickname: $wantedNickname, winnerParticipantId: $winnerParticipantId, winnerNickname: $winnerNickname, reason: $reason, bounty: $bounty)';
}


}

/// @nodoc
abstract mixin class _$WantedRoundResultModelCopyWith<$Res> implements $WantedRoundResultModelCopyWith<$Res> {
  factory _$WantedRoundResultModelCopyWith(_WantedRoundResultModel value, $Res Function(_WantedRoundResultModel) _then) = __$WantedRoundResultModelCopyWithImpl;
@override @useResult
$Res call({
 int roundNumber, int wantedParticipantId, String wantedNickname, int? winnerParticipantId, String? winnerNickname, String reason, int bounty
});




}
/// @nodoc
class __$WantedRoundResultModelCopyWithImpl<$Res>
    implements _$WantedRoundResultModelCopyWith<$Res> {
  __$WantedRoundResultModelCopyWithImpl(this._self, this._then);

  final _WantedRoundResultModel _self;
  final $Res Function(_WantedRoundResultModel) _then;

/// Create a copy of WantedRoundResultModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? roundNumber = null,Object? wantedParticipantId = null,Object? wantedNickname = null,Object? winnerParticipantId = freezed,Object? winnerNickname = freezed,Object? reason = null,Object? bounty = null,}) {
  return _then(_WantedRoundResultModel(
roundNumber: null == roundNumber ? _self.roundNumber : roundNumber // ignore: cast_nullable_to_non_nullable
as int,wantedParticipantId: null == wantedParticipantId ? _self.wantedParticipantId : wantedParticipantId // ignore: cast_nullable_to_non_nullable
as int,wantedNickname: null == wantedNickname ? _self.wantedNickname : wantedNickname // ignore: cast_nullable_to_non_nullable
as String,winnerParticipantId: freezed == winnerParticipantId ? _self.winnerParticipantId : winnerParticipantId // ignore: cast_nullable_to_non_nullable
as int?,winnerNickname: freezed == winnerNickname ? _self.winnerNickname : winnerNickname // ignore: cast_nullable_to_non_nullable
as String?,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,bounty: null == bounty ? _self.bounty : bounty // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
