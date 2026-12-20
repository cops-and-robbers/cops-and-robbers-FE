// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'home_event_modal.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LocalizedText {

 Map<String, String> get values;
/// Create a copy of LocalizedText
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LocalizedTextCopyWith<LocalizedText> get copyWith => _$LocalizedTextCopyWithImpl<LocalizedText>(this as LocalizedText, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LocalizedText;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LocalizedText&&const DeepCollectionEquality().equals(other.values, _this.values));
}


@override
int get hashCode {
  final _this = this as LocalizedText;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.values));
}

@override
String toString() {
  final _this = this as LocalizedText;
  return 'LocalizedText(values: ${_this.values})';
}


}

/// @nodoc
abstract mixin class $LocalizedTextCopyWith<$Res>  {
  factory $LocalizedTextCopyWith(LocalizedText value, $Res Function(LocalizedText) _then) = _$LocalizedTextCopyWithImpl;
@useResult
$Res call({
 Map<String, String> values
});




}
/// @nodoc
class _$LocalizedTextCopyWithImpl<$Res>
    implements $LocalizedTextCopyWith<$Res> {
  _$LocalizedTextCopyWithImpl(this._self, this._then);

  final LocalizedText _self;
  final $Res Function(LocalizedText) _then;

/// Create a copy of LocalizedText
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? values = null,}) {
  return _then(LocalizedText(
null == values ? _self.values : values // ignore: cast_nullable_to_non_nullable
as Map<String, String>,
  ));
}

}


/// Adds pattern-matching-related methods to [LocalizedText].
extension LocalizedTextPatterns on LocalizedText {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LocalizedText value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LocalizedText() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LocalizedText value)  $default,){
final _that = this;
switch (_that) {
case _LocalizedText():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LocalizedText value)?  $default,){
final _that = this;
switch (_that) {
case _LocalizedText() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Map<String, String> values)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LocalizedText() when $default != null:
return $default(_that.values);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Map<String, String> values)  $default,) {final _that = this;
switch (_that) {
case _LocalizedText():
return $default(_that.values);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Map<String, String> values)?  $default,) {final _that = this;
switch (_that) {
case _LocalizedText() when $default != null:
return $default(_that.values);case _:
  return null;

}
}

}

/// @nodoc


class _LocalizedText extends LocalizedText {
  const _LocalizedText( Map<String, String> values): _values = values,super._();
  

 final  Map<String, String> _values;
@override Map<String, String> get values {
  if (_values is EqualUnmodifiableMapView) return _values;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_values);
}


/// Create a copy of LocalizedText
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LocalizedTextCopyWith<_LocalizedText> get copyWith => __$LocalizedTextCopyWithImpl<_LocalizedText>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LocalizedText&&const DeepCollectionEquality().equals(other.values, _values));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_values));
}

@override
String toString() {
    return 'LocalizedText(values: $values)';
}


}

/// @nodoc
abstract mixin class _$LocalizedTextCopyWith<$Res> implements $LocalizedTextCopyWith<$Res> {
  factory _$LocalizedTextCopyWith(_LocalizedText value, $Res Function(_LocalizedText) _then) = __$LocalizedTextCopyWithImpl;
@override @useResult
$Res call({
 Map<String, String> values
});




}
/// @nodoc
class __$LocalizedTextCopyWithImpl<$Res>
    implements _$LocalizedTextCopyWith<$Res> {
  __$LocalizedTextCopyWithImpl(this._self, this._then);

  final _LocalizedText _self;
  final $Res Function(_LocalizedText) _then;

/// Create a copy of LocalizedText
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? values = null,}) {
  return _then(_LocalizedText(
null == values ? _self._values : values // ignore: cast_nullable_to_non_nullable
as Map<String, String>,
  ));
}


}

/// @nodoc
mixin _$HomeEventButton {

/// 버튼 글자. 그림형(poster)은 그림을 누르면 이동하므로 비어도 된다
 LocalizedText get label;/// 눌렀을 때 갈 곳
 HomeEventLink get link;
/// Create a copy of HomeEventButton
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomeEventButtonCopyWith<HomeEventButton> get copyWith => _$HomeEventButtonCopyWithImpl<HomeEventButton>(this as HomeEventButton, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as HomeEventButton;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeEventButton&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.link, _this.link) || other.link == _this.link));
}


@override
int get hashCode {
  final _this = this as HomeEventButton;
  return Object.hash(runtimeType,_this.label,_this.link);
}

