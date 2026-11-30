// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'home_event_modal.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$LocalizedText {
  Map<String, String> get values => throw _privateConstructorUsedError;

  /// Create a copy of LocalizedText
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LocalizedTextCopyWith<LocalizedText> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LocalizedTextCopyWith<$Res> {
  factory $LocalizedTextCopyWith(
    LocalizedText value,
    $Res Function(LocalizedText) then,
  ) = _$LocalizedTextCopyWithImpl<$Res, LocalizedText>;
  @useResult
  $Res call({Map<String, String> values});
}

/// @nodoc
class _$LocalizedTextCopyWithImpl<$Res, $Val extends LocalizedText>
    implements $LocalizedTextCopyWith<$Res> {
  _$LocalizedTextCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LocalizedText
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? values = null}) {
    return _then(
      _value.copyWith(
            values: null == values
                ? _value.values
                : values // ignore: cast_nullable_to_non_nullable
                      as Map<String, String>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$LocalizedTextImplCopyWith<$Res>
    implements $LocalizedTextCopyWith<$Res> {
  factory _$$LocalizedTextImplCopyWith(
    _$LocalizedTextImpl value,
    $Res Function(_$LocalizedTextImpl) then,
  ) = __$$LocalizedTextImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({Map<String, String> values});
}

/// @nodoc
class __$$LocalizedTextImplCopyWithImpl<$Res>
    extends _$LocalizedTextCopyWithImpl<$Res, _$LocalizedTextImpl>
    implements _$$LocalizedTextImplCopyWith<$Res> {
  __$$LocalizedTextImplCopyWithImpl(
    _$LocalizedTextImpl _value,
    $Res Function(_$LocalizedTextImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of LocalizedText
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? values = null}) {
    return _then(
      _$LocalizedTextImpl(
        null == values
            ? _value._values
            : values // ignore: cast_nullable_to_non_nullable
                  as Map<String, String>,
      ),
    );
  }
}

/// @nodoc

class _$LocalizedTextImpl extends _LocalizedText {
  const _$LocalizedTextImpl(final Map<String, String> values)
    : _values = values,
      super._();

  final Map<String, String> _values;
  @override
  Map<String, String> get values {
    if (_values is EqualUnmodifiableMapView) return _values;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_values);
  }

  @override
  String toString() {
    return 'LocalizedText(values: $values)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LocalizedTextImpl &&
            const DeepCollectionEquality().equals(other._values, _values));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_values));

  /// Create a copy of LocalizedText
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LocalizedTextImplCopyWith<_$LocalizedTextImpl> get copyWith =>
      __$$LocalizedTextImplCopyWithImpl<_$LocalizedTextImpl>(this, _$identity);
}

abstract class _LocalizedText extends LocalizedText {
  const factory _LocalizedText(final Map<String, String> values) =
      _$LocalizedTextImpl;
  const _LocalizedText._() : super._();

  @override
  Map<String, String> get values;

  /// Create a copy of LocalizedText
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LocalizedTextImplCopyWith<_$LocalizedTextImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$HomeEventButton {
  /// 버튼 글자. 그림형(poster)은 그림을 누르면 이동하므로 비어도 된다
  LocalizedText get label => throw _privateConstructorUsedError;

  /// 눌렀을 때 갈 곳
  HomeEventLink get link => throw _privateConstructorUsedError;

  /// Create a copy of HomeEventButton
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $HomeEventButtonCopyWith<HomeEventButton> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $HomeEventButtonCopyWith<$Res> {
  factory $HomeEventButtonCopyWith(
    HomeEventButton value,
    $Res Function(HomeEventButton) then,
  ) = _$HomeEventButtonCopyWithImpl<$Res, HomeEventButton>;
  @useResult
  $Res call({LocalizedText label, HomeEventLink link});

  $LocalizedTextCopyWith<$Res> get label;
  $HomeEventLinkCopyWith<$Res> get link;
}

/// @nodoc
class _$HomeEventButtonCopyWithImpl<$Res, $Val extends HomeEventButton>
    implements $HomeEventButtonCopyWith<$Res> {
  _$HomeEventButtonCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of HomeEventButton
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? label = null, Object? link = null}) {
    return _then(
      _value.copyWith(
            label: null == label
                ? _value.label
                : label // ignore: cast_nullable_to_non_nullable
                      as LocalizedText,
            link: null == link
                ? _value.link
                : link // ignore: cast_nullable_to_non_nullable
                      as HomeEventLink,
          )
          as $Val,
    );
  }

