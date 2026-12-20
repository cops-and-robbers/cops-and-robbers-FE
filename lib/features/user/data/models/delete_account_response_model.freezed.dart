// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'delete_account_response_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DeleteAccountResponseModel {

/// 결과 메시지
 String get message;
/// Create a copy of DeleteAccountResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeleteAccountResponseModelCopyWith<DeleteAccountResponseModel> get copyWith => _$DeleteAccountResponseModelCopyWithImpl<DeleteAccountResponseModel>(this as DeleteAccountResponseModel, _$identity);

  /// Serializes this DeleteAccountResponseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DeleteAccountResponseModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeleteAccountResponseModel&&(identical(other.message, _this.message) || other.message == _this.message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DeleteAccountResponseModel;
  return Object.hash(runtimeType,_this.message);
}

@override
String toString() {
  final _this = this as DeleteAccountResponseModel;
  return 'DeleteAccountResponseModel(message: ${_this.message})';
}


}

/// @nodoc
abstract mixin class $DeleteAccountResponseModelCopyWith<$Res>  {
  factory $DeleteAccountResponseModelCopyWith(DeleteAccountResponseModel value, $Res Function(DeleteAccountResponseModel) _then) = _$DeleteAccountResponseModelCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$DeleteAccountResponseModelCopyWithImpl<$Res>
    implements $DeleteAccountResponseModelCopyWith<$Res> {
  _$DeleteAccountResponseModelCopyWithImpl(this._self, this._then);

  final DeleteAccountResponseModel _self;
  final $Res Function(DeleteAccountResponseModel) _then;

/// Create a copy of DeleteAccountResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? message = null,}) {
  return _then(DeleteAccountResponseModel(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [DeleteAccountResponseModel].
extension DeleteAccountResponseModelPatterns on DeleteAccountResponseModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DeleteAccountResponseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DeleteAccountResponseModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DeleteAccountResponseModel value)  $default,){
final _that = this;
switch (_that) {
case _DeleteAccountResponseModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DeleteAccountResponseModel value)?  $default,){
final _that = this;
switch (_that) {
case _DeleteAccountResponseModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String message)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DeleteAccountResponseModel() when $default != null:
return $default(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String message)  $default,) {final _that = this;
switch (_that) {
case _DeleteAccountResponseModel():
return $default(_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String message)?  $default,) {final _that = this;
switch (_that) {
case _DeleteAccountResponseModel() when $default != null:
return $default(_that.message);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DeleteAccountResponseModel implements DeleteAccountResponseModel {
  const _DeleteAccountResponseModel({required this.message});
  factory _DeleteAccountResponseModel.fromJson(Map<String, dynamic> json) => _$DeleteAccountResponseModelFromJson(json);

/// 결과 메시지
@override final  String message;

/// Create a copy of DeleteAccountResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeleteAccountResponseModelCopyWith<_DeleteAccountResponseModel> get copyWith => __$DeleteAccountResponseModelCopyWithImpl<_DeleteAccountResponseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DeleteAccountResponseModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeleteAccountResponseModel&&(identical(other.message, message) || other.message == message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,message);
}

@override
String toString() {
    return 'DeleteAccountResponseModel(message: $message)';
}


}

/// @nodoc
abstract mixin class _$DeleteAccountResponseModelCopyWith<$Res> implements $DeleteAccountResponseModelCopyWith<$Res> {
  factory _$DeleteAccountResponseModelCopyWith(_DeleteAccountResponseModel value, $Res Function(_DeleteAccountResponseModel) _then) = __$DeleteAccountResponseModelCopyWithImpl;
@override @useResult
$Res call({
 String message
});




}
/// @nodoc
class __$DeleteAccountResponseModelCopyWithImpl<$Res>
    implements _$DeleteAccountResponseModelCopyWith<$Res> {
  __$DeleteAccountResponseModelCopyWithImpl(this._self, this._then);

  final _DeleteAccountResponseModel _self;
  final $Res Function(_DeleteAccountResponseModel) _then;

/// Create a copy of DeleteAccountResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_DeleteAccountResponseModel(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