@override
String toString() {
  final _this = this as HomeEventButton;
  return 'HomeEventButton(label: ${_this.label}, link: ${_this.link})';
}


}

/// @nodoc
abstract mixin class $HomeEventButtonCopyWith<$Res>  {
  factory $HomeEventButtonCopyWith(HomeEventButton value, $Res Function(HomeEventButton) _then) = _$HomeEventButtonCopyWithImpl;
@useResult
$Res call({
 LocalizedText label, HomeEventLink link
});


$LocalizedTextCopyWith<$Res> get label;$HomeEventLinkCopyWith<$Res> get link;

}
/// @nodoc
class _$HomeEventButtonCopyWithImpl<$Res>
    implements $HomeEventButtonCopyWith<$Res> {
  _$HomeEventButtonCopyWithImpl(this._self, this._then);

  final HomeEventButton _self;
  final $Res Function(HomeEventButton) _then;

/// Create a copy of HomeEventButton
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? label = null,Object? link = null,}) {
  return _then(HomeEventButton(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as LocalizedText,link: null == link ? _self.link : link // ignore: cast_nullable_to_non_nullable
as HomeEventLink,
  ));
}
/// Create a copy of HomeEventButton
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextCopyWith<$Res> get label {
  
  return $LocalizedTextCopyWith<$Res>(_self.label, (value) {
    return _then(_self.copyWith(label: value));
  });
}/// Create a copy of HomeEventButton
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HomeEventLinkCopyWith<$Res> get link {
  
  return $HomeEventLinkCopyWith<$Res>(_self.link, (value) {
    return _then(_self.copyWith(link: value));
  });
}
}


/// Adds pattern-matching-related methods to [HomeEventButton].
extension HomeEventButtonPatterns on HomeEventButton {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HomeEventButton value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HomeEventButton() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HomeEventButton value)  $default,){
final _that = this;
switch (_that) {
case _HomeEventButton():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HomeEventButton value)?  $default,){
final _that = this;
switch (_that) {
case _HomeEventButton() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( LocalizedText label,  HomeEventLink link)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HomeEventButton() when $default != null:
return $default(_that.label,_that.link);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( LocalizedText label,  HomeEventLink link)  $default,) {final _that = this;
switch (_that) {
case _HomeEventButton():
return $default(_that.label,_that.link);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( LocalizedText label,  HomeEventLink link)?  $default,) {final _that = this;
switch (_that) {
case _HomeEventButton() when $default != null:
return $default(_that.label,_that.link);case _:
  return null;

}
}

}

/// @nodoc


class _HomeEventButton implements HomeEventButton {
  const _HomeEventButton({required this.label, required this.link});
  

/// 버튼 글자. 그림형(poster)은 그림을 누르면 이동하므로 비어도 된다
@override final  LocalizedText label;
/// 눌렀을 때 갈 곳
@override final  HomeEventLink link;

/// Create a copy of HomeEventButton
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HomeEventButtonCopyWith<_HomeEventButton> get copyWith => __$HomeEventButtonCopyWithImpl<_HomeEventButton>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HomeEventButton&&(identical(other.label, label) || other.label == label)&&(identical(other.link, link) || other.link == link));
}


@override
int get hashCode {
    return Object.hash(runtimeType,label,link);
}

@override
String toString() {
    return 'HomeEventButton(label: $label, link: $link)';
}


}

/// @nodoc
abstract mixin class _$HomeEventButtonCopyWith<$Res> implements $HomeEventButtonCopyWith<$Res> {
  factory _$HomeEventButtonCopyWith(_HomeEventButton value, $Res Function(_HomeEventButton) _then) = __$HomeEventButtonCopyWithImpl;
@override @useResult
$Res call({
 LocalizedText label, HomeEventLink link
});


@override $LocalizedTextCopyWith<$Res> get label;@override $HomeEventLinkCopyWith<$Res> get link;

}
/// @nodoc
class __$HomeEventButtonCopyWithImpl<$Res>
    implements _$HomeEventButtonCopyWith<$Res> {
  __$HomeEventButtonCopyWithImpl(this._self, this._then);

  final _HomeEventButton _self;
  final $Res Function(_HomeEventButton) _then;

/// Create a copy of HomeEventButton
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? label = null,Object? link = null,}) {
  return _then(_HomeEventButton(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as LocalizedText,link: null == link ? _self.link : link // ignore: cast_nullable_to_non_nullable
as HomeEventLink,
  ));
}

