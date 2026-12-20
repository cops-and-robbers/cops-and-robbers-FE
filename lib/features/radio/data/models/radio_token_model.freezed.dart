// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'radio_token_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RadioTokenModel {

 String get url; String get room; String get identity; String get token; String get expiresAt;
/// Create a copy of RadioTokenModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RadioTokenModelCopyWith<RadioTokenModel> get copyWith => _$RadioTokenModelCopyWithImpl<RadioTokenModel>(this as RadioTokenModel, _$identity);

  /// Serializes this RadioTokenModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RadioTokenModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RadioTokenModel&&(identical(other.url, _this.url) || other.url == _this.url)&&(identical(other.room, _this.room) || other.room == _this.room)&&(identical(other.identity, _this.identity) || other.identity == _this.identity)&&(identical(other.token, _this.token) || other.token == _this.token)&&(identical(other.expiresAt, _this.expiresAt) || other.expiresAt == _this.expiresAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RadioTokenModel;
  return Object.hash(runtimeType,_this.url,_this.room,_this.identity,_this.token,_this.expiresAt);
}

@override
String toString() {
  final _this = this as RadioTokenModel;
  return 'RadioTokenModel(url: ${_this.url}, room: ${_this.room}, identity: ${_this.identity}, token: ${_this.token}, expiresAt: ${_this.expiresAt})';
}


}

/// @nodoc
abstract mixin class $RadioTokenModelCopyWith<$Res>  {
  factory $RadioTokenModelCopyWith(RadioTokenModel value, $Res Function(RadioTokenModel) _then) = _$RadioTokenModelCopyWithImpl;
@useResult
$Res call({
 String url, String room, String identity, String token, String expiresAt
});




}
/// @nodoc
class _$RadioTokenModelCopyWithImpl<$Res>
    implements $RadioTokenModelCopyWith<$Res> {
  _$RadioTokenModelCopyWithImpl(this._self, this._then);

  final RadioTokenModel _self;
  final $Res Function(RadioTokenModel) _then;

/// Create a copy of RadioTokenModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? url = null,Object? room = null,Object? identity = null,Object? token = null,Object? expiresAt = null,}) {
  return _then(RadioTokenModel(
url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,room: null == room ? _self.room : room // ignore: cast_nullable_to_non_nullable
as String,identity: null == identity ? _self.identity : identity // ignore: cast_nullable_to_non_nullable
as String,token: null == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String,expiresAt: null == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [RadioTokenModel].
extension RadioTokenModelPatterns on RadioTokenModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RadioTokenModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RadioTokenModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RadioTokenModel value)  $default,){
final _that = this;
switch (_that) {
case _RadioTokenModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RadioTokenModel value)?  $default,){
final _that = this;
switch (_that) {
case _RadioTokenModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String url,  String room,  String identity,  String token,  String expiresAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RadioTokenModel() when $default != null:
return $default(_that.url,_that.room,_that.identity,_that.token,_that.expiresAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String url,  String room,  String identity,  String token,  String expiresAt)  $default,) {final _that = this;
switch (_that) {
case _RadioTokenModel():
return $default(_that.url,_that.room,_that.identity,_that.token,_that.expiresAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String url,  String room,  String identity,  String token,  String expiresAt)?  $default,) {final _that = this;
switch (_that) {
case _RadioTokenModel() when $default != null:
return $default(_that.url,_that.room,_that.identity,_that.token,_that.expiresAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RadioTokenModel extends RadioTokenModel {
  const _RadioTokenModel({required this.url, required this.room, required this.identity, required this.token, required this.expiresAt}): super._();
  factory _RadioTokenModel.fromJson(Map<String, dynamic> json) => _$RadioTokenModelFromJson(json);

@override final  String url;
@override final  String room;
@override final  String identity;
@override final  String token;
@override final  String expiresAt;

/// Create a copy of RadioTokenModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RadioTokenModelCopyWith<_RadioTokenModel> get copyWith => __$RadioTokenModelCopyWithImpl<_RadioTokenModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RadioTokenModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RadioTokenModel&&(identical(other.url, url) || other.url == url)&&(identical(other.room, room) || other.room == room)&&(identical(other.identity, identity) || other.identity == identity)&&(identical(other.token, token) || other.token == token)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,url,room,identity,token,expiresAt);
}

@override
String toString() {
    return 'RadioTokenModel(url: $url, room: $room, identity: $identity, token: $token, expiresAt: $expiresAt)';
}


}

/// @nodoc
abstract mixin class _$RadioTokenModelCopyWith<$Res> implements $RadioTokenModelCopyWith<$Res> {
  factory _$RadioTokenModelCopyWith(_RadioTokenModel value, $Res Function(_RadioTokenModel) _then) = __$RadioTokenModelCopyWithImpl;
@override @useResult
$Res call({
 String url, String room, String identity, String token, String expiresAt
});




}
/// @nodoc
class __$RadioTokenModelCopyWithImpl<$Res>
    implements _$RadioTokenModelCopyWith<$Res> {
  __$RadioTokenModelCopyWithImpl(this._self, this._then);

  final _RadioTokenModel _self;
  final $Res Function(_RadioTokenModel) _then;

/// Create a copy of RadioTokenModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? url = null,Object? room = null,Object? identity = null,Object? token = null,Object? expiresAt = null,}) {
  return _then(_RadioTokenModel(
url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,room: null == room ? _self.room : room // ignore: cast_nullable_to_non_nullable
as String,identity: null == identity ? _self.identity : identity // ignore: cast_nullable_to_non_nullable
as String,token: null == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String,expiresAt: null == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
