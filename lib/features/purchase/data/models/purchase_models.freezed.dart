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
mixin _$PurchaseProductsResponseModel {

 List<PurchaseProductModel> get products;
/// Create a copy of PurchaseProductsResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PurchaseProductsResponseModelCopyWith<PurchaseProductsResponseModel> get copyWith => _$PurchaseProductsResponseModelCopyWithImpl<PurchaseProductsResponseModel>(this as PurchaseProductsResponseModel, _$identity);

  /// Serializes this PurchaseProductsResponseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PurchaseProductsResponseModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PurchaseProductsResponseModel&&const DeepCollectionEquality().equals(other.products, _this.products));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PurchaseProductsResponseModel;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.products));
}

@override
String toString() {
  final _this = this as PurchaseProductsResponseModel;
  return 'PurchaseProductsResponseModel(products: ${_this.products})';
}


}

/// @nodoc
abstract mixin class $PurchaseProductsResponseModelCopyWith<$Res>  {
  factory $PurchaseProductsResponseModelCopyWith(PurchaseProductsResponseModel value, $Res Function(PurchaseProductsResponseModel) _then) = _$PurchaseProductsResponseModelCopyWithImpl;
@useResult
$Res call({
 List<PurchaseProductModel> products
});




}
/// @nodoc
class _$PurchaseProductsResponseModelCopyWithImpl<$Res>
    implements $PurchaseProductsResponseModelCopyWith<$Res> {
  _$PurchaseProductsResponseModelCopyWithImpl(this._self, this._then);

  final PurchaseProductsResponseModel _self;
  final $Res Function(PurchaseProductsResponseModel) _then;

/// Create a copy of PurchaseProductsResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? products = null,}) {
  return _then(PurchaseProductsResponseModel(
products: null == products ? _self.products : products // ignore: cast_nullable_to_non_nullable
as List<PurchaseProductModel>,
  ));
}

}


/// Adds pattern-matching-related methods to [PurchaseProductsResponseModel].
extension PurchaseProductsResponseModelPatterns on PurchaseProductsResponseModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PurchaseProductsResponseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PurchaseProductsResponseModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PurchaseProductsResponseModel value)  $default,){
final _that = this;
switch (_that) {
case _PurchaseProductsResponseModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PurchaseProductsResponseModel value)?  $default,){
final _that = this;
switch (_that) {
case _PurchaseProductsResponseModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<PurchaseProductModel> products)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PurchaseProductsResponseModel() when $default != null:
return $default(_that.products);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<PurchaseProductModel> products)  $default,) {final _that = this;
switch (_that) {
case _PurchaseProductsResponseModel():
return $default(_that.products);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<PurchaseProductModel> products)?  $default,) {final _that = this;
switch (_that) {
case _PurchaseProductsResponseModel() when $default != null:
return $default(_that.products);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PurchaseProductsResponseModel implements PurchaseProductsResponseModel {
  const _PurchaseProductsResponseModel({ List<PurchaseProductModel> products = const <PurchaseProductModel>[]}): _products = products;
  factory _PurchaseProductsResponseModel.fromJson(Map<String, dynamic> json) => _$PurchaseProductsResponseModelFromJson(json);

 final  List<PurchaseProductModel> _products;
@override@JsonKey() List<PurchaseProductModel> get products {
  if (_products is EqualUnmodifiableListView) return _products;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_products);
}


/// Create a copy of PurchaseProductsResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PurchaseProductsResponseModelCopyWith<_PurchaseProductsResponseModel> get copyWith => __$PurchaseProductsResponseModelCopyWithImpl<_PurchaseProductsResponseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PurchaseProductsResponseModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PurchaseProductsResponseModel&&const DeepCollectionEquality().equals(other.products, _products));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_products));
}

@override
String toString() {
    return 'PurchaseProductsResponseModel(products: $products)';
}


}

