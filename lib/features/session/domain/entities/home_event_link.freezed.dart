// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'home_event_link.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$HomeEventLink {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String path) inApp,
    required TResult Function(Uri uri) external,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String path)? inApp,
    TResult? Function(Uri uri)? external,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String path)? inApp,
    TResult Function(Uri uri)? external,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(HomeEventInAppLink value) inApp,
    required TResult Function(HomeEventExternalLink value) external,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(HomeEventInAppLink value)? inApp,
    TResult? Function(HomeEventExternalLink value)? external,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(HomeEventInAppLink value)? inApp,
    TResult Function(HomeEventExternalLink value)? external,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $HomeEventLinkCopyWith<$Res> {
  factory $HomeEventLinkCopyWith(
    HomeEventLink value,
    $Res Function(HomeEventLink) then,
  ) = _$HomeEventLinkCopyWithImpl<$Res, HomeEventLink>;
}

/// @nodoc
class _$HomeEventLinkCopyWithImpl<$Res, $Val extends HomeEventLink>
    implements $HomeEventLinkCopyWith<$Res> {
  _$HomeEventLinkCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of HomeEventLink
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$HomeEventInAppLinkImplCopyWith<$Res> {
  factory _$$HomeEventInAppLinkImplCopyWith(
    _$HomeEventInAppLinkImpl value,
    $Res Function(_$HomeEventInAppLinkImpl) then,
  ) = __$$HomeEventInAppLinkImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String path});
}

/// @nodoc
class __$$HomeEventInAppLinkImplCopyWithImpl<$Res>
    extends _$HomeEventLinkCopyWithImpl<$Res, _$HomeEventInAppLinkImpl>
    implements _$$HomeEventInAppLinkImplCopyWith<$Res> {
  __$$HomeEventInAppLinkImplCopyWithImpl(
    _$HomeEventInAppLinkImpl _value,
    $Res Function(_$HomeEventInAppLinkImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of HomeEventLink
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? path = null}) {
    return _then(
      _$HomeEventInAppLinkImpl(
        null == path
            ? _value.path
            : path // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

class _$HomeEventInAppLinkImpl extends HomeEventInAppLink {
  const _$HomeEventInAppLinkImpl(this.path) : super._();

  @override
  final String path;

  @override
  String toString() {
    return 'HomeEventLink.inApp(path: $path)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$HomeEventInAppLinkImpl &&
            (identical(other.path, path) || other.path == path));
  }

  @override
  int get hashCode => Object.hash(runtimeType, path);

  /// Create a copy of HomeEventLink
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$HomeEventInAppLinkImplCopyWith<_$HomeEventInAppLinkImpl> get copyWith =>
      __$$HomeEventInAppLinkImplCopyWithImpl<_$HomeEventInAppLinkImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String path) inApp,
    required TResult Function(Uri uri) external,
  }) {
    return inApp(path);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String path)? inApp,
    TResult? Function(Uri uri)? external,
  }) {
    return inApp?.call(path);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String path)? inApp,
    TResult Function(Uri uri)? external,
    required TResult orElse(),
  }) {
    if (inApp != null) {
      return inApp(path);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(HomeEventInAppLink value) inApp,
    required TResult Function(HomeEventExternalLink value) external,
  }) {
    return inApp(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(HomeEventInAppLink value)? inApp,
    TResult? Function(HomeEventExternalLink value)? external,
  }) {
    return inApp?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(HomeEventInAppLink value)? inApp,
    TResult Function(HomeEventExternalLink value)? external,
    required TResult orElse(),
  }) {
    if (inApp != null) {
      return inApp(this);
    }
    return orElse();
  }
}

abstract class HomeEventInAppLink extends HomeEventLink {
  const factory HomeEventInAppLink(final String path) =
      _$HomeEventInAppLinkImpl;
  const HomeEventInAppLink._() : super._();

  String get path;

  /// Create a copy of HomeEventLink
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$HomeEventInAppLinkImplCopyWith<_$HomeEventInAppLinkImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$HomeEventExternalLinkImplCopyWith<$Res> {
  factory _$$HomeEventExternalLinkImplCopyWith(
    _$HomeEventExternalLinkImpl value,
    $Res Function(_$HomeEventExternalLinkImpl) then,
  ) = __$$HomeEventExternalLinkImplCopyWithImpl<$Res>;
  @useResult
  $Res call({Uri uri});
}

/// @nodoc
class __$$HomeEventExternalLinkImplCopyWithImpl<$Res>
    extends _$HomeEventLinkCopyWithImpl<$Res, _$HomeEventExternalLinkImpl>
    implements _$$HomeEventExternalLinkImplCopyWith<$Res> {
  __$$HomeEventExternalLinkImplCopyWithImpl(
    _$HomeEventExternalLinkImpl _value,
    $Res Function(_$HomeEventExternalLinkImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of HomeEventLink
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? uri = null}) {
    return _then(
      _$HomeEventExternalLinkImpl(
        null == uri
            ? _value.uri
            : uri // ignore: cast_nullable_to_non_nullable
                  as Uri,
      ),
    );
  }
}

/// @nodoc

class _$HomeEventExternalLinkImpl extends HomeEventExternalLink {
  const _$HomeEventExternalLinkImpl(this.uri) : super._();

  @override
  final Uri uri;

  @override
  String toString() {
    return 'HomeEventLink.external(uri: $uri)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$HomeEventExternalLinkImpl &&
            (identical(other.uri, uri) || other.uri == uri));
  }

  @override
  int get hashCode => Object.hash(runtimeType, uri);

  /// Create a copy of HomeEventLink
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$HomeEventExternalLinkImplCopyWith<_$HomeEventExternalLinkImpl>
  get copyWith =>
      __$$HomeEventExternalLinkImplCopyWithImpl<_$HomeEventExternalLinkImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String path) inApp,
    required TResult Function(Uri uri) external,
  }) {
    return external(uri);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String path)? inApp,
    TResult? Function(Uri uri)? external,
  }) {
    return external?.call(uri);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String path)? inApp,
    TResult Function(Uri uri)? external,
    required TResult orElse(),
  }) {
    if (external != null) {
      return external(uri);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(HomeEventInAppLink value) inApp,
    required TResult Function(HomeEventExternalLink value) external,
  }) {
    return external(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(HomeEventInAppLink value)? inApp,
    TResult? Function(HomeEventExternalLink value)? external,
  }) {
    return external?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(HomeEventInAppLink value)? inApp,
    TResult Function(HomeEventExternalLink value)? external,
    required TResult orElse(),
  }) {
    if (external != null) {
      return external(this);
    }
    return orElse();
  }
}

abstract class HomeEventExternalLink extends HomeEventLink {
  const factory HomeEventExternalLink(final Uri uri) =
      _$HomeEventExternalLinkImpl;
  const HomeEventExternalLink._() : super._();

  Uri get uri;

  /// Create a copy of HomeEventLink
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$HomeEventExternalLinkImplCopyWith<_$HomeEventExternalLinkImpl>
  get copyWith => throw _privateConstructorUsedError;
}
