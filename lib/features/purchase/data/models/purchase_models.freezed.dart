// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'purchase_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AccountTokenResponseModel {

 String get accountToken;
/// Create a copy of AccountTokenResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AccountTokenResponseModelCopyWith<AccountTokenResponseModel> get copyWith => _$AccountTokenResponseModelCopyWithImpl<AccountTokenResponseModel>(this as AccountTokenResponseModel, _$identity);

  /// Serializes this AccountTokenResponseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AccountTokenResponseModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AccountTokenResponseModel&&(identical(other.accountToken, _this.accountToken) || other.accountToken == _this.accountToken));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AccountTokenResponseModel;
  return Object.hash(runtimeType,_this.accountToken);
}

@override
String toString() {
  final _this = this as AccountTokenResponseModel;
  return 'AccountTokenResponseModel(accountToken: ${_this.accountToken})';
}


}

/// @nodoc
abstract mixin class $AccountTokenResponseModelCopyWith<$Res>  {
  factory $AccountTokenResponseModelCopyWith(AccountTokenResponseModel value, $Res Function(AccountTokenResponseModel) _then) = _$AccountTokenResponseModelCopyWithImpl;
@useResult
$Res call({
 String accountToken
});




}
/// @nodoc
class _$AccountTokenResponseModelCopyWithImpl<$Res>
    implements $AccountTokenResponseModelCopyWith<$Res> {
  _$AccountTokenResponseModelCopyWithImpl(this._self, this._then);

  final AccountTokenResponseModel _self;
  final $Res Function(AccountTokenResponseModel) _then;

/// Create a copy of AccountTokenResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? accountToken = null,}) {
  return _then(AccountTokenResponseModel(
accountToken: null == accountToken ? _self.accountToken : accountToken // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [AccountTokenResponseModel].
extension AccountTokenResponseModelPatterns on AccountTokenResponseModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AccountTokenResponseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AccountTokenResponseModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AccountTokenResponseModel value)  $default,){
final _that = this;
switch (_that) {
case _AccountTokenResponseModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AccountTokenResponseModel value)?  $default,){
final _that = this;
switch (_that) {
case _AccountTokenResponseModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String accountToken)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AccountTokenResponseModel() when $default != null:
return $default(_that.accountToken);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String accountToken)  $default,) {final _that = this;
switch (_that) {
case _AccountTokenResponseModel():
return $default(_that.accountToken);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String accountToken)?  $default,) {final _that = this;
switch (_that) {
case _AccountTokenResponseModel() when $default != null:
return $default(_that.accountToken);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AccountTokenResponseModel implements AccountTokenResponseModel {
  const _AccountTokenResponseModel({required this.accountToken});
  factory _AccountTokenResponseModel.fromJson(Map<String, dynamic> json) => _$AccountTokenResponseModelFromJson(json);

@override final  String accountToken;

/// Create a copy of AccountTokenResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AccountTokenResponseModelCopyWith<_AccountTokenResponseModel> get copyWith => __$AccountTokenResponseModelCopyWithImpl<_AccountTokenResponseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AccountTokenResponseModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AccountTokenResponseModel&&(identical(other.accountToken, accountToken) || other.accountToken == accountToken));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,accountToken);
}

@override
String toString() {
    return 'AccountTokenResponseModel(accountToken: $accountToken)';
}


}

/// @nodoc
abstract mixin class _$AccountTokenResponseModelCopyWith<$Res> implements $AccountTokenResponseModelCopyWith<$Res> {
  factory _$AccountTokenResponseModelCopyWith(_AccountTokenResponseModel value, $Res Function(_AccountTokenResponseModel) _then) = __$AccountTokenResponseModelCopyWithImpl;
@override @useResult
$Res call({
 String accountToken
});




}
/// @nodoc
class __$AccountTokenResponseModelCopyWithImpl<$Res>
    implements _$AccountTokenResponseModelCopyWith<$Res> {
  __$AccountTokenResponseModelCopyWithImpl(this._self, this._then);

  final _AccountTokenResponseModel _self;
  final $Res Function(_AccountTokenResponseModel) _then;

/// Create a copy of AccountTokenResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? accountToken = null,}) {
  return _then(_AccountTokenResponseModel(
accountToken: null == accountToken ? _self.accountToken : accountToken // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$TicketCountResponseModel {

 int get count; int get adCount; int get adMax; int get trialCount;
/// Create a copy of TicketCountResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TicketCountResponseModelCopyWith<TicketCountResponseModel> get copyWith => _$TicketCountResponseModelCopyWithImpl<TicketCountResponseModel>(this as TicketCountResponseModel, _$identity);

  /// Serializes this TicketCountResponseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TicketCountResponseModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TicketCountResponseModel&&(identical(other.count, _this.count) || other.count == _this.count)&&(identical(other.adCount, _this.adCount) || other.adCount == _this.adCount)&&(identical(other.adMax, _this.adMax) || other.adMax == _this.adMax)&&(identical(other.trialCount, _this.trialCount) || other.trialCount == _this.trialCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TicketCountResponseModel;
  return Object.hash(runtimeType,_this.count,_this.adCount,_this.adMax,_this.trialCount);
}

@override
String toString() {
  final _this = this as TicketCountResponseModel;
  return 'TicketCountResponseModel(count: ${_this.count}, adCount: ${_this.adCount}, adMax: ${_this.adMax}, trialCount: ${_this.trialCount})';
}


}

/// @nodoc
abstract mixin class $TicketCountResponseModelCopyWith<$Res>  {
  factory $TicketCountResponseModelCopyWith(TicketCountResponseModel value, $Res Function(TicketCountResponseModel) _then) = _$TicketCountResponseModelCopyWithImpl;
@useResult
$Res call({
 int count, int adCount, int adMax, int trialCount
});




}
/// @nodoc
class _$TicketCountResponseModelCopyWithImpl<$Res>
    implements $TicketCountResponseModelCopyWith<$Res> {
  _$TicketCountResponseModelCopyWithImpl(this._self, this._then);

  final TicketCountResponseModel _self;
  final $Res Function(TicketCountResponseModel) _then;

/// Create a copy of TicketCountResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? count = null,Object? adCount = null,Object? adMax = null,Object? trialCount = null,}) {
  return _then(TicketCountResponseModel(
count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,adCount: null == adCount ? _self.adCount : adCount // ignore: cast_nullable_to_non_nullable
as int,adMax: null == adMax ? _self.adMax : adMax // ignore: cast_nullable_to_non_nullable
as int,trialCount: null == trialCount ? _self.trialCount : trialCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [TicketCountResponseModel].
extension TicketCountResponseModelPatterns on TicketCountResponseModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TicketCountResponseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TicketCountResponseModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TicketCountResponseModel value)  $default,){
final _that = this;
switch (_that) {
case _TicketCountResponseModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TicketCountResponseModel value)?  $default,){
final _that = this;
switch (_that) {
case _TicketCountResponseModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int count,  int adCount,  int adMax,  int trialCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TicketCountResponseModel() when $default != null:
return $default(_that.count,_that.adCount,_that.adMax,_that.trialCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int count,  int adCount,  int adMax,  int trialCount)  $default,) {final _that = this;
switch (_that) {
case _TicketCountResponseModel():
return $default(_that.count,_that.adCount,_that.adMax,_that.trialCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int count,  int adCount,  int adMax,  int trialCount)?  $default,) {final _that = this;
switch (_that) {
case _TicketCountResponseModel() when $default != null:
return $default(_that.count,_that.adCount,_that.adMax,_that.trialCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TicketCountResponseModel implements TicketCountResponseModel {
  const _TicketCountResponseModel({required this.count, this.adCount = 0, this.adMax = 5, this.trialCount = 0});
  factory _TicketCountResponseModel.fromJson(Map<String, dynamic> json) => _$TicketCountResponseModelFromJson(json);

@override final  int count;
@override@JsonKey() final  int adCount;
@override@JsonKey() final  int adMax;
@override@JsonKey() final  int trialCount;

/// Create a copy of TicketCountResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TicketCountResponseModelCopyWith<_TicketCountResponseModel> get copyWith => __$TicketCountResponseModelCopyWithImpl<_TicketCountResponseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TicketCountResponseModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TicketCountResponseModel&&(identical(other.count, count) || other.count == count)&&(identical(other.adCount, adCount) || other.adCount == adCount)&&(identical(other.adMax, adMax) || other.adMax == adMax)&&(identical(other.trialCount, trialCount) || other.trialCount == trialCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,count,adCount,adMax,trialCount);
}

@override
String toString() {
    return 'TicketCountResponseModel(count: $count, adCount: $adCount, adMax: $adMax, trialCount: $trialCount)';
}


}

/// @nodoc
abstract mixin class _$TicketCountResponseModelCopyWith<$Res> implements $TicketCountResponseModelCopyWith<$Res> {
  factory _$TicketCountResponseModelCopyWith(_TicketCountResponseModel value, $Res Function(_TicketCountResponseModel) _then) = __$TicketCountResponseModelCopyWithImpl;
@override @useResult
$Res call({
 int count, int adCount, int adMax, int trialCount
});




}
/// @nodoc
class __$TicketCountResponseModelCopyWithImpl<$Res>
    implements _$TicketCountResponseModelCopyWith<$Res> {
  __$TicketCountResponseModelCopyWithImpl(this._self, this._then);

  final _TicketCountResponseModel _self;
  final $Res Function(_TicketCountResponseModel) _then;

/// Create a copy of TicketCountResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? count = null,Object? adCount = null,Object? adMax = null,Object? trialCount = null,}) {
  return _then(_TicketCountResponseModel(
count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,adCount: null == adCount ? _self.adCount : adCount // ignore: cast_nullable_to_non_nullable
as int,adMax: null == adMax ? _self.adMax : adMax // ignore: cast_nullable_to_non_nullable
as int,trialCount: null == trialCount ? _self.trialCount : trialCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