/// Create a copy of HomeEventButton
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextCopyWith<$Res> get label {
  
  return $LocalizedTextCopyWith<$Res>(_self.label, (value) {
    return _then(_self.copyWith(label: value));
  });
}/// Create a copy of HomeEventButton
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HomeEventLinkCopyWith<$Res> get link {
  
  return $HomeEventLinkCopyWith<$Res>(_self.link, (value) {
    return _then(_self.copyWith(link: value));
  });
}
}

/// @nodoc
mixin _$HomeEventModal {

/// 행사 식별값. 바뀌면 닫았던 사람에게도 다시 띄운다
 String get id; HomeEventStyle get style; HomeEventPosition get position;/// https 그림 주소. 없으면 그림 칸을 숨긴다
 String? get imageUrl; HomeEventRatio get ratio;/// 제목 위 작은 칩(기간 등)
 LocalizedText get badge; LocalizedText get title; LocalizedText get body; HomeEventButton? get button; HomeEventDismiss get dismiss;/// 띄우는 기간. 비운 쪽은 열려 있다
 DateTime? get from; DateTime? get until;
/// Create a copy of HomeEventModal
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomeEventModalCopyWith<HomeEventModal> get copyWith => _$HomeEventModalCopyWithImpl<HomeEventModal>(this as HomeEventModal, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as HomeEventModal;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeEventModal&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.style, _this.style) || other.style == _this.style)&&(identical(other.position, _this.position) || other.position == _this.position)&&(identical(other.imageUrl, _this.imageUrl) || other.imageUrl == _this.imageUrl)&&(identical(other.ratio, _this.ratio) || other.ratio == _this.ratio)&&(identical(other.badge, _this.badge) || other.badge == _this.badge)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.body, _this.body) || other.body == _this.body)&&(identical(other.button, _this.button) || other.button == _this.button)&&(identical(other.dismiss, _this.dismiss) || other.dismiss == _this.dismiss)&&(identical(other.from, _this.from) || other.from == _this.from)&&(identical(other.until, _this.until) || other.until == _this.until));
}


@override
int get hashCode {
  final _this = this as HomeEventModal;
  return Object.hash(runtimeType,_this.id,_this.style,_this.position,_this.imageUrl,_this.ratio,_this.badge,_this.title,_this.body,_this.button,_this.dismiss,_this.from,_this.until);
}

@override
String toString() {
  final _this = this as HomeEventModal;
  return 'HomeEventModal(id: ${_this.id}, style: ${_this.style}, position: ${_this.position}, imageUrl: ${_this.imageUrl}, ratio: ${_this.ratio}, badge: ${_this.badge}, title: ${_this.title}, body: ${_this.body}, button: ${_this.button}, dismiss: ${_this.dismiss}, from: ${_this.from}, until: ${_this.until})';
}


}

