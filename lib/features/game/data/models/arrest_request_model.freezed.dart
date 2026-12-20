// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'arrest_request_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ArrestRequestModel {

/// 서버 키는 `runnerParticipantId` (BE #254)
@JsonKey(name: 'runnerParticipantId') int get robberParticipantId;
/// Create a copy of ArrestRequestModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ArrestRequestModelCopyWith<ArrestRequestModel> get copyWith => _$ArrestRequestModelCopyWithImpl<ArrestRequestModel>(this as ArrestRequestModel, _$identity);

  /// Serializes this ArrestRequestModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ArrestRequestModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ArrestRequestModel&&(identical(other.robberParticipantId, _this.robberParticipantId) || other.robberParticipantId == _this.robberParticipantId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ArrestRequestModel;
  return Object.hash(runtimeType,_this.robberParticipantId);
}

@override
String toString() {
  final _this = this as ArrestRequestModel;
  return 'ArrestRequestModel(robberParticipantId: ${_this.robberParticipantId})';
}


}

/// @nodoc
abstract mixin class $ArrestRequestModelCopyWith<$Res>  {
  factory $ArrestRequestModelCopyWith(ArrestRequestModel value, $Res Function(ArrestRequestModel) _then) = _$ArrestRequestModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'runnerParticipantId') int robberParticipantId
});




}
/// @nodoc
class _$ArrestRequestModelCopyWithImpl<$Res>
    implements $ArrestRequestModelCopyWith<$Res> {
  _$ArrestRequestModelCopyWithImpl(this._self, this._then);

  final ArrestRequestModel _self;
  final $Res Function(ArrestRequestModel) _then;

/// Create a copy of ArrestRequestModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? robberParticipantId = null,}) {
  return _then(ArrestRequestModel(
robberParticipantId: null == robberParticipantId ? _self.robberParticipantId : robberParticipantId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ArrestRequestModel].
extension ArrestRequestModelPatterns on ArrestRequestModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ArrestRequestModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ArrestRequestModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ArrestRequestModel value)  $default,){
final _that = this;
switch (_that) {
case _ArrestRequestModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ArrestRequestModel value)?  $default,){
final _that = this;
switch (_that) {
case _ArrestRequestModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'runnerParticipantId')  int robberParticipantId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ArrestRequestModel() when $default != null:
return $default(_that.robberParticipantId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'runnerParticipantId')  int robberParticipantId)  $default,) {final _that = this;
switch (_that) {
case _ArrestRequestModel():
return $default(_that.robberParticipantId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'runnerParticipantId')  int robberParticipantId)?  $default,) {final _that = this;
switch (_that) {
case _ArrestRequestModel() when $default != null:
return $default(_that.robberParticipantId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ArrestRequestModel implements ArrestRequestModel {
  const _ArrestRequestModel({@JsonKey(name: 'runnerParticipantId') required this.robberParticipantId});
  factory _ArrestRequestModel.fromJson(Map<String, dynamic> json) => _$ArrestRequestModelFromJson(json);

/// 서버 키는 `runnerParticipantId` (BE #254)
@override@JsonKey(name: 'runnerParticipantId') final  int robberParticipantId;

/// Create a copy of ArrestRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ArrestRequestModelCopyWith<_ArrestRequestModel> get copyWith => __$ArrestRequestModelCopyWithImpl<_ArrestRequestModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ArrestRequestModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ArrestRequestModel&&(identical(other.robberParticipantId, robberParticipantId) || other.robberParticipantId == robberParticipantId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,robberParticipantId);
}

@override
String toString() {
    return 'ArrestRequestModel(robberParticipantId: $robberParticipantId)';
}


}

/// @nodoc
abstract mixin class _$ArrestRequestModelCopyWith<$Res> implements $ArrestRequestModelCopyWith<$Res> {
  factory _$ArrestRequestModelCopyWith(_ArrestRequestModel value, $Res Function(_ArrestRequestModel) _then) = __$ArrestRequestModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'runnerParticipantId') int robberParticipantId
});




}
/// @nodoc
class __$ArrestRequestModelCopyWithImpl<$Res>
    implements _$ArrestRequestModelCopyWith<$Res> {
  __$ArrestRequestModelCopyWithImpl(this._self, this._then);

  final _ArrestRequestModel _self;
  final $Res Function(_ArrestRequestModel) _then;

/// Create a copy of ArrestRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? robberParticipantId = null,}) {
  return _then(_ArrestRequestModel(
robberParticipantId: null == robberParticipantId ? _self.robberParticipantId : robberParticipantId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
