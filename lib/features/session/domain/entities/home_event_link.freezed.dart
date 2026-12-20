// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'home_event_link.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$HomeEventLink {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeEventLink);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'HomeEventLink()';
}


}

/// @nodoc
class $HomeEventLinkCopyWith<$Res>  {
$HomeEventLinkCopyWith(HomeEventLink _, $Res Function(HomeEventLink) __);
}


/// Adds pattern-matching-related methods to [HomeEventLink].
extension HomeEventLinkPatterns on HomeEventLink {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( HomeEventInAppLink value)?  inApp,TResult Function( HomeEventExternalLink value)?  external,required TResult orElse(),}){
final _that = this;
switch (_that) {
case HomeEventInAppLink() when inApp != null:
return inApp(_that);case HomeEventExternalLink() when external != null:
return external(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( HomeEventInAppLink value)  inApp,required TResult Function( HomeEventExternalLink value)  external,}){
final _that = this;
switch (_that) {
case HomeEventInAppLink():
return inApp(_that);case HomeEventExternalLink():
return external(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( HomeEventInAppLink value)?  inApp,TResult? Function( HomeEventExternalLink value)?  external,}){
final _that = this;
switch (_that) {
case HomeEventInAppLink() when inApp != null:
return inApp(_that);case HomeEventExternalLink() when external != null:
return external(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String path)?  inApp,TResult Function( Uri uri)?  external,required TResult orElse(),}) {final _that = this;
switch (_that) {
case HomeEventInAppLink() when inApp != null:
return inApp(_that.path);case HomeEventExternalLink() when external != null:
return external(_that.uri);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String path)  inApp,required TResult Function( Uri uri)  external,}) {final _that = this;
switch (_that) {
case HomeEventInAppLink():
return inApp(_that.path);case HomeEventExternalLink():
return external(_that.uri);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String path)?  inApp,TResult? Function( Uri uri)?  external,}) {final _that = this;
switch (_that) {
case HomeEventInAppLink() when inApp != null:
return inApp(_that.path);case HomeEventExternalLink() when external != null:
return external(_that.uri);case _:
  return null;

}
}

}

/// @nodoc


class HomeEventInAppLink extends HomeEventLink {
  const HomeEventInAppLink(this.path): super._();
  

 final  String path;

/// Create a copy of HomeEventLink
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomeEventInAppLinkCopyWith<HomeEventInAppLink> get copyWith => _$HomeEventInAppLinkCopyWithImpl<HomeEventInAppLink>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeEventInAppLink&&(identical(other.path, path) || other.path == path));
}


@override
int get hashCode {
    return Object.hash(runtimeType,path);
}

@override
String toString() {
    return 'HomeEventLink.inApp(path: $path)';
}


}

/// @nodoc
abstract mixin class $HomeEventInAppLinkCopyWith<$Res> implements $HomeEventLinkCopyWith<$Res> {
  factory $HomeEventInAppLinkCopyWith(HomeEventInAppLink value, $Res Function(HomeEventInAppLink) _then) = _$HomeEventInAppLinkCopyWithImpl;
@useResult
$Res call({
 String path
});




}
/// @nodoc
class _$HomeEventInAppLinkCopyWithImpl<$Res>
    implements $HomeEventInAppLinkCopyWith<$Res> {
  _$HomeEventInAppLinkCopyWithImpl(this._self, this._then);

  final HomeEventInAppLink _self;
  final $Res Function(HomeEventInAppLink) _then;

/// Create a copy of HomeEventLink
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? path = null,}) {
  return _then(HomeEventInAppLink(
null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class HomeEventExternalLink extends HomeEventLink {
  const HomeEventExternalLink(this.uri): super._();
  

 final  Uri uri;

/// Create a copy of HomeEventLink
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomeEventExternalLinkCopyWith<HomeEventExternalLink> get copyWith => _$HomeEventExternalLinkCopyWithImpl<HomeEventExternalLink>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeEventExternalLink&&(identical(other.uri, uri) || other.uri == uri));
}


@override
int get hashCode {
    return Object.hash(runtimeType,uri);
}

@override
String toString() {
    return 'HomeEventLink.external(uri: $uri)';
}


}

/// @nodoc
abstract mixin class $HomeEventExternalLinkCopyWith<$Res> implements $HomeEventLinkCopyWith<$Res> {
  factory $HomeEventExternalLinkCopyWith(HomeEventExternalLink value, $Res Function(HomeEventExternalLink) _then) = _$HomeEventExternalLinkCopyWithImpl;
@useResult
$Res call({
 Uri uri
});




}
/// @nodoc
class _$HomeEventExternalLinkCopyWithImpl<$Res>
    implements $HomeEventExternalLinkCopyWith<$Res> {
  _$HomeEventExternalLinkCopyWithImpl(this._self, this._then);

  final HomeEventExternalLink _self;
  final $Res Function(HomeEventExternalLink) _then;

/// Create a copy of HomeEventLink
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? uri = null,}) {
  return _then(HomeEventExternalLink(
null == uri ? _self.uri : uri // ignore: cast_nullable_to_non_nullable
as Uri,
  ));
}


}

// dart format on