/// @nodoc
abstract mixin class $HomeEventModalCopyWith<$Res>  {
  factory $HomeEventModalCopyWith(HomeEventModal value, $Res Function(HomeEventModal) _then) = _$HomeEventModalCopyWithImpl;
@useResult
$Res call({
 String id, HomeEventStyle style, HomeEventPosition position, String? imageUrl, HomeEventRatio ratio, LocalizedText badge, LocalizedText title, LocalizedText body, HomeEventButton? button, HomeEventDismiss dismiss, DateTime? from, DateTime? until
});


$LocalizedTextCopyWith<$Res> get badge;$LocalizedTextCopyWith<$Res> get title;$LocalizedTextCopyWith<$Res> get body;$HomeEventButtonCopyWith<$Res>? get button;

}
/// @nodoc
class _$HomeEventModalCopyWithImpl<$Res>
    implements $HomeEventModalCopyWith<$Res> {
  _$HomeEventModalCopyWithImpl(this._self, this._then);

  final HomeEventModal _self;
  final $Res Function(HomeEventModal) _then;

/// Create a copy of HomeEventModal
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? style = null,Object? position = null,Object? imageUrl = freezed,Object? ratio = null,Object? badge = null,Object? title = null,Object? body = null,Object? button = freezed,Object? dismiss = null,Object? from = freezed,Object? until = freezed,}) {
  return _then(HomeEventModal(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,style: null == style ? _self.style : style // ignore: cast_nullable_to_non_nullable
as HomeEventStyle,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as HomeEventPosition,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,ratio: null == ratio ? _self.ratio : ratio // ignore: cast_nullable_to_non_nullable
as HomeEventRatio,badge: null == badge ? _self.badge : badge // ignore: cast_nullable_to_non_nullable
as LocalizedText,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as LocalizedText,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as LocalizedText,button: freezed == button ? _self.button : button // ignore: cast_nullable_to_non_nullable
as HomeEventButton?,dismiss: null == dismiss ? _self.dismiss : dismiss // ignore: cast_nullable_to_non_nullable
as HomeEventDismiss,from: freezed == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as DateTime?,until: freezed == until ? _self.until : until // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}
/// Create a copy of HomeEventModal
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextCopyWith<$Res> get badge {
  
  return $LocalizedTextCopyWith<$Res>(_self.badge, (value) {
    return _then(_self.copyWith(badge: value));
  });
}/// Create a copy of HomeEventModal
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextCopyWith<$Res> get title {
  
  return $LocalizedTextCopyWith<$Res>(_self.title, (value) {
    return _then(_self.copyWith(title: value));
  });
}/// Create a copy of HomeEventModal
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextCopyWith<$Res> get body {
  
  return $LocalizedTextCopyWith<$Res>(_self.body, (value) {
    return _then(_self.copyWith(body: value));
  });
}/// Create a copy of HomeEventModal
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HomeEventButtonCopyWith<$Res>? get button {
    if (_self.button == null) {
    return null;
  }

  return $HomeEventButtonCopyWith<$Res>(_self.button!, (value) {
    return _then(_self.copyWith(button: value));
  });
}
}


/// Adds pattern-matching-related methods to [HomeEventModal].
extension HomeEventModalPatterns on HomeEventModal {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HomeEventModal value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HomeEventModal() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HomeEventModal value)  $default,){
final _that = this;
switch (_that) {
case _HomeEventModal():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HomeEventModal value)?  $default,){
final _that = this;
switch (_that) {
case _HomeEventModal() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  HomeEventStyle style,  HomeEventPosition position,  String? imageUrl,  HomeEventRatio ratio,  LocalizedText badge,  LocalizedText title,  LocalizedText body,  HomeEventButton? button,  HomeEventDismiss dismiss,  DateTime? from,  DateTime? until)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HomeEventModal() when $default != null:
return $default(_that.id,_that.style,_that.position,_that.imageUrl,_that.ratio,_that.badge,_that.title,_that.body,_that.button,_that.dismiss,_that.from,_that.until);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  HomeEventStyle style,  HomeEventPosition position,  String? imageUrl,  HomeEventRatio ratio,  LocalizedText badge,  LocalizedText title,  LocalizedText body,  HomeEventButton? button,  HomeEventDismiss dismiss,  DateTime? from,  DateTime? until)  $default,) {final _that = this;
switch (_that) {
case _HomeEventModal():
return $default(_that.id,_that.style,_that.position,_that.imageUrl,_that.ratio,_that.badge,_that.title,_that.body,_that.button,_that.dismiss,_that.from,_that.until);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  HomeEventStyle style,  HomeEventPosition position,  String? imageUrl,  HomeEventRatio ratio,  LocalizedText badge,  LocalizedText title,  LocalizedText body,  HomeEventButton? button,  HomeEventDismiss dismiss,  DateTime? from,  DateTime? until)?  $default,) {final _that = this;
switch (_that) {
case _HomeEventModal() when $default != null:
return $default(_that.id,_that.style,_that.position,_that.imageUrl,_that.ratio,_that.badge,_that.title,_that.body,_that.button,_that.dismiss,_that.from,_that.until);case _:
  return null;

}
}

}

/// @nodoc


class _HomeEventModal extends HomeEventModal {
  const _HomeEventModal({required this.id, this.style = HomeEventStyle.card, this.position = HomeEventPosition.center, this.imageUrl, this.ratio = HomeEventRatio.wide, this.badge = LocalizedText.empty, this.title = LocalizedText.empty, this.body = LocalizedText.empty, this.button, this.dismiss = HomeEventDismiss.forever, this.from, this.until}): super._();
  

/// 행사 식별값. 바뀌면 닫았던 사람에게도 다시 띄운다
@override final  String id;
@override@JsonKey() final  HomeEventStyle style;
@override@JsonKey() final  HomeEventPosition position;
/// https 그림 주소. 없으면 그림 칸을 숨긴다
@override final  String? imageUrl;
@override@JsonKey() final  HomeEventRatio ratio;
/// 제목 위 작은 칩(기간 등)
@override@JsonKey() final  LocalizedText badge;
@override@JsonKey() final  LocalizedText title;
@override@JsonKey() final  LocalizedText body;
@override final  HomeEventButton? button;
@override@JsonKey() final  HomeEventDismiss dismiss;
/// 띄우는 기간. 비운 쪽은 열려 있다
@override final  DateTime? from;
@override final  DateTime? until;

/// Create a copy of HomeEventModal
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HomeEventModalCopyWith<_HomeEventModal> get copyWith => __$HomeEventModalCopyWithImpl<_HomeEventModal>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HomeEventModal&&(identical(other.id, id) || other.id == id)&&(identical(other.style, style) || other.style == style)&&(identical(other.position, position) || other.position == position)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.ratio, ratio) || other.ratio == ratio)&&(identical(other.badge, badge) || other.badge == badge)&&(identical(other.title, title) || other.title == title)&&(identical(other.body, body) || other.body == body)&&(identical(other.button, button) || other.button == button)&&(identical(other.dismiss, dismiss) || other.dismiss == dismiss)&&(identical(other.from, from) || other.from == from)&&(identical(other.until, until) || other.until == until));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,style,position,imageUrl,ratio,badge,title,body,button,dismiss,from,until);
}