/// @nodoc
abstract mixin class _$PurchaseProductsResponseModelCopyWith<$Res> implements $PurchaseProductsResponseModelCopyWith<$Res> {
  factory _$PurchaseProductsResponseModelCopyWith(_PurchaseProductsResponseModel value, $Res Function(_PurchaseProductsResponseModel) _then) = __$PurchaseProductsResponseModelCopyWithImpl;
@override @useResult
$Res call({
 List<PurchaseProductModel> products
});




}
/// @nodoc
class __$PurchaseProductsResponseModelCopyWithImpl<$Res>
    implements _$PurchaseProductsResponseModelCopyWith<$Res> {
  __$PurchaseProductsResponseModelCopyWithImpl(this._self, this._then);

  final _PurchaseProductsResponseModel _self;
  final $Res Function(_PurchaseProductsResponseModel) _then;

/// Create a copy of PurchaseProductsResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? products = null,}) {
  return _then(_PurchaseProductsResponseModel(
products: null == products ? _self._products : products // ignore: cast_nullable_to_non_nullable
as List<PurchaseProductModel>,
  ));
}


}


/// @nodoc
mixin _$PurchaseProductModel {

 String get productId; int? get count;
/// Create a copy of PurchaseProductModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PurchaseProductModelCopyWith<PurchaseProductModel> get copyWith => _$PurchaseProductModelCopyWithImpl<PurchaseProductModel>(this as PurchaseProductModel, _$identity);

  /// Serializes this PurchaseProductModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PurchaseProductModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PurchaseProductModel&&(identical(other.productId, _this.productId) || other.productId == _this.productId)&&(identical(other.count, _this.count) || other.count == _this.count));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PurchaseProductModel;
  return Object.hash(runtimeType,_this.productId,_this.count);
}

@override
String toString() {
  final _this = this as PurchaseProductModel;
  return 'PurchaseProductModel(productId: ${_this.productId}, count: ${_this.count})';
}


}

