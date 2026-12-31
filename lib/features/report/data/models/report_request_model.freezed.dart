// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'report_request_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ReportRequestModel {

 int get gameId; int get reportedParticipantId; String get messageContent; String get reportType; String? get etcReason;
/// Create a copy of ReportRequestModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReportRequestModelCopyWith<ReportRequestModel> get copyWith => _$ReportRequestModelCopyWithImpl<ReportRequestModel>(this as ReportRequestModel, _$identity);

  /// Serializes this ReportRequestModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ReportRequestModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReportRequestModel&&(identical(other.gameId, _this.gameId) || other.gameId == _this.gameId)&&(identical(other.reportedParticipantId, _this.reportedParticipantId) || other.reportedParticipantId == _this.reportedParticipantId)&&(identical(other.messageContent, _this.messageContent) || other.messageContent == _this.messageContent)&&(identical(other.reportType, _this.reportType) || other.reportType == _this.reportType)&&(identical(other.etcReason, _this.etcReason) || other.etcReason == _this.etcReason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ReportRequestModel;
  return Object.hash(runtimeType,_this.gameId,_this.reportedParticipantId,_this.messageContent,_this.reportType,_this.etcReason);
}

@override
String toString() {
  final _this = this as ReportRequestModel;
  return 'ReportRequestModel(gameId: ${_this.gameId}, reportedParticipantId: ${_this.reportedParticipantId}, messageContent: ${_this.messageContent}, reportType: ${_this.reportType}, etcReason: ${_this.etcReason})';
}


}

