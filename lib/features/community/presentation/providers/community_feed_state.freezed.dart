// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'community_feed_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CommunityFeedState {

 List<CommunityPostEntity> get items;/// 다음 요청에 그대로 실을 커서. 첫 페이지만 받은 직후에는 서버가 준
/// `nextCursor`가 들어 있고, 더 없으면 null이다.
 String? get nextCursor; bool get hasMore; bool get isLoadingMore;/// 거리순 조회에 쓴 기준 좌표. 첫 페이지에서 한 번 구해 `loadMore`가
/// 그대로 재사용한다 — 페이지를 넘길 때마다 GPS를 켜지 않기 위해서다.
/// 서버가 커서에 좌표를 담지 않으므로(사용자가 이동해도 커서가 막히지
/// 않게) 같은 값을 계속 써도 계약에 어긋나지 않는다.
/// 거리순이 아니면 null이다.
 double? get latitude; double? get longitude;/// 이 목록을 서버에서 받아온 시각.
///
/// 유효 시간이 지났는지 판정하는 기준이다. `loadMore`로 페이지를 이어붙이는
/// 것은 "다시 받아온 것"이 아니므로 갱신하지 않는다.
 DateTime get fetchedAt;
/// Create a copy of CommunityFeedState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommunityFeedStateCopyWith<CommunityFeedState> get copyWith => _$CommunityFeedStateCopyWithImpl<CommunityFeedState>(this as CommunityFeedState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CommunityFeedState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CommunityFeedState&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.nextCursor, _this.nextCursor) || other.nextCursor == _this.nextCursor)&&(identical(other.hasMore, _this.hasMore) || other.hasMore == _this.hasMore)&&(identical(other.isLoadingMore, _this.isLoadingMore) || other.isLoadingMore == _this.isLoadingMore)&&(identical(other.latitude, _this.latitude) || other.latitude == _this.latitude)&&(identical(other.longitude, _this.longitude) || other.longitude == _this.longitude)&&(identical(other.fetchedAt, _this.fetchedAt) || other.fetchedAt == _this.fetchedAt));
}


@override
int get hashCode {
  final _this = this as CommunityFeedState;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.items),_this.nextCursor,_this.hasMore,_this.isLoadingMore,_this.latitude,_this.longitude,_this.fetchedAt);
}

@override
String toString() {
  final _this = this as CommunityFeedState;
  return 'CommunityFeedState(items: ${_this.items}, nextCursor: ${_this.nextCursor}, hasMore: ${_this.hasMore}, isLoadingMore: ${_this.isLoadingMore}, latitude: ${_this.latitude}, longitude: ${_this.longitude}, fetchedAt: ${_this.fetchedAt})';
}


}