/// @nodoc
abstract mixin class $PurchaseProductModelCopyWith<$Res>  {
  factory $PurchaseProductModelCopyWith(PurchaseProductModel value, $Res Function(PurchaseProductModel) _then) = _$PurchaseProductModelCopyWithImpl;
@useResult
$Res call({
 String productId, int? count
});




}
/// @nodoc
class _$PurchaseProductModelCopyWithImpl<$Res>
    implements $PurchaseProductModelCopyWith<$Res> {
  _$PurchaseProductModelCopyWithImpl(this._self, this._then);

  final PurchaseProductModel _self;
  final $Res Function(PurchaseProductModel) _then;

/// Create a copy of PurchaseProductModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? productId = null,Object? count = freezed,}) {
  return _then(PurchaseProductModel(
productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String,count: freezed == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [PurchaseProductModel].
extension PurchaseProductModelPatterns on PurchaseProductModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PurchaseProductModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PurchaseProductModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PurchaseProductModel value)  $default,){
final _that = this;
switch (_that) {
case _PurchaseProductModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PurchaseProductModel value)?  $default,){
final _that = this;
switch (_that) {
case _PurchaseProductModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String productId,  int? count)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PurchaseProductModel() when $default != null:
return $default(_that.productId,_that.count);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String productId,  int? count)  $default,) {final _that = this;
switch (_that) {
case _PurchaseProductModel():
return $default(_that.productId,_that.count);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String productId,  int? count)?  $default,) {final _that = this;
switch (_that) {
case _PurchaseProductModel() when $default != null:
return $default(_that.productId,_that.count);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PurchaseProductModel implements PurchaseProductModel {
  const _PurchaseProductModel({required this.productId, this.count});
  factory _PurchaseProductModel.fromJson(Map<String, dynamic> json) => _$PurchaseProductModelFromJson(json);

@override final  String productId;
@override final  int? count;

/// Create a copy of PurchaseProductModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PurchaseProductModelCopyWith<_PurchaseProductModel> get copyWith => __$PurchaseProductModelCopyWithImpl<_PurchaseProductModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PurchaseProductModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PurchaseProductModel&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.count, count) || other.count == count));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,productId,count);
}

@override
String toString() {
    return 'PurchaseProductModel(productId: $productId, count: $count)';
}


}

/// @nodoc
abstract mixin class _$PurchaseProductModelCopyWith<$Res> implements $PurchaseProductModelCopyWith<$Res> {
  factory _$PurchaseProductModelCopyWith(_PurchaseProductModel value, $Res Function(_PurchaseProductModel) _then) = __$PurchaseProductModelCopyWithImpl;
@override @useResult
$Res call({
 String productId, int? count
});




}
/// @nodoc
class __$PurchaseProductModelCopyWithImpl<$Res>
    implements _$PurchaseProductModelCopyWith<$Res> {
  __$PurchaseProductModelCopyWithImpl(this._self, this._then);

  final _PurchaseProductModel _self;
  final $Res Function(_PurchaseProductModel) _then;

/// Create a copy of PurchaseProductModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? productId = null,Object? count = freezed,}) {
  return _then(_PurchaseProductModel(
productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String,count: freezed == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$TicketCountResponseModel {

 int get count;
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
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TicketCountResponseModel&&(identical(other.count, _this.count) || other.count == _this.count));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TicketCountResponseModel;
  return Object.hash(runtimeType,_this.count);
}

@override
String toString() {
  final _this = this as TicketCountResponseModel;
  return 'TicketCountResponseModel(count: ${_this.count})';
}


}

/// @nodoc
abstract mixin class $TicketCountResponseModelCopyWith<$Res>  {
  factory $TicketCountResponseModelCopyWith(TicketCountResponseModel value, $Res Function(TicketCountResponseModel) _then) = _$TicketCountResponseModelCopyWithImpl;
@useResult
$Res call({
 int count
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
@pragma('vm:prefer-inline') @override $Res call({Object? count = null,}) {
  return _then(TicketCountResponseModel(
count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int count)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TicketCountResponseModel() when $default != null:
return $default(_that.count);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int count)  $default,) {final _that = this;
switch (_that) {
case _TicketCountResponseModel():
return $default(_that.count);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int count)?  $default,) {final _that = this;
switch (_that) {
case _TicketCountResponseModel() when $default != null:
return $default(_that.count);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TicketCountResponseModel implements TicketCountResponseModel {
  const _TicketCountResponseModel({required this.count});
  factory _TicketCountResponseModel.fromJson(Map<String, dynamic> json) => _$TicketCountResponseModelFromJson(json);

@override final  int count;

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
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TicketCountResponseModel&&(identical(other.count, count) || other.count == count));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,count);
}

@override
String toString() {
    return 'TicketCountResponseModel(count: $count)';
}


}

/// @nodoc
abstract mixin class _$TicketCountResponseModelCopyWith<$Res> implements $TicketCountResponseModelCopyWith<$Res> {
  factory _$TicketCountResponseModelCopyWith(_TicketCountResponseModel value, $Res Function(_TicketCountResponseModel) _then) = __$TicketCountResponseModelCopyWithImpl;
@override @useResult
$Res call({
 int count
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
@override @pragma('vm:prefer-inline') $Res call({Object? count = null,}) {
  return _then(_TicketCountResponseModel(
count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$ApplePurchaseRequestModel {

 String get transactionId;
/// Create a copy of ApplePurchaseRequestModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ApplePurchaseRequestModelCopyWith<ApplePurchaseRequestModel> get copyWith => _$ApplePurchaseRequestModelCopyWithImpl<ApplePurchaseRequestModel>(this as ApplePurchaseRequestModel, _$identity);

  /// Serializes this ApplePurchaseRequestModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ApplePurchaseRequestModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ApplePurchaseRequestModel&&(identical(other.transactionId, _this.transactionId) || other.transactionId == _this.transactionId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ApplePurchaseRequestModel;
  return Object.hash(runtimeType,_this.transactionId);
}

@override
String toString() {
  final _this = this as ApplePurchaseRequestModel;
  return 'ApplePurchaseRequestModel(transactionId: ${_this.transactionId})';
}


}

/// @nodoc
abstract mixin class $ApplePurchaseRequestModelCopyWith<$Res>  {
  factory $ApplePurchaseRequestModelCopyWith(ApplePurchaseRequestModel value, $Res Function(ApplePurchaseRequestModel) _then) = _$ApplePurchaseRequestModelCopyWithImpl;
@useResult
$Res call({
 String transactionId
});




}
/// @nodoc
class _$ApplePurchaseRequestModelCopyWithImpl<$Res>
    implements $ApplePurchaseRequestModelCopyWith<$Res> {
  _$ApplePurchaseRequestModelCopyWithImpl(this._self, this._then);

  final ApplePurchaseRequestModel _self;
  final $Res Function(ApplePurchaseRequestModel) _then;

/// Create a copy of ApplePurchaseRequestModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? transactionId = null,}) {
  return _then(ApplePurchaseRequestModel(
transactionId: null == transactionId ? _self.transactionId : transactionId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ApplePurchaseRequestModel].
extension ApplePurchaseRequestModelPatterns on ApplePurchaseRequestModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ApplePurchaseRequestModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ApplePurchaseRequestModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ApplePurchaseRequestModel value)  $default,){
final _that = this;
switch (_that) {
case _ApplePurchaseRequestModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ApplePurchaseRequestModel value)?  $default,){
final _that = this;
switch (_that) {
case _ApplePurchaseRequestModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String transactionId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ApplePurchaseRequestModel() when $default != null:
return $default(_that.transactionId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String transactionId)  $default,) {final _that = this;
switch (_that) {
case _ApplePurchaseRequestModel():
return $default(_that.transactionId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String transactionId)?  $default,) {final _that = this;
switch (_that) {
case _ApplePurchaseRequestModel() when $default != null:
return $default(_that.transactionId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ApplePurchaseRequestModel implements ApplePurchaseRequestModel {
  const _ApplePurchaseRequestModel({required this.transactionId});
  factory _ApplePurchaseRequestModel.fromJson(Map<String, dynamic> json) => _$ApplePurchaseRequestModelFromJson(json);

@override final  String transactionId;

/// Create a copy of ApplePurchaseRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ApplePurchaseRequestModelCopyWith<_ApplePurchaseRequestModel> get copyWith => __$ApplePurchaseRequestModelCopyWithImpl<_ApplePurchaseRequestModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ApplePurchaseRequestModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ApplePurchaseRequestModel&&(identical(other.transactionId, transactionId) || other.transactionId == transactionId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,transactionId);
}

@override
String toString() {
    return 'ApplePurchaseRequestModel(transactionId: $transactionId)';
}


}

/// @nodoc
abstract mixin class _$ApplePurchaseRequestModelCopyWith<$Res> implements $ApplePurchaseRequestModelCopyWith<$Res> {
  factory _$ApplePurchaseRequestModelCopyWith(_ApplePurchaseRequestModel value, $Res Function(_ApplePurchaseRequestModel) _then) = __$ApplePurchaseRequestModelCopyWithImpl;
@override @useResult
$Res call({
 String transactionId
});




}
/// @nodoc
class __$ApplePurchaseRequestModelCopyWithImpl<$Res>
    implements _$ApplePurchaseRequestModelCopyWith<$Res> {
  __$ApplePurchaseRequestModelCopyWithImpl(this._self, this._then);

  final _ApplePurchaseRequestModel _self;
  final $Res Function(_ApplePurchaseRequestModel) _then;

/// Create a copy of ApplePurchaseRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? transactionId = null,}) {
  return _then(_ApplePurchaseRequestModel(
transactionId: null == transactionId ? _self.transactionId : transactionId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$GooglePurchaseRequestModel {

 String get productId; String get purchaseToken;
/// Create a copy of GooglePurchaseRequestModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GooglePurchaseRequestModelCopyWith<GooglePurchaseRequestModel> get copyWith => _$GooglePurchaseRequestModelCopyWithImpl<GooglePurchaseRequestModel>(this as GooglePurchaseRequestModel, _$identity);

  /// Serializes this GooglePurchaseRequestModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as GooglePurchaseRequestModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GooglePurchaseRequestModel&&(identical(other.productId, _this.productId) || other.productId == _this.productId)&&(identical(other.purchaseToken, _this.purchaseToken) || other.purchaseToken == _this.purchaseToken));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as GooglePurchaseRequestModel;
  return Object.hash(runtimeType,_this.productId,_this.purchaseToken);
}

@override
String toString() {
  final _this = this as GooglePurchaseRequestModel;
  return 'GooglePurchaseRequestModel(productId: ${_this.productId}, purchaseToken: ${_this.purchaseToken})';
}


}

/// @nodoc
abstract mixin class $GooglePurchaseRequestModelCopyWith<$Res>  {
  factory $GooglePurchaseRequestModelCopyWith(GooglePurchaseRequestModel value, $Res Function(GooglePurchaseRequestModel) _then) = _$GooglePurchaseRequestModelCopyWithImpl;
@useResult
$Res call({
 String productId, String purchaseToken
});




}
/// @nodoc
class _$GooglePurchaseRequestModelCopyWithImpl<$Res>
    implements $GooglePurchaseRequestModelCopyWith<$Res> {
  _$GooglePurchaseRequestModelCopyWithImpl(this._self, this._then);

  final GooglePurchaseRequestModel _self;
  final $Res Function(GooglePurchaseRequestModel) _then;

/// Create a copy of GooglePurchaseRequestModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? productId = null,Object? purchaseToken = null,}) {
  return _then(GooglePurchaseRequestModel(
productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String,purchaseToken: null == purchaseToken ? _self.purchaseToken : purchaseToken // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [GooglePurchaseRequestModel].
extension GooglePurchaseRequestModelPatterns on GooglePurchaseRequestModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GooglePurchaseRequestModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GooglePurchaseRequestModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GooglePurchaseRequestModel value)  $default,){
final _that = this;
switch (_that) {
case _GooglePurchaseRequestModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GooglePurchaseRequestModel value)?  $default,){
final _that = this;
switch (_that) {
case _GooglePurchaseRequestModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String productId,  String purchaseToken)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GooglePurchaseRequestModel() when $default != null:
return $default(_that.productId,_that.purchaseToken);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String productId,  String purchaseToken)  $default,) {final _that = this;
switch (_that) {
case _GooglePurchaseRequestModel():
return $default(_that.productId,_that.purchaseToken);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String productId,  String purchaseToken)?  $default,) {final _that = this;
switch (_that) {
case _GooglePurchaseRequestModel() when $default != null:
return $default(_that.productId,_that.purchaseToken);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GooglePurchaseRequestModel implements GooglePurchaseRequestModel {
  const _GooglePurchaseRequestModel({required this.productId, required this.purchaseToken});
  factory _GooglePurchaseRequestModel.fromJson(Map<String, dynamic> json) => _$GooglePurchaseRequestModelFromJson(json);

@override final  String productId;
@override final  String purchaseToken;

/// Create a copy of GooglePurchaseRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GooglePurchaseRequestModelCopyWith<_GooglePurchaseRequestModel> get copyWith => __$GooglePurchaseRequestModelCopyWithImpl<_GooglePurchaseRequestModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GooglePurchaseRequestModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GooglePurchaseRequestModel&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.purchaseToken, purchaseToken) || other.purchaseToken == purchaseToken));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,productId,purchaseToken);
}

@override
String toString() {
    return 'GooglePurchaseRequestModel(productId: $productId, purchaseToken: $purchaseToken)';
}


}

/// @nodoc
abstract mixin class _$GooglePurchaseRequestModelCopyWith<$Res> implements $GooglePurchaseRequestModelCopyWith<$Res> {
  factory _$GooglePurchaseRequestModelCopyWith(_GooglePurchaseRequestModel value, $Res Function(_GooglePurchaseRequestModel) _then) = __$GooglePurchaseRequestModelCopyWithImpl;
@override @useResult
$Res call({
 String productId, String purchaseToken
});




}
/// @nodoc
class __$GooglePurchaseRequestModelCopyWithImpl<$Res>
    implements _$GooglePurchaseRequestModelCopyWith<$Res> {
  __$GooglePurchaseRequestModelCopyWithImpl(this._self, this._then);

  final _GooglePurchaseRequestModel _self;
  final $Res Function(_GooglePurchaseRequestModel) _then;

/// Create a copy of GooglePurchaseRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? productId = null,Object? purchaseToken = null,}) {
  return _then(_GooglePurchaseRequestModel(
productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String,purchaseToken: null == purchaseToken ? _self.purchaseToken : purchaseToken // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$PurchaseVerificationResponseModel {

 String? get result; bool get finish;
/// Create a copy of PurchaseVerificationResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PurchaseVerificationResponseModelCopyWith<PurchaseVerificationResponseModel> get copyWith => _$PurchaseVerificationResponseModelCopyWithImpl<PurchaseVerificationResponseModel>(this as PurchaseVerificationResponseModel, _$identity);

  /// Serializes this PurchaseVerificationResponseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PurchaseVerificationResponseModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PurchaseVerificationResponseModel&&(identical(other.result, _this.result) || other.result == _this.result)&&(identical(other.finish, _this.finish) || other.finish == _this.finish));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PurchaseVerificationResponseModel;
  return Object.hash(runtimeType,_this.result,_this.finish);
}

@override
String toString() {
  final _this = this as PurchaseVerificationResponseModel;
  return 'PurchaseVerificationResponseModel(result: ${_this.result}, finish: ${_this.finish})';
}


}

/// @nodoc
abstract mixin class $PurchaseVerificationResponseModelCopyWith<$Res>  {
  factory $PurchaseVerificationResponseModelCopyWith(PurchaseVerificationResponseModel value, $Res Function(PurchaseVerificationResponseModel) _then) = _$PurchaseVerificationResponseModelCopyWithImpl;
@useResult
$Res call({
 String? result, bool finish
});




}
/// @nodoc
class _$PurchaseVerificationResponseModelCopyWithImpl<$Res>
    implements $PurchaseVerificationResponseModelCopyWith<$Res> {
  _$PurchaseVerificationResponseModelCopyWithImpl(this._self, this._then);

  final PurchaseVerificationResponseModel _self;
  final $Res Function(PurchaseVerificationResponseModel) _then;

/// Create a copy of PurchaseVerificationResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? result = freezed,Object? finish = null,}) {
  return _then(PurchaseVerificationResponseModel(
result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,finish: null == finish ? _self.finish : finish // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [PurchaseVerificationResponseModel].
extension PurchaseVerificationResponseModelPatterns on PurchaseVerificationResponseModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PurchaseVerificationResponseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PurchaseVerificationResponseModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PurchaseVerificationResponseModel value)  $default,){
final _that = this;
switch (_that) {
case _PurchaseVerificationResponseModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PurchaseVerificationResponseModel value)?  $default,){
final _that = this;
switch (_that) {
case _PurchaseVerificationResponseModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? result,  bool finish)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PurchaseVerificationResponseModel() when $default != null:
return $default(_that.result,_that.finish);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? result,  bool finish)  $default,) {final _that = this;
switch (_that) {
case _PurchaseVerificationResponseModel():
return $default(_that.result,_that.finish);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? result,  bool finish)?  $default,) {final _that = this;
switch (_that) {
case _PurchaseVerificationResponseModel() when $default != null:
return $default(_that.result,_that.finish);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PurchaseVerificationResponseModel implements PurchaseVerificationResponseModel {
  const _PurchaseVerificationResponseModel({this.result, this.finish = false});
  factory _PurchaseVerificationResponseModel.fromJson(Map<String, dynamic> json) => _$PurchaseVerificationResponseModelFromJson(json);

@override final  String? result;
@override@JsonKey() final  bool finish;

/// Create a copy of PurchaseVerificationResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PurchaseVerificationResponseModelCopyWith<_PurchaseVerificationResponseModel> get copyWith => __$PurchaseVerificationResponseModelCopyWithImpl<_PurchaseVerificationResponseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PurchaseVerificationResponseModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PurchaseVerificationResponseModel&&(identical(other.result, result) || other.result == result)&&(identical(other.finish, finish) || other.finish == finish));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,result,finish);
}

@override
String toString() {
    return 'PurchaseVerificationResponseModel(result: $result, finish: $finish)';
}


}

/// @nodoc
abstract mixin class _$PurchaseVerificationResponseModelCopyWith<$Res> implements $PurchaseVerificationResponseModelCopyWith<$Res> {
  factory _$PurchaseVerificationResponseModelCopyWith(_PurchaseVerificationResponseModel value, $Res Function(_PurchaseVerificationResponseModel) _then) = __$PurchaseVerificationResponseModelCopyWithImpl;
@override @useResult
$Res call({
 String? result, bool finish
});




}
/// @nodoc
class __$PurchaseVerificationResponseModelCopyWithImpl<$Res>
    implements _$PurchaseVerificationResponseModelCopyWith<$Res> {
  __$PurchaseVerificationResponseModelCopyWithImpl(this._self, this._then);

  final _PurchaseVerificationResponseModel _self;
  final $Res Function(_PurchaseVerificationResponseModel) _then;

/// Create a copy of PurchaseVerificationResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? result = freezed,Object? finish = null,}) {
  return _then(_PurchaseVerificationResponseModel(
result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,finish: null == finish ? _self.finish : finish // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