@override
String toString() {
    return 'HomeEventModal(id: $id, style: $style, position: $position, imageUrl: $imageUrl, ratio: $ratio, badge: $badge, title: $title, body: $body, button: $button, dismiss: $dismiss, from: $from, until: $until)';
}


}

/// @nodoc
abstract mixin class _$HomeEventModalCopyWith<$Res> implements $HomeEventModalCopyWith<$Res> {
  factory _$HomeEventModalCopyWith(_HomeEventModal value, $Res Function(_HomeEventModal) _then) = __$HomeEventModalCopyWithImpl;
@override @useResult
$Res call({
 String id, HomeEventStyle style, HomeEventPosition position, String? imageUrl, HomeEventRatio ratio, LocalizedText badge, LocalizedText title, LocalizedText body, HomeEventButton? button, HomeEventDismiss dismiss, DateTime? from, DateTime? until
});


@override $LocalizedTextCopyWith<$Res> get badge;@override $LocalizedTextCopyWith<$Res> get title;@override $LocalizedTextCopyWith<$Res> get body;@override $HomeEventButtonCopyWith<$Res>? get button;

}
/// @nodoc
class __$HomeEventModalCopyWithImpl<$Res>
    implements _$HomeEventModalCopyWith<$Res> {
  __$HomeEventModalCopyWithImpl(this._self, this._then);

  final _HomeEventModal _self;
  final $Res Function(_HomeEventModal) _then;

/// Create a copy of HomeEventModal
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? style = null,Object? position = null,Object? imageUrl = freezed,Object? ratio = null,Object? badge = null,Object? title = null,Object? body = null,Object? button = freezed,Object? dismiss = null,Object? from = freezed,Object? until = freezed,}) {
  return _then(_HomeEventModal(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,style: null == style ? _self.style : style // ignore: cast_nullable_to_non_nullable
as HomeEventStyle,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as HomeEventPosition,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,ratio: null == ratio ? _self.ratio : ratio // ignore: cast_nullable_to_non_nullable
as HomeEventRatio,badge: null == badge ? _self.badge : badge // ignore: cast_nullable_to_non_nullable
as LocalizedText,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as LocalizedText,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as LocalizedText,button: freezed == button ? _self.button : button // ignore: cast_nullable_to_non_nullable
as HomeEventButton?,dismiss: null == dismiss ? _self.dismiss : dismiss // ignore: cast_nullable_to_non_nullable
as HomeEventDismiss,from: freezed == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as DateTime?,until: freezed == until ? _self.until : until // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

/// Create a copy of HomeEventModal
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextCopyWith<$Res> get badge {
  
  return $LocalizedTextCopyWith<$Res>(_self.badge, (value) {
    return _then(_self.copyWith(badge: value));
  });
}/// Create a copy of HomeEventModal
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextCopyWith<$Res> get title {
  
  return $LocalizedTextCopyWith<$Res>(_self.title, (value) {
    return _then(_self.copyWith(title: value));
  });
}/// Create a copy of HomeEventModal
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextCopyWith<$Res> get body {
  
  return $LocalizedTextCopyWith<$Res>(_self.body, (value) {
    return _then(_self.copyWith(body: value));
  });
}/// Create a copy of HomeEventModal
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HomeEventButtonCopyWith<$Res>? get button {
    if (_self.button == null) {
    return null;
  }

  return $HomeEventButtonCopyWith<$Res>(_self.button!, (value) {
    return _then(_self.copyWith(button: value));
  });
}
}

// dart format on
