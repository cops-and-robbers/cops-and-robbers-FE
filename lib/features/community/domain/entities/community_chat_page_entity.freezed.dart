// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'community_chat_page_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CommunityChatPageEntity {

 List<CommunityChatMessageEntity> get messages; int? get nextCursor; bool get hasNext;
/// Create a copy of CommunityChatPageEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommunityChatPageEntityCopyWith<CommunityChatPageEntity> get copyWith => _$CommunityChatPageEntityCopyWithImpl<CommunityChatPageEntity>(this as CommunityChatPageEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CommunityChatPageEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CommunityChatPageEntity&&const DeepCollectionEquality().equals(other.messages, _this.messages)&&(identical(other.nextCursor, _this.nextCursor) || other.nextCursor == _this.nextCursor)&&(identical(other.hasNext, _this.hasNext) || other.hasNext == _this.hasNext));
}


@override
int get hashCode {
  final _this = this as CommunityChatPageEntity;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.messages),_this.nextCursor,_this.hasNext);
}

@override
String toString() {
  final _this = this as CommunityChatPageEntity;
  return 'CommunityChatPageEntity(messages: ${_this.messages}, nextCursor: ${_this.nextCursor}, hasNext: ${_this.hasNext})';
}


}

/// @nodoc
abstract mixin class $CommunityChatPageEntityCopyWith<$Res>  {
  factory $CommunityChatPageEntityCopyWith(CommunityChatPageEntity value, $Res Function(CommunityChatPageEntity) _then) = _$CommunityChatPageEntityCopyWithImpl;
@useResult
$Res call({
 List<CommunityChatMessageEntity> messages, int? nextCursor, bool hasNext
});




}
/// @nodoc
class _$CommunityChatPageEntityCopyWithImpl<$Res>
    implements $CommunityChatPageEntityCopyWith<$Res> {
  _$CommunityChatPageEntityCopyWithImpl(this._self, this._then);

  final CommunityChatPageEntity _self;
  final $Res Function(CommunityChatPageEntity) _then;

/// Create a copy of CommunityChatPageEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? messages = null,Object? nextCursor = freezed,Object? hasNext = null,}) {
  return _then(CommunityChatPageEntity(
messages: null == messages ? _self.messages : messages // ignore: cast_nullable_to_non_nullable
as List<CommunityChatMessageEntity>,nextCursor: freezed == nextCursor ? _self.nextCursor : nextCursor // ignore: cast_nullable_to_non_nullable
as int?,hasNext: null == hasNext ? _self.hasNext : hasNext // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [CommunityChatPageEntity].
extension CommunityChatPageEntityPatterns on CommunityChatPageEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CommunityChatPageEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CommunityChatPageEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CommunityChatPageEntity value)  $default,){
final _that = this;
switch (_that) {
case _CommunityChatPageEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CommunityChatPageEntity value)?  $default,){
final _that = this;
switch (_that) {
case _CommunityChatPageEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<CommunityChatMessageEntity> messages,  int? nextCursor,  bool hasNext)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CommunityChatPageEntity() when $default != null:
return $default(_that.messages,_that.nextCursor,_that.hasNext);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<CommunityChatMessageEntity> messages,  int? nextCursor,  bool hasNext)  $default,) {final _that = this;
switch (_that) {
case _CommunityChatPageEntity():
return $default(_that.messages,_that.nextCursor,_that.hasNext);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<CommunityChatMessageEntity> messages,  int? nextCursor,  bool hasNext)?  $default,) {final _that = this;
switch (_that) {
case _CommunityChatPageEntity() when $default != null:
return $default(_that.messages,_that.nextCursor,_that.hasNext);case _:
  return null;

}
}

}

/// @nodoc


class _CommunityChatPageEntity implements CommunityChatPageEntity {
  const _CommunityChatPageEntity({required  List<CommunityChatMessageEntity> messages, required this.nextCursor, required this.hasNext}): _messages = messages;
  

 final  List<CommunityChatMessageEntity> _messages;
@override List<CommunityChatMessageEntity> get messages {
  if (_messages is EqualUnmodifiableListView) return _messages;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_messages);
}

@override final  int? nextCursor;
@override final  bool hasNext;

/// Create a copy of CommunityChatPageEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CommunityChatPageEntityCopyWith<_CommunityChatPageEntity> get copyWith => __$CommunityChatPageEntityCopyWithImpl<_CommunityChatPageEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CommunityChatPageEntity&&const DeepCollectionEquality().equals(other.messages, _messages)&&(identical(other.nextCursor, nextCursor) || other.nextCursor == nextCursor)&&(identical(other.hasNext, hasNext) || other.hasNext == hasNext));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_messages),nextCursor,hasNext);
}

@override
String toString() {
    return 'CommunityChatPageEntity(messages: $messages, nextCursor: $nextCursor, hasNext: $hasNext)';
}


}

/// @nodoc
abstract mixin class _$CommunityChatPageEntityCopyWith<$Res> implements $CommunityChatPageEntityCopyWith<$Res> {
  factory _$CommunityChatPageEntityCopyWith(_CommunityChatPageEntity value, $Res Function(_CommunityChatPageEntity) _then) = __$CommunityChatPageEntityCopyWithImpl;
@override @useResult
$Res call({
 List<CommunityChatMessageEntity> messages, int? nextCursor, bool hasNext
});




}
/// @nodoc
class __$CommunityChatPageEntityCopyWithImpl<$Res>
    implements _$CommunityChatPageEntityCopyWith<$Res> {
  __$CommunityChatPageEntityCopyWithImpl(this._self, this._then);

  final _CommunityChatPageEntity _self;
  final $Res Function(_CommunityChatPageEntity) _then;

/// Create a copy of CommunityChatPageEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? messages = null,Object? nextCursor = freezed,Object? hasNext = null,}) {
  return _then(_CommunityChatPageEntity(
messages: null == messages ? _self._messages : messages // ignore: cast_nullable_to_non_nullable
as List<CommunityChatMessageEntity>,nextCursor: freezed == nextCursor ? _self.nextCursor : nextCursor // ignore: cast_nullable_to_non_nullable
as int?,hasNext: null == hasNext ? _self.hasNext : hasNext // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