/// @nodoc
abstract mixin class $ReportRequestModelCopyWith<$Res>  {
  factory $ReportRequestModelCopyWith(ReportRequestModel value, $Res Function(ReportRequestModel) _then) = _$ReportRequestModelCopyWithImpl;
@useResult
$Res call({
 int gameId, int reportedParticipantId, String messageContent, String reportType, String? etcReason
});




}
/// @nodoc
class _$ReportRequestModelCopyWithImpl<$Res>
    implements $ReportRequestModelCopyWith<$Res> {
  _$ReportRequestModelCopyWithImpl(this._self, this._then);

  final ReportRequestModel _self;
  final $Res Function(ReportRequestModel) _then;

/// Create a copy of ReportRequestModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? gameId = null,Object? reportedParticipantId = null,Object? messageContent = null,Object? reportType = null,Object? etcReason = freezed,}) {
  return _then(ReportRequestModel(
gameId: null == gameId ? _self.gameId : gameId // ignore: cast_nullable_to_non_nullable
as int,reportedParticipantId: null == reportedParticipantId ? _self.reportedParticipantId : reportedParticipantId // ignore: cast_nullable_to_non_nullable
as int,messageContent: null == messageContent ? _self.messageContent : messageContent // ignore: cast_nullable_to_non_nullable
as String,reportType: null == reportType ? _self.reportType : reportType // ignore: cast_nullable_to_non_nullable
as String,etcReason: freezed == etcReason ? _self.etcReason : etcReason // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ReportRequestModel].
extension ReportRequestModelPatterns on ReportRequestModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReportRequestModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReportRequestModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReportRequestModel value)  $default,){
final _that = this;
switch (_that) {
case _ReportRequestModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReportRequestModel value)?  $default,){
final _that = this;
switch (_that) {
case _ReportRequestModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int gameId,  int reportedParticipantId,  String messageContent,  String reportType,  String? etcReason)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReportRequestModel() when $default != null:
return $default(_that.gameId,_that.reportedParticipantId,_that.messageContent,_that.reportType,_that.etcReason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int gameId,  int reportedParticipantId,  String messageContent,  String reportType,  String? etcReason)  $default,) {final _that = this;
switch (_that) {
case _ReportRequestModel():
return $default(_that.gameId,_that.reportedParticipantId,_that.messageContent,_that.reportType,_that.etcReason);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int gameId,  int reportedParticipantId,  String messageContent,  String reportType,  String? etcReason)?  $default,) {final _that = this;
switch (_that) {
case _ReportRequestModel() when $default != null:
return $default(_that.gameId,_that.reportedParticipantId,_that.messageContent,_that.reportType,_that.etcReason);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReportRequestModel implements ReportRequestModel {
  const _ReportRequestModel({required this.gameId, required this.reportedParticipantId, required this.messageContent, required this.reportType, this.etcReason});
  factory _ReportRequestModel.fromJson(Map<String, dynamic> json) => _$ReportRequestModelFromJson(json);

@override final  int gameId;
@override final  int reportedParticipantId;
@override final  String messageContent;
@override final  String reportType;
@override final  String? etcReason;

/// Create a copy of ReportRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReportRequestModelCopyWith<_ReportRequestModel> get copyWith => __$ReportRequestModelCopyWithImpl<_ReportRequestModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReportRequestModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReportRequestModel&&(identical(other.gameId, gameId) || other.gameId == gameId)&&(identical(other.reportedParticipantId, reportedParticipantId) || other.reportedParticipantId == reportedParticipantId)&&(identical(other.messageContent, messageContent) || other.messageContent == messageContent)&&(identical(other.reportType, reportType) || other.reportType == reportType)&&(identical(other.etcReason, etcReason) || other.etcReason == etcReason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,gameId,reportedParticipantId,messageContent,reportType,etcReason);
}

@override
String toString() {
    return 'ReportRequestModel(gameId: $gameId, reportedParticipantId: $reportedParticipantId, messageContent: $messageContent, reportType: $reportType, etcReason: $etcReason)';
}


}

/// @nodoc
abstract mixin class _$ReportRequestModelCopyWith<$Res> implements $ReportRequestModelCopyWith<$Res> {
  factory _$ReportRequestModelCopyWith(_ReportRequestModel value, $Res Function(_ReportRequestModel) _then) = __$ReportRequestModelCopyWithImpl;
@override @useResult
$Res call({
 int gameId, int reportedParticipantId, String messageContent, String reportType, String? etcReason
});




}
/// @nodoc
class __$ReportRequestModelCopyWithImpl<$Res>
    implements _$ReportRequestModelCopyWith<$Res> {
  __$ReportRequestModelCopyWithImpl(this._self, this._then);

  final _ReportRequestModel _self;
  final $Res Function(_ReportRequestModel) _then;

/// Create a copy of ReportRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? gameId = null,Object? reportedParticipantId = null,Object? messageContent = null,Object? reportType = null,Object? etcReason = freezed,}) {
  return _then(_ReportRequestModel(
gameId: null == gameId ? _self.gameId : gameId // ignore: cast_nullable_to_non_nullable
as int,reportedParticipantId: null == reportedParticipantId ? _self.reportedParticipantId : reportedParticipantId // ignore: cast_nullable_to_non_nullable
as int,messageContent: null == messageContent ? _self.messageContent : messageContent // ignore: cast_nullable_to_non_nullable
as String,reportType: null == reportType ? _self.reportType : reportType // ignore: cast_nullable_to_non_nullable
as String,etcReason: freezed == etcReason ? _self.etcReason : etcReason // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$CommunityPostReportRequestModel {

 int get postId; String get reportType; String? get etcReason;
/// Create a copy of CommunityPostReportRequestModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommunityPostReportRequestModelCopyWith<CommunityPostReportRequestModel> get copyWith => _$CommunityPostReportRequestModelCopyWithImpl<CommunityPostReportRequestModel>(this as CommunityPostReportRequestModel, _$identity);

  /// Serializes this CommunityPostReportRequestModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CommunityPostReportRequestModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CommunityPostReportRequestModel&&(identical(other.postId, _this.postId) || other.postId == _this.postId)&&(identical(other.reportType, _this.reportType) || other.reportType == _this.reportType)&&(identical(other.etcReason, _this.etcReason) || other.etcReason == _this.etcReason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CommunityPostReportRequestModel;
  return Object.hash(runtimeType,_this.postId,_this.reportType,_this.etcReason);
}

@override
String toString() {
  final _this = this as CommunityPostReportRequestModel;
  return 'CommunityPostReportRequestModel(postId: ${_this.postId}, reportType: ${_this.reportType}, etcReason: ${_this.etcReason})';
}


}

/// @nodoc
abstract mixin class $CommunityPostReportRequestModelCopyWith<$Res>  {
  factory $CommunityPostReportRequestModelCopyWith(CommunityPostReportRequestModel value, $Res Function(CommunityPostReportRequestModel) _then) = _$CommunityPostReportRequestModelCopyWithImpl;
@useResult
$Res call({
 int postId, String reportType, String? etcReason
});




}
/// @nodoc
class _$CommunityPostReportRequestModelCopyWithImpl<$Res>
    implements $CommunityPostReportRequestModelCopyWith<$Res> {
  _$CommunityPostReportRequestModelCopyWithImpl(this._self, this._then);

  final CommunityPostReportRequestModel _self;
  final $Res Function(CommunityPostReportRequestModel) _then;

/// Create a copy of CommunityPostReportRequestModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? postId = null,Object? reportType = null,Object? etcReason = freezed,}) {
  return _then(CommunityPostReportRequestModel(
postId: null == postId ? _self.postId : postId // ignore: cast_nullable_to_non_nullable
as int,reportType: null == reportType ? _self.reportType : reportType // ignore: cast_nullable_to_non_nullable
as String,etcReason: freezed == etcReason ? _self.etcReason : etcReason // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CommunityPostReportRequestModel].
extension CommunityPostReportRequestModelPatterns on CommunityPostReportRequestModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CommunityPostReportRequestModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CommunityPostReportRequestModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CommunityPostReportRequestModel value)  $default,){
final _that = this;
switch (_that) {
case _CommunityPostReportRequestModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CommunityPostReportRequestModel value)?  $default,){
final _that = this;
switch (_that) {
case _CommunityPostReportRequestModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int postId,  String reportType,  String? etcReason)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CommunityPostReportRequestModel() when $default != null:
return $default(_that.postId,_that.reportType,_that.etcReason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int postId,  String reportType,  String? etcReason)  $default,) {final _that = this;
switch (_that) {
case _CommunityPostReportRequestModel():
return $default(_that.postId,_that.reportType,_that.etcReason);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int postId,  String reportType,  String? etcReason)?  $default,) {final _that = this;
switch (_that) {
case _CommunityPostReportRequestModel() when $default != null:
return $default(_that.postId,_that.reportType,_that.etcReason);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CommunityPostReportRequestModel implements CommunityPostReportRequestModel {
  const _CommunityPostReportRequestModel({required this.postId, required this.reportType, this.etcReason});
  factory _CommunityPostReportRequestModel.fromJson(Map<String, dynamic> json) => _$CommunityPostReportRequestModelFromJson(json);

@override final  int postId;
@override final  String reportType;
@override final  String? etcReason;

/// Create a copy of CommunityPostReportRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CommunityPostReportRequestModelCopyWith<_CommunityPostReportRequestModel> get copyWith => __$CommunityPostReportRequestModelCopyWithImpl<_CommunityPostReportRequestModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CommunityPostReportRequestModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CommunityPostReportRequestModel&&(identical(other.postId, postId) || other.postId == postId)&&(identical(other.reportType, reportType) || other.reportType == reportType)&&(identical(other.etcReason, etcReason) || other.etcReason == etcReason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,postId,reportType,etcReason);
}

@override
String toString() {
    return 'CommunityPostReportRequestModel(postId: $postId, reportType: $reportType, etcReason: $etcReason)';
}


}

/// @nodoc
abstract mixin class _$CommunityPostReportRequestModelCopyWith<$Res> implements $CommunityPostReportRequestModelCopyWith<$Res> {
  factory _$CommunityPostReportRequestModelCopyWith(_CommunityPostReportRequestModel value, $Res Function(_CommunityPostReportRequestModel) _then) = __$CommunityPostReportRequestModelCopyWithImpl;
@override @useResult
$Res call({
 int postId, String reportType, String? etcReason
});




}
/// @nodoc
class __$CommunityPostReportRequestModelCopyWithImpl<$Res>
    implements _$CommunityPostReportRequestModelCopyWith<$Res> {
  __$CommunityPostReportRequestModelCopyWithImpl(this._self, this._then);

  final _CommunityPostReportRequestModel _self;
  final $Res Function(_CommunityPostReportRequestModel) _then;

/// Create a copy of CommunityPostReportRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? postId = null,Object? reportType = null,Object? etcReason = freezed,}) {
  return _then(_CommunityPostReportRequestModel(
postId: null == postId ? _self.postId : postId // ignore: cast_nullable_to_non_nullable
as int,reportType: null == reportType ? _self.reportType : reportType // ignore: cast_nullable_to_non_nullable
as String,etcReason: freezed == etcReason ? _self.etcReason : etcReason // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$CommunityCommentReportRequestModel {

 int get commentId; String get reportType; String? get etcReason;
/// Create a copy of CommunityCommentReportRequestModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommunityCommentReportRequestModelCopyWith<CommunityCommentReportRequestModel> get copyWith => _$CommunityCommentReportRequestModelCopyWithImpl<CommunityCommentReportRequestModel>(this as CommunityCommentReportRequestModel, _$identity);

  /// Serializes this CommunityCommentReportRequestModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CommunityCommentReportRequestModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CommunityCommentReportRequestModel&&(identical(other.commentId, _this.commentId) || other.commentId == _this.commentId)&&(identical(other.reportType, _this.reportType) || other.reportType == _this.reportType)&&(identical(other.etcReason, _this.etcReason) || other.etcReason == _this.etcReason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CommunityCommentReportRequestModel;
  return Object.hash(runtimeType,_this.commentId,_this.reportType,_this.etcReason);
}

@override
String toString() {
  final _this = this as CommunityCommentReportRequestModel;
  return 'CommunityCommentReportRequestModel(commentId: ${_this.commentId}, reportType: ${_this.reportType}, etcReason: ${_this.etcReason})';
}


}

/// @nodoc
abstract mixin class $CommunityCommentReportRequestModelCopyWith<$Res>  {
  factory $CommunityCommentReportRequestModelCopyWith(CommunityCommentReportRequestModel value, $Res Function(CommunityCommentReportRequestModel) _then) = _$CommunityCommentReportRequestModelCopyWithImpl;
@useResult
$Res call({
 int commentId, String reportType, String? etcReason
});




}
/// @nodoc
class _$CommunityCommentReportRequestModelCopyWithImpl<$Res>
    implements $CommunityCommentReportRequestModelCopyWith<$Res> {
  _$CommunityCommentReportRequestModelCopyWithImpl(this._self, this._then);

  final CommunityCommentReportRequestModel _self;
  final $Res Function(CommunityCommentReportRequestModel) _then;

/// Create a copy of CommunityCommentReportRequestModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? commentId = null,Object? reportType = null,Object? etcReason = freezed,}) {
  return _then(CommunityCommentReportRequestModel(
commentId: null == commentId ? _self.commentId : commentId // ignore: cast_nullable_to_non_nullable
as int,reportType: null == reportType ? _self.reportType : reportType // ignore: cast_nullable_to_non_nullable
as String,etcReason: freezed == etcReason ? _self.etcReason : etcReason // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CommunityCommentReportRequestModel].
extension CommunityCommentReportRequestModelPatterns on CommunityCommentReportRequestModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CommunityCommentReportRequestModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CommunityCommentReportRequestModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CommunityCommentReportRequestModel value)  $default,){
final _that = this;
switch (_that) {
case _CommunityCommentReportRequestModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CommunityCommentReportRequestModel value)?  $default,){
final _that = this;
switch (_that) {
case _CommunityCommentReportRequestModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int commentId,  String reportType,  String? etcReason)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CommunityCommentReportRequestModel() when $default != null:
return $default(_that.commentId,_that.reportType,_that.etcReason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int commentId,  String reportType,  String? etcReason)  $default,) {final _that = this;
switch (_that) {
case _CommunityCommentReportRequestModel():
return $default(_that.commentId,_that.reportType,_that.etcReason);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int commentId,  String reportType,  String? etcReason)?  $default,) {final _that = this;
switch (_that) {
case _CommunityCommentReportRequestModel() when $default != null:
return $default(_that.commentId,_that.reportType,_that.etcReason);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CommunityCommentReportRequestModel implements CommunityCommentReportRequestModel {
  const _CommunityCommentReportRequestModel({required this.commentId, required this.reportType, this.etcReason});
  factory _CommunityCommentReportRequestModel.fromJson(Map<String, dynamic> json) => _$CommunityCommentReportRequestModelFromJson(json);

@override final  int commentId;
@override final  String reportType;
@override final  String? etcReason;

/// Create a copy of CommunityCommentReportRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CommunityCommentReportRequestModelCopyWith<_CommunityCommentReportRequestModel> get copyWith => __$CommunityCommentReportRequestModelCopyWithImpl<_CommunityCommentReportRequestModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CommunityCommentReportRequestModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CommunityCommentReportRequestModel&&(identical(other.commentId, commentId) || other.commentId == commentId)&&(identical(other.reportType, reportType) || other.reportType == reportType)&&(identical(other.etcReason, etcReason) || other.etcReason == etcReason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,commentId,reportType,etcReason);
}

@override
String toString() {
    return 'CommunityCommentReportRequestModel(commentId: $commentId, reportType: $reportType, etcReason: $etcReason)';
}


}

/// @nodoc
abstract mixin class _$CommunityCommentReportRequestModelCopyWith<$Res> implements $CommunityCommentReportRequestModelCopyWith<$Res> {
  factory _$CommunityCommentReportRequestModelCopyWith(_CommunityCommentReportRequestModel value, $Res Function(_CommunityCommentReportRequestModel) _then) = __$CommunityCommentReportRequestModelCopyWithImpl;
@override @useResult
$Res call({
 int commentId, String reportType, String? etcReason
});




}
/// @nodoc
class __$CommunityCommentReportRequestModelCopyWithImpl<$Res>
    implements _$CommunityCommentReportRequestModelCopyWith<$Res> {
  __$CommunityCommentReportRequestModelCopyWithImpl(this._self, this._then);

  final _CommunityCommentReportRequestModel _self;
  final $Res Function(_CommunityCommentReportRequestModel) _then;

/// Create a copy of CommunityCommentReportRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? commentId = null,Object? reportType = null,Object? etcReason = freezed,}) {
  return _then(_CommunityCommentReportRequestModel(
commentId: null == commentId ? _self.commentId : commentId // ignore: cast_nullable_to_non_nullable
as int,reportType: null == reportType ? _self.reportType : reportType // ignore: cast_nullable_to_non_nullable
as String,etcReason: freezed == etcReason ? _self.etcReason : etcReason // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$CommunityChatReportRequestModel {

 int get chatMessageId; String get reportType; String? get etcReason;
/// Create a copy of CommunityChatReportRequestModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommunityChatReportRequestModelCopyWith<CommunityChatReportRequestModel> get copyWith => _$CommunityChatReportRequestModelCopyWithImpl<CommunityChatReportRequestModel>(this as CommunityChatReportRequestModel, _$identity);

  /// Serializes this CommunityChatReportRequestModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CommunityChatReportRequestModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CommunityChatReportRequestModel&&(identical(other.chatMessageId, _this.chatMessageId) || other.chatMessageId == _this.chatMessageId)&&(identical(other.reportType, _this.reportType) || other.reportType == _this.reportType)&&(identical(other.etcReason, _this.etcReason) || other.etcReason == _this.etcReason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CommunityChatReportRequestModel;
  return Object.hash(runtimeType,_this.chatMessageId,_this.reportType,_this.etcReason);
}

@override
String toString() {
  final _this = this as CommunityChatReportRequestModel;
  return 'CommunityChatReportRequestModel(chatMessageId: ${_this.chatMessageId}, reportType: ${_this.reportType}, etcReason: ${_this.etcReason})';
}


}

/// @nodoc
abstract mixin class $CommunityChatReportRequestModelCopyWith<$Res>  {
  factory $CommunityChatReportRequestModelCopyWith(CommunityChatReportRequestModel value, $Res Function(CommunityChatReportRequestModel) _then) = _$CommunityChatReportRequestModelCopyWithImpl;
@useResult
$Res call({
 int chatMessageId, String reportType, String? etcReason
});




}
/// @nodoc
class _$CommunityChatReportRequestModelCopyWithImpl<$Res>
    implements $CommunityChatReportRequestModelCopyWith<$Res> {
  _$CommunityChatReportRequestModelCopyWithImpl(this._self, this._then);

  final CommunityChatReportRequestModel _self;
  final $Res Function(CommunityChatReportRequestModel) _then;

/// Create a copy of CommunityChatReportRequestModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? chatMessageId = null,Object? reportType = null,Object? etcReason = freezed,}) {
  return _then(CommunityChatReportRequestModel(
chatMessageId: null == chatMessageId ? _self.chatMessageId : chatMessageId // ignore: cast_nullable_to_non_nullable
as int,reportType: null == reportType ? _self.reportType : reportType // ignore: cast_nullable_to_non_nullable
as String,etcReason: freezed == etcReason ? _self.etcReason : etcReason // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CommunityChatReportRequestModel].
extension CommunityChatReportRequestModelPatterns on CommunityChatReportRequestModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CommunityChatReportRequestModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CommunityChatReportRequestModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CommunityChatReportRequestModel value)  $default,){
final _that = this;
switch (_that) {
case _CommunityChatReportRequestModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CommunityChatReportRequestModel value)?  $default,){
final _that = this;
switch (_that) {
case _CommunityChatReportRequestModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int chatMessageId,  String reportType,  String? etcReason)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CommunityChatReportRequestModel() when $default != null:
return $default(_that.chatMessageId,_that.reportType,_that.etcReason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int chatMessageId,  String reportType,  String? etcReason)  $default,) {final _that = this;
switch (_that) {
case _CommunityChatReportRequestModel():
return $default(_that.chatMessageId,_that.reportType,_that.etcReason);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int chatMessageId,  String reportType,  String? etcReason)?  $default,) {final _that = this;
switch (_that) {
case _CommunityChatReportRequestModel() when $default != null:
return $default(_that.chatMessageId,_that.reportType,_that.etcReason);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CommunityChatReportRequestModel implements CommunityChatReportRequestModel {
  const _CommunityChatReportRequestModel({required this.chatMessageId, required this.reportType, this.etcReason});
  factory _CommunityChatReportRequestModel.fromJson(Map<String, dynamic> json) => _$CommunityChatReportRequestModelFromJson(json);

@override final  int chatMessageId;
@override final  String reportType;
@override final  String? etcReason;

/// Create a copy of CommunityChatReportRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CommunityChatReportRequestModelCopyWith<_CommunityChatReportRequestModel> get copyWith => __$CommunityChatReportRequestModelCopyWithImpl<_CommunityChatReportRequestModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CommunityChatReportRequestModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CommunityChatReportRequestModel&&(identical(other.chatMessageId, chatMessageId) || other.chatMessageId == chatMessageId)&&(identical(other.reportType, reportType) || other.reportType == reportType)&&(identical(other.etcReason, etcReason) || other.etcReason == etcReason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,chatMessageId,reportType,etcReason);
}

@override
String toString() {
    return 'CommunityChatReportRequestModel(chatMessageId: $chatMessageId, reportType: $reportType, etcReason: $etcReason)';
}


}

/// @nodoc
abstract mixin class _$CommunityChatReportRequestModelCopyWith<$Res> implements $CommunityChatReportRequestModelCopyWith<$Res> {
  factory _$CommunityChatReportRequestModelCopyWith(_CommunityChatReportRequestModel value, $Res Function(_CommunityChatReportRequestModel) _then) = __$CommunityChatReportRequestModelCopyWithImpl;
@override @useResult
$Res call({
 int chatMessageId, String reportType, String? etcReason
});




}
/// @nodoc
class __$CommunityChatReportRequestModelCopyWithImpl<$Res>
    implements _$CommunityChatReportRequestModelCopyWith<$Res> {
  __$CommunityChatReportRequestModelCopyWithImpl(this._self, this._then);

  final _CommunityChatReportRequestModel _self;
  final $Res Function(_CommunityChatReportRequestModel) _then;

/// Create a copy of CommunityChatReportRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? chatMessageId = null,Object? reportType = null,Object? etcReason = freezed,}) {
  return _then(_CommunityChatReportRequestModel(
chatMessageId: null == chatMessageId ? _self.chatMessageId : chatMessageId // ignore: cast_nullable_to_non_nullable
as int,reportType: null == reportType ? _self.reportType : reportType // ignore: cast_nullable_to_non_nullable
as String,etcReason: freezed == etcReason ? _self.etcReason : etcReason // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