/// @nodoc
abstract mixin class $CommunityFeedStateCopyWith<$Res>  {
  factory $CommunityFeedStateCopyWith(CommunityFeedState value, $Res Function(CommunityFeedState) _then) = _$CommunityFeedStateCopyWithImpl;
@useResult
$Res call({
 List<CommunityPostEntity> items, String? nextCursor, bool hasMore, bool isLoadingMore, double? latitude, double? longitude, DateTime fetchedAt
});




}
/// @nodoc
class _$CommunityFeedStateCopyWithImpl<$Res>
    implements $CommunityFeedStateCopyWith<$Res> {
  _$CommunityFeedStateCopyWithImpl(this._self, this._then);

  final CommunityFeedState _self;
  final $Res Function(CommunityFeedState) _then;

/// Create a copy of CommunityFeedState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? nextCursor = freezed,Object? hasMore = null,Object? isLoadingMore = null,Object? latitude = freezed,Object? longitude = freezed,Object? fetchedAt = null,}) {
  return _then(CommunityFeedState(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<CommunityPostEntity>,nextCursor: freezed == nextCursor ? _self.nextCursor : nextCursor // ignore: cast_nullable_to_non_nullable
as String?,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,isLoadingMore: null == isLoadingMore ? _self.isLoadingMore : isLoadingMore // ignore: cast_nullable_to_non_nullable
as bool,latitude: freezed == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double?,longitude: freezed == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double?,fetchedAt: null == fetchedAt ? _self.fetchedAt : fetchedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [CommunityFeedState].
extension CommunityFeedStatePatterns on CommunityFeedState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CommunityFeedState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CommunityFeedState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CommunityFeedState value)  $default,){
final _that = this;
switch (_that) {
case _CommunityFeedState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CommunityFeedState value)?  $default,){
final _that = this;
switch (_that) {
case _CommunityFeedState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<CommunityPostEntity> items,  String? nextCursor,  bool hasMore,  bool isLoadingMore,  double? latitude,  double? longitude,  DateTime fetchedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CommunityFeedState() when $default != null:
return $default(_that.items,_that.nextCursor,_that.hasMore,_that.isLoadingMore,_that.latitude,_that.longitude,_that.fetchedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<CommunityPostEntity> items,  String? nextCursor,  bool hasMore,  bool isLoadingMore,  double? latitude,  double? longitude,  DateTime fetchedAt)  $default,) {final _that = this;
switch (_that) {
case _CommunityFeedState():
return $default(_that.items,_that.nextCursor,_that.hasMore,_that.isLoadingMore,_that.latitude,_that.longitude,_that.fetchedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<CommunityPostEntity> items,  String? nextCursor,  bool hasMore,  bool isLoadingMore,  double? latitude,  double? longitude,  DateTime fetchedAt)?  $default,) {final _that = this;
switch (_that) {
case _CommunityFeedState() when $default != null:
return $default(_that.items,_that.nextCursor,_that.hasMore,_that.isLoadingMore,_that.latitude,_that.longitude,_that.fetchedAt);case _:
  return null;

}
}

}

/// @nodoc


class _CommunityFeedState implements CommunityFeedState {
  const _CommunityFeedState({required  List<CommunityPostEntity> items, required this.nextCursor, required this.hasMore, this.isLoadingMore = false, this.latitude, this.longitude, required this.fetchedAt}): _items = items;
  

 final  List<CommunityPostEntity> _items;
@override List<CommunityPostEntity> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

/// 다음 요청에 그대로 실을 커서. 첫 페이지만 받은 직후에는 서버가 준
/// `nextCursor`가 들어 있고, 더 없으면 null이다.
@override final  String? nextCursor;
@override final  bool hasMore;
@override@JsonKey() final  bool isLoadingMore;
/// 거리순 조회에 쓴 기준 좌표. 첫 페이지에서 한 번 구해 `loadMore`가
/// 그대로 재사용한다 — 페이지를 넘길 때마다 GPS를 켜지 않기 위해서다.
/// 서버가 커서에 좌표를 담지 않으므로(사용자가 이동해도 커서가 막히지
/// 않게) 같은 값을 계속 써도 계약에 어긋나지 않는다.
/// 거리순이 아니면 null이다.
@override final  double? latitude;
@override final  double? longitude;
/// 이 목록을 서버에서 받아온 시각.
///
/// 유효 시간이 지났는지 판정하는 기준이다. `loadMore`로 페이지를 이어붙이는
/// 것은 "다시 받아온 것"이 아니므로 갱신하지 않는다.
@override final  DateTime fetchedAt;

/// Create a copy of CommunityFeedState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CommunityFeedStateCopyWith<_CommunityFeedState> get copyWith => __$CommunityFeedStateCopyWithImpl<_CommunityFeedState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CommunityFeedState&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.nextCursor, nextCursor) || other.nextCursor == nextCursor)&&(identical(other.hasMore, hasMore) || other.hasMore == hasMore)&&(identical(other.isLoadingMore, isLoadingMore) || other.isLoadingMore == isLoadingMore)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.fetchedAt, fetchedAt) || other.fetchedAt == fetchedAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),nextCursor,hasMore,isLoadingMore,latitude,longitude,fetchedAt);
}

@override
String toString() {
    return 'CommunityFeedState(items: $items, nextCursor: $nextCursor, hasMore: $hasMore, isLoadingMore: $isLoadingMore, latitude: $latitude, longitude: $longitude, fetchedAt: $fetchedAt)';
}


}

/// @nodoc
abstract mixin class _$CommunityFeedStateCopyWith<$Res> implements $CommunityFeedStateCopyWith<$Res> {
  factory _$CommunityFeedStateCopyWith(_CommunityFeedState value, $Res Function(_CommunityFeedState) _then) = __$CommunityFeedStateCopyWithImpl;
@override @useResult
$Res call({
 List<CommunityPostEntity> items, String? nextCursor, bool hasMore, bool isLoadingMore, double? latitude, double? longitude, DateTime fetchedAt
});




}
/// @nodoc
class __$CommunityFeedStateCopyWithImpl<$Res>
    implements _$CommunityFeedStateCopyWith<$Res> {
  __$CommunityFeedStateCopyWithImpl(this._self, this._then);

  final _CommunityFeedState _self;
  final $Res Function(_CommunityFeedState) _then;

/// Create a copy of CommunityFeedState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? nextCursor = freezed,Object? hasMore = null,Object? isLoadingMore = null,Object? latitude = freezed,Object? longitude = freezed,Object? fetchedAt = null,}) {
  return _then(_CommunityFeedState(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<CommunityPostEntity>,nextCursor: freezed == nextCursor ? _self.nextCursor : nextCursor // ignore: cast_nullable_to_non_nullable
as String?,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,isLoadingMore: null == isLoadingMore ? _self.isLoadingMore : isLoadingMore // ignore: cast_nullable_to_non_nullable
as bool,latitude: freezed == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double?,longitude: freezed == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double?,fetchedAt: null == fetchedAt ? _self.fetchedAt : fetchedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
