// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'community_scrap_provider.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CommunityScrapState {

 List<CommunityPostEntity> get items; int? get nextCursor; bool get hasMore; bool get isLoadingMore;
/// Create a copy of CommunityScrapState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommunityScrapStateCopyWith<CommunityScrapState> get copyWith => _$CommunityScrapStateCopyWithImpl<CommunityScrapState>(this as CommunityScrapState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CommunityScrapState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CommunityScrapState&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.nextCursor, _this.nextCursor) || other.nextCursor == _this.nextCursor)&&(identical(other.hasMore, _this.hasMore) || other.hasMore == _this.hasMore)&&(identical(other.isLoadingMore, _this.isLoadingMore) || other.isLoadingMore == _this.isLoadingMore));
}


@override
int get hashCode {
  final _this = this as CommunityScrapState;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.items),_this.nextCursor,_this.hasMore,_this.isLoadingMore);
}

@override
String toString() {
  final _this = this as CommunityScrapState;
  return 'CommunityScrapState(items: ${_this.items}, nextCursor: ${_this.nextCursor}, hasMore: ${_this.hasMore}, isLoadingMore: ${_this.isLoadingMore})';
}


}

/// @nodoc
abstract mixin class $CommunityScrapStateCopyWith<$Res>  {
  factory $CommunityScrapStateCopyWith(CommunityScrapState value, $Res Function(CommunityScrapState) _then) = _$CommunityScrapStateCopyWithImpl;
@useResult
$Res call({
 List<CommunityPostEntity> items, int? nextCursor, bool hasMore, bool isLoadingMore
});




}
/// @nodoc
class _$CommunityScrapStateCopyWithImpl<$Res>
    implements $CommunityScrapStateCopyWith<$Res> {
  _$CommunityScrapStateCopyWithImpl(this._self, this._then);

  final CommunityScrapState _self;
  final $Res Function(CommunityScrapState) _then;

/// Create a copy of CommunityScrapState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? nextCursor = freezed,Object? hasMore = null,Object? isLoadingMore = null,}) {
  return _then(CommunityScrapState(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<CommunityPostEntity>,nextCursor: freezed == nextCursor ? _self.nextCursor : nextCursor // ignore: cast_nullable_to_non_nullable
as int?,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,isLoadingMore: null == isLoadingMore ? _self.isLoadingMore : isLoadingMore // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [CommunityScrapState].
extension CommunityScrapStatePatterns on CommunityScrapState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CommunityScrapState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CommunityScrapState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CommunityScrapState value)  $default,){
final _that = this;
switch (_that) {
case _CommunityScrapState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CommunityScrapState value)?  $default,){
final _that = this;
switch (_that) {
case _CommunityScrapState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<CommunityPostEntity> items,  int? nextCursor,  bool hasMore,  bool isLoadingMore)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CommunityScrapState() when $default != null:
return $default(_that.items,_that.nextCursor,_that.hasMore,_that.isLoadingMore);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<CommunityPostEntity> items,  int? nextCursor,  bool hasMore,  bool isLoadingMore)  $default,) {final _that = this;
switch (_that) {
case _CommunityScrapState():
return $default(_that.items,_that.nextCursor,_that.hasMore,_that.isLoadingMore);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<CommunityPostEntity> items,  int? nextCursor,  bool hasMore,  bool isLoadingMore)?  $default,) {final _that = this;
switch (_that) {
case _CommunityScrapState() when $default != null:
return $default(_that.items,_that.nextCursor,_that.hasMore,_that.isLoadingMore);case _:
  return null;

}
}

}

/// @nodoc


class _CommunityScrapState implements CommunityScrapState {
  const _CommunityScrapState({required  List<CommunityPostEntity> items, required this.nextCursor, required this.hasMore, this.isLoadingMore = false}): _items = items;
  

 final  List<CommunityPostEntity> _items;
@override List<CommunityPostEntity> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override final  int? nextCursor;
@override final  bool hasMore;
@override@JsonKey() final  bool isLoadingMore;

/// Create a copy of CommunityScrapState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CommunityScrapStateCopyWith<_CommunityScrapState> get copyWith => __$CommunityScrapStateCopyWithImpl<_CommunityScrapState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CommunityScrapState&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.nextCursor, nextCursor) || other.nextCursor == nextCursor)&&(identical(other.hasMore, hasMore) || other.hasMore == hasMore)&&(identical(other.isLoadingMore, isLoadingMore) || other.isLoadingMore == isLoadingMore));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),nextCursor,hasMore,isLoadingMore);
}

@override
String toString() {
    return 'CommunityScrapState(items: $items, nextCursor: $nextCursor, hasMore: $hasMore, isLoadingMore: $isLoadingMore)';
}


}

/// @nodoc
abstract mixin class _$CommunityScrapStateCopyWith<$Res> implements $CommunityScrapStateCopyWith<$Res> {
  factory _$CommunityScrapStateCopyWith(_CommunityScrapState value, $Res Function(_CommunityScrapState) _then) = __$CommunityScrapStateCopyWithImpl;
@override @useResult
$Res call({
 List<CommunityPostEntity> items, int? nextCursor, bool hasMore, bool isLoadingMore
});




}
/// @nodoc
class __$CommunityScrapStateCopyWithImpl<$Res>
    implements _$CommunityScrapStateCopyWith<$Res> {
  __$CommunityScrapStateCopyWithImpl(this._self, this._then);

  final _CommunityScrapState _self;
  final $Res Function(_CommunityScrapState) _then;

/// Create a copy of CommunityScrapState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? nextCursor = freezed,Object? hasMore = null,Object? isLoadingMore = null,}) {
  return _then(_CommunityScrapState(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<CommunityPostEntity>,nextCursor: freezed == nextCursor ? _self.nextCursor : nextCursor // ignore: cast_nullable_to_non_nullable
as int?,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,isLoadingMore: null == isLoadingMore ? _self.isLoadingMore : isLoadingMore // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
