// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'bug_report_request_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BugReportRequestModel {

 String get content;
/// Create a copy of BugReportRequestModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BugReportRequestModelCopyWith<BugReportRequestModel> get copyWith => _$BugReportRequestModelCopyWithImpl<BugReportRequestModel>(this as BugReportRequestModel, _$identity);

  /// Serializes this BugReportRequestModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BugReportRequestModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BugReportRequestModel&&(identical(other.content, _this.content) || other.content == _this.content));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BugReportRequestModel;
  return Object.hash(runtimeType,_this.content);
}

@override
String toString() {
  final _this = this as BugReportRequestModel;
  return 'BugReportRequestModel(content: ${_this.content})';
}


}

/// @nodoc
abstract mixin class $BugReportRequestModelCopyWith<$Res>  {
  factory $BugReportRequestModelCopyWith(BugReportRequestModel value, $Res Function(BugReportRequestModel) _then) = _$BugReportRequestModelCopyWithImpl;
@useResult
$Res call({
 String content
});




}
/// @nodoc
class _$BugReportRequestModelCopyWithImpl<$Res>
    implements $BugReportRequestModelCopyWith<$Res> {
  _$BugReportRequestModelCopyWithImpl(this._self, this._then);

  final BugReportRequestModel _self;
  final $Res Function(BugReportRequestModel) _then;

/// Create a copy of BugReportRequestModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? content = null,}) {
  return _then(BugReportRequestModel(
content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [BugReportRequestModel].
extension BugReportRequestModelPatterns on BugReportRequestModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BugReportRequestModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BugReportRequestModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BugReportRequestModel value)  $default,){
final _that = this;
switch (_that) {
case _BugReportRequestModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BugReportRequestModel value)?  $default,){
final _that = this;
switch (_that) {
case _BugReportRequestModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String content)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BugReportRequestModel() when $default != null:
return $default(_that.content);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String content)  $default,) {final _that = this;
switch (_that) {
case _BugReportRequestModel():
return $default(_that.content);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String content)?  $default,) {final _that = this;
switch (_that) {
case _BugReportRequestModel() when $default != null:
return $default(_that.content);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BugReportRequestModel implements BugReportRequestModel {
  const _BugReportRequestModel({required this.content});
  factory _BugReportRequestModel.fromJson(Map<String, dynamic> json) => _$BugReportRequestModelFromJson(json);

@override final  String content;

/// Create a copy of BugReportRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BugReportRequestModelCopyWith<_BugReportRequestModel> get copyWith => __$BugReportRequestModelCopyWithImpl<_BugReportRequestModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BugReportRequestModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BugReportRequestModel&&(identical(other.content, content) || other.content == content));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,content);
}

@override
String toString() {
    return 'BugReportRequestModel(content: $content)';
}


}

/// @nodoc
abstract mixin class _$BugReportRequestModelCopyWith<$Res> implements $BugReportRequestModelCopyWith<$Res> {
  factory _$BugReportRequestModelCopyWith(_BugReportRequestModel value, $Res Function(_BugReportRequestModel) _then) = __$BugReportRequestModelCopyWithImpl;
@override @useResult
$Res call({
 String content
});




}
/// @nodoc
class __$BugReportRequestModelCopyWithImpl<$Res>
    implements _$BugReportRequestModelCopyWith<$Res> {
  __$BugReportRequestModelCopyWithImpl(this._self, this._then);

  final _BugReportRequestModel _self;
  final $Res Function(_BugReportRequestModel) _then;

/// Create a copy of BugReportRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? content = null,}) {
  return _then(_BugReportRequestModel(
content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