  /// Create a copy of HomeEventButton
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $LocalizedTextCopyWith<$Res> get label {
    return $LocalizedTextCopyWith<$Res>(_value.label, (value) {
      return _then(_value.copyWith(label: value) as $Val);
    });
  }

  /// Create a copy of HomeEventButton
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $HomeEventLinkCopyWith<$Res> get link {
    return $HomeEventLinkCopyWith<$Res>(_value.link, (value) {
      return _then(_value.copyWith(link: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$HomeEventButtonImplCopyWith<$Res>
    implements $HomeEventButtonCopyWith<$Res> {
  factory _$$HomeEventButtonImplCopyWith(
    _$HomeEventButtonImpl value,
    $Res Function(_$HomeEventButtonImpl) then,
  ) = __$$HomeEventButtonImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({LocalizedText label, HomeEventLink link});

  @override
  $LocalizedTextCopyWith<$Res> get label;
  @override
  $HomeEventLinkCopyWith<$Res> get link;
}

/// @nodoc
class __$$HomeEventButtonImplCopyWithImpl<$Res>
    extends _$HomeEventButtonCopyWithImpl<$Res, _$HomeEventButtonImpl>
    implements _$$HomeEventButtonImplCopyWith<$Res> {
  __$$HomeEventButtonImplCopyWithImpl(
    _$HomeEventButtonImpl _value,
    $Res Function(_$HomeEventButtonImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of HomeEventButton
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? label = null, Object? link = null}) {
    return _then(
      _$HomeEventButtonImpl(
        label: null == label
            ? _value.label
            : label // ignore: cast_nullable_to_non_nullable
                  as LocalizedText,
        link: null == link
            ? _value.link
            : link // ignore: cast_nullable_to_non_nullable
                  as HomeEventLink,
      ),
    );
  }
}

/// @nodoc

class _$HomeEventButtonImpl implements _HomeEventButton {
  const _$HomeEventButtonImpl({required this.label, required this.link});

  /// 버튼 글자. 그림형(poster)은 그림을 누르면 이동하므로 비어도 된다
  @override
  final LocalizedText label;

  /// 눌렀을 때 갈 곳
  @override
  final HomeEventLink link;

  @override
  String toString() {
    return 'HomeEventButton(label: $label, link: $link)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$HomeEventButtonImpl &&
            (identical(other.label, label) || other.label == label) &&
            (identical(other.link, link) || other.link == link));
  }

  @override
  int get hashCode => Object.hash(runtimeType, label, link);

  /// Create a copy of HomeEventButton
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$HomeEventButtonImplCopyWith<_$HomeEventButtonImpl> get copyWith =>
      __$$HomeEventButtonImplCopyWithImpl<_$HomeEventButtonImpl>(
        this,
        _$identity,
      );
}

abstract class _HomeEventButton implements HomeEventButton {
  const factory _HomeEventButton({
    required final LocalizedText label,
    required final HomeEventLink link,
  }) = _$HomeEventButtonImpl;

  /// 버튼 글자. 그림형(poster)은 그림을 누르면 이동하므로 비어도 된다
  @override
  LocalizedText get label;

  /// 눌렀을 때 갈 곳
  @override
  HomeEventLink get link;

  /// Create a copy of HomeEventButton
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$HomeEventButtonImplCopyWith<_$HomeEventButtonImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$HomeEventModal {
  /// 행사 식별값. 바뀌면 닫았던 사람에게도 다시 띄운다
  String get id => throw _privateConstructorUsedError;
  HomeEventStyle get style => throw _privateConstructorUsedError;
  HomeEventPosition get position => throw _privateConstructorUsedError;

  /// https 그림 주소. 없으면 그림 칸을 숨긴다
  String? get imageUrl => throw _privateConstructorUsedError;
  HomeEventRatio get ratio => throw _privateConstructorUsedError;

  /// 제목 위 작은 칩(기간 등)
  LocalizedText get badge => throw _privateConstructorUsedError;
  LocalizedText get title => throw _privateConstructorUsedError;
  LocalizedText get body => throw _privateConstructorUsedError;
  HomeEventButton? get button => throw _privateConstructorUsedError;
  HomeEventDismiss get dismiss => throw _privateConstructorUsedError;

  /// 띄우는 기간. 비운 쪽은 열려 있다
  DateTime? get from => throw _privateConstructorUsedError;
  DateTime? get until => throw _privateConstructorUsedError;

  /// Create a copy of HomeEventModal
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $HomeEventModalCopyWith<HomeEventModal> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $HomeEventModalCopyWith<$Res> {
  factory $HomeEventModalCopyWith(
    HomeEventModal value,
    $Res Function(HomeEventModal) then,
  ) = _$HomeEventModalCopyWithImpl<$Res, HomeEventModal>;
  @useResult
  $Res call({
    String id,
    HomeEventStyle style,
    HomeEventPosition position,
    String? imageUrl,
    HomeEventRatio ratio,
    LocalizedText badge,
    LocalizedText title,
    LocalizedText body,
    HomeEventButton? button,
    HomeEventDismiss dismiss,
    DateTime? from,
    DateTime? until,
  });

  $LocalizedTextCopyWith<$Res> get badge;
  $LocalizedTextCopyWith<$Res> get title;
  $LocalizedTextCopyWith<$Res> get body;
  $HomeEventButtonCopyWith<$Res>? get button;
}

/// @nodoc
class _$HomeEventModalCopyWithImpl<$Res, $Val extends HomeEventModal>
    implements $HomeEventModalCopyWith<$Res> {
  _$HomeEventModalCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of HomeEventModal
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? style = null,
    Object? position = null,
    Object? imageUrl = freezed,
    Object? ratio = null,
    Object? badge = null,
    Object? title = null,
    Object? body = null,
    Object? button = freezed,
    Object? dismiss = null,
    Object? from = freezed,
    Object? until = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            style: null == style
                ? _value.style
                : style // ignore: cast_nullable_to_non_nullable
                      as HomeEventStyle,
            position: null == position
                ? _value.position
                : position // ignore: cast_nullable_to_non_nullable
                      as HomeEventPosition,
            imageUrl: freezed == imageUrl
                ? _value.imageUrl
                : imageUrl // ignore: cast_nullable_to_non_nullable
                      as String?,
            ratio: null == ratio
                ? _value.ratio
                : ratio // ignore: cast_nullable_to_non_nullable
                      as HomeEventRatio,
            badge: null == badge
                ? _value.badge
                : badge // ignore: cast_nullable_to_non_nullable
                      as LocalizedText,
            title: null == title
                ? _value.title
                : title // ignore: cast_nullable_to_non_nullable
                      as LocalizedText,
            body: null == body
                ? _value.body
                : body // ignore: cast_nullable_to_non_nullable
                      as LocalizedText,
            button: freezed == button
                ? _value.button
                : button // ignore: cast_nullable_to_non_nullable
                      as HomeEventButton?,
            dismiss: null == dismiss
                ? _value.dismiss
                : dismiss // ignore: cast_nullable_to_non_nullable
                      as HomeEventDismiss,
            from: freezed == from
                ? _value.from
                : from // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            until: freezed == until
                ? _value.until
                : until // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
          )
          as $Val,
    );
  }

  /// Create a copy of HomeEventModal
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $LocalizedTextCopyWith<$Res> get badge {
    return $LocalizedTextCopyWith<$Res>(_value.badge, (value) {
      return _then(_value.copyWith(badge: value) as $Val);
    });
  }

  /// Create a copy of HomeEventModal
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $LocalizedTextCopyWith<$Res> get title {
    return $LocalizedTextCopyWith<$Res>(_value.title, (value) {
      return _then(_value.copyWith(title: value) as $Val);
    });
  }

  /// Create a copy of HomeEventModal
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $LocalizedTextCopyWith<$Res> get body {
    return $LocalizedTextCopyWith<$Res>(_value.body, (value) {
      return _then(_value.copyWith(body: value) as $Val);
    });
  }

  /// Create a copy of HomeEventModal
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $HomeEventButtonCopyWith<$Res>? get button {
    if (_value.button == null) {
      return null;
    }

    return $HomeEventButtonCopyWith<$Res>(_value.button!, (value) {
      return _then(_value.copyWith(button: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$HomeEventModalImplCopyWith<$Res>
    implements $HomeEventModalCopyWith<$Res> {
  factory _$$HomeEventModalImplCopyWith(
    _$HomeEventModalImpl value,
    $Res Function(_$HomeEventModalImpl) then,
  ) = __$$HomeEventModalImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    HomeEventStyle style,
    HomeEventPosition position,
    String? imageUrl,
    HomeEventRatio ratio,
    LocalizedText badge,
    LocalizedText title,
    LocalizedText body,
    HomeEventButton? button,
    HomeEventDismiss dismiss,
    DateTime? from,
    DateTime? until,
  });

  @override
  $LocalizedTextCopyWith<$Res> get badge;
  @override
  $LocalizedTextCopyWith<$Res> get title;
  @override
  $LocalizedTextCopyWith<$Res> get body;
  @override
  $HomeEventButtonCopyWith<$Res>? get button;
}

/// @nodoc
class __$$HomeEventModalImplCopyWithImpl<$Res>
    extends _$HomeEventModalCopyWithImpl<$Res, _$HomeEventModalImpl>
    implements _$$HomeEventModalImplCopyWith<$Res> {
  __$$HomeEventModalImplCopyWithImpl(
    _$HomeEventModalImpl _value,
    $Res Function(_$HomeEventModalImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of HomeEventModal
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? style = null,
    Object? position = null,
    Object? imageUrl = freezed,
    Object? ratio = null,
    Object? badge = null,
    Object? title = null,
    Object? body = null,
    Object? button = freezed,
    Object? dismiss = null,
    Object? from = freezed,
    Object? until = freezed,
  }) {
    return _then(
      _$HomeEventModalImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        style: null == style
            ? _value.style
            : style // ignore: cast_nullable_to_non_nullable
                  as HomeEventStyle,
        position: null == position
            ? _value.position
            : position // ignore: cast_nullable_to_non_nullable
                  as HomeEventPosition,
        imageUrl: freezed == imageUrl
            ? _value.imageUrl
            : imageUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
        ratio: null == ratio
            ? _value.ratio
            : ratio // ignore: cast_nullable_to_non_nullable
                  as HomeEventRatio,
        badge: null == badge
            ? _value.badge
            : badge // ignore: cast_nullable_to_non_nullable
                  as LocalizedText,
        title: null == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as LocalizedText,
        body: null == body
            ? _value.body
            : body // ignore: cast_nullable_to_non_nullable
                  as LocalizedText,
        button: freezed == button
            ? _value.button
            : button // ignore: cast_nullable_to_non_nullable
                  as HomeEventButton?,
        dismiss: null == dismiss
            ? _value.dismiss
            : dismiss // ignore: cast_nullable_to_non_nullable
                  as HomeEventDismiss,
        from: freezed == from
            ? _value.from
            : from // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        until: freezed == until
            ? _value.until
            : until // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc

class _$HomeEventModalImpl extends _HomeEventModal {
  const _$HomeEventModalImpl({
    required this.id,
    this.style = HomeEventStyle.card,
    this.position = HomeEventPosition.center,
    this.imageUrl,
    this.ratio = HomeEventRatio.wide,
    this.badge = LocalizedText.empty,
    this.title = LocalizedText.empty,
    this.body = LocalizedText.empty,
    this.button,
    this.dismiss = HomeEventDismiss.forever,
    this.from,
    this.until,
  }) : super._();

  /// 행사 식별값. 바뀌면 닫았던 사람에게도 다시 띄운다
  @override
  final String id;
  @override
  @JsonKey()
  final HomeEventStyle style;
  @override
  @JsonKey()
  final HomeEventPosition position;

  /// https 그림 주소. 없으면 그림 칸을 숨긴다
  @override
  final String? imageUrl;
  @override
  @JsonKey()
  final HomeEventRatio ratio;

  /// 제목 위 작은 칩(기간 등)
  @override
  @JsonKey()
  final LocalizedText badge;
  @override
  @JsonKey()
  final LocalizedText title;
  @override
  @JsonKey()
  final LocalizedText body;
  @override
  final HomeEventButton? button;
  @override
  @JsonKey()
  final HomeEventDismiss dismiss;

  /// 띄우는 기간. 비운 쪽은 열려 있다
  @override
  final DateTime? from;
  @override
  final DateTime? until;

  @override
  String toString() {
    return 'HomeEventModal(id: $id, style: $style, position: $position, imageUrl: $imageUrl, ratio: $ratio, badge: $badge, title: $title, body: $body, button: $button, dismiss: $dismiss, from: $from, until: $until)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$HomeEventModalImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.style, style) || other.style == style) &&
            (identical(other.position, position) ||
                other.position == position) &&
            (identical(other.imageUrl, imageUrl) ||
                other.imageUrl == imageUrl) &&
            (identical(other.ratio, ratio) || other.ratio == ratio) &&
            (identical(other.badge, badge) || other.badge == badge) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.body, body) || other.body == body) &&
            (identical(other.button, button) || other.button == button) &&
            (identical(other.dismiss, dismiss) || other.dismiss == dismiss) &&
            (identical(other.from, from) || other.from == from) &&
            (identical(other.until, until) || other.until == until));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    style,
    position,
    imageUrl,
    ratio,
    badge,
    title,
    body,
    button,
    dismiss,
    from,
    until,
  );

  /// Create a copy of HomeEventModal
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$HomeEventModalImplCopyWith<_$HomeEventModalImpl> get copyWith =>
      __$$HomeEventModalImplCopyWithImpl<_$HomeEventModalImpl>(
        this,
        _$identity,
      );
}

abstract class _HomeEventModal extends HomeEventModal {
  const factory _HomeEventModal({
    required final String id,
    final HomeEventStyle style,
    final HomeEventPosition position,
    final String? imageUrl,
    final HomeEventRatio ratio,
    final LocalizedText badge,
    final LocalizedText title,
    final LocalizedText body,
    final HomeEventButton? button,
    final HomeEventDismiss dismiss,
    final DateTime? from,
    final DateTime? until,
  }) = _$HomeEventModalImpl;
  const _HomeEventModal._() : super._();

  /// 행사 식별값. 바뀌면 닫았던 사람에게도 다시 띄운다
  @override
  String get id;
  @override
  HomeEventStyle get style;
  @override
  HomeEventPosition get position;

  /// https 그림 주소. 없으면 그림 칸을 숨긴다
  @override
  String? get imageUrl;
  @override
  HomeEventRatio get ratio;

  /// 제목 위 작은 칩(기간 등)
  @override
  LocalizedText get badge;
  @override
  LocalizedText get title;
  @override
  LocalizedText get body;
  @override
  HomeEventButton? get button;
  @override
  HomeEventDismiss get dismiss;

  /// 띄우는 기간. 비운 쪽은 열려 있다
  @override
  DateTime? get from;
  @override
  DateTime? get until;

  /// Create a copy of HomeEventModal
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$HomeEventModalImplCopyWith<_$HomeEventModalImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
