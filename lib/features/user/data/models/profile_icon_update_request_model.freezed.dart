// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profile_icon_update_request_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProfileIconUpdateRequestModel {

 int get profileIcon;
/// Create a copy of ProfileIconUpdateRequestModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProfileIconUpdateRequestModelCopyWith<ProfileIconUpdateRequestModel> get copyWith => _$ProfileIconUpdateRequestModelCopyWithImpl<ProfileIconUpdateRequestModel>(this as ProfileIconUpdateRequestModel, _$identity);

  /// Serializes this ProfileIconUpdateRequestModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ProfileIconUpdateRequestModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfileIconUpdateRequestModel&&(identical(other.profileIcon, _this.profileIcon) || other.profileIcon == _this.profileIcon));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ProfileIconUpdateRequestModel;
  return Object.hash(runtimeType,_this.profileIcon);
}

@override
String toString() {
  final _this = this as ProfileIconUpdateRequestModel;
  return 'ProfileIconUpdateRequestModel(profileIcon: ${_this.profileIcon})';
}


}

/// @nodoc
abstract mixin class $ProfileIconUpdateRequestModelCopyWith<$Res>  {
  factory $ProfileIconUpdateRequestModelCopyWith(ProfileIconUpdateRequestModel value, $Res Function(ProfileIconUpdateRequestModel) _then) = _$ProfileIconUpdateRequestModelCopyWithImpl;
@useResult
$Res call({
 int profileIcon
});




}
/// @nodoc
class _$ProfileIconUpdateRequestModelCopyWithImpl<$Res>
    implements $ProfileIconUpdateRequestModelCopyWith<$Res> {
  _$ProfileIconUpdateRequestModelCopyWithImpl(this._self, this._then);

  final ProfileIconUpdateRequestModel _self;
  final $Res Function(ProfileIconUpdateRequestModel) _then;

/// Create a copy of ProfileIconUpdateRequestModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? profileIcon = null,}) {
  return _then(ProfileIconUpdateRequestModel(
profileIcon: null == profileIcon ? _self.profileIcon : profileIcon // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ProfileIconUpdateRequestModel].
extension ProfileIconUpdateRequestModelPatterns on ProfileIconUpdateRequestModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProfileIconUpdateRequestModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProfileIconUpdateRequestModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProfileIconUpdateRequestModel value)  $default,){
final _that = this;
switch (_that) {
case _ProfileIconUpdateRequestModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProfileIconUpdateRequestModel value)?  $default,){
final _that = this;
switch (_that) {
case _ProfileIconUpdateRequestModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int profileIcon)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProfileIconUpdateRequestModel() when $default != null:
return $default(_that.profileIcon);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int profileIcon)  $default,) {final _that = this;
switch (_that) {
case _ProfileIconUpdateRequestModel():
return $default(_that.profileIcon);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int profileIcon)?  $default,) {final _that = this;
switch (_that) {
case _ProfileIconUpdateRequestModel() when $default != null:
return $default(_that.profileIcon);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProfileIconUpdateRequestModel implements ProfileIconUpdateRequestModel {
  const _ProfileIconUpdateRequestModel({required this.profileIcon});
  factory _ProfileIconUpdateRequestModel.fromJson(Map<String, dynamic> json) => _$ProfileIconUpdateRequestModelFromJson(json);

@override final  int profileIcon;

/// Create a copy of ProfileIconUpdateRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProfileIconUpdateRequestModelCopyWith<_ProfileIconUpdateRequestModel> get copyWith => __$ProfileIconUpdateRequestModelCopyWithImpl<_ProfileIconUpdateRequestModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProfileIconUpdateRequestModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProfileIconUpdateRequestModel&&(identical(other.profileIcon, profileIcon) || other.profileIcon == profileIcon));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,profileIcon);
}

@override
String toString() {
    return 'ProfileIconUpdateRequestModel(profileIcon: $profileIcon)';
}


}

/// @nodoc
abstract mixin class _$ProfileIconUpdateRequestModelCopyWith<$Res> implements $ProfileIconUpdateRequestModelCopyWith<$Res> {
  factory _$ProfileIconUpdateRequestModelCopyWith(_ProfileIconUpdateRequestModel value, $Res Function(_ProfileIconUpdateRequestModel) _then) = __$ProfileIconUpdateRequestModelCopyWithImpl;
@override @useResult
$Res call({
 int profileIcon
});




}
/// @nodoc
class __$ProfileIconUpdateRequestModelCopyWithImpl<$Res>
    implements _$ProfileIconUpdateRequestModelCopyWith<$Res> {
  __$ProfileIconUpdateRequestModelCopyWithImpl(this._self, this._then);

  final _ProfileIconUpdateRequestModel _self;
  final $Res Function(_ProfileIconUpdateRequestModel) _then;

/// Create a copy of ProfileIconUpdateRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? profileIcon = null,}) {
  return _then(_ProfileIconUpdateRequestModel(
profileIcon: null == profileIcon ? _self.profileIcon : profileIcon // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
