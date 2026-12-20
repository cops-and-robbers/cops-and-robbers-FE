// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'event_arrest_storage.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// 앱 생애주기 동안 단일 인스턴스 유지.

@ProviderFor(eventArrestStorage)
final eventArrestStorageProvider = EventArrestStorageProvider._();

/// 앱 생애주기 동안 단일 인스턴스 유지.

final class EventArrestStorageProvider
    extends
        $FunctionalProvider<
          EventArrestStorage,
          EventArrestStorage,
          EventArrestStorage
        >
    with $Provider<EventArrestStorage> {
  /// 앱 생애주기 동안 단일 인스턴스 유지.
  EventArrestStorageProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'eventArrestStorageProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$eventArrestStorageHash();

  @$internal
  @override
  $ProviderElement<EventArrestStorage> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  EventArrestStorage create(Ref ref) {
    return eventArrestStorage(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(EventArrestStorage value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<EventArrestStorage>(value),
    );
  }
}

String _$eventArrestStorageHash() =>
    r'9fa77d324a61c7042b2de89980338778c75590eb';
