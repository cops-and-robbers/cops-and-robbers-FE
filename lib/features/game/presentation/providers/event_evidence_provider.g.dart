// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'event_evidence_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(eventEvidenceImageLoader)
final eventEvidenceImageLoaderProvider = EventEvidenceImageLoaderProvider._();

final class EventEvidenceImageLoaderProvider
    extends
        $FunctionalProvider<
          EventEvidenceImageLoader,
          EventEvidenceImageLoader,
          EventEvidenceImageLoader
        >
    with $Provider<EventEvidenceImageLoader> {
  EventEvidenceImageLoaderProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'eventEvidenceImageLoaderProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$eventEvidenceImageLoaderHash();

  @$internal
  @override
  $ProviderElement<EventEvidenceImageLoader> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  EventEvidenceImageLoader create(Ref ref) {
    return eventEvidenceImageLoader(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(EventEvidenceImageLoader value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<EventEvidenceImageLoader>(value),
    );
  }
}

String _$eventEvidenceImageLoaderHash() =>
    r'2d4fc91a6d1bedc0ef6c285bbb94aedc602f1c39';

/// 지금 판의 증거 사진.
///
/// 게임 중에 Remote Config가 바뀌어도 팝업과 보드의 사진이 어긋나지 않도록
/// 게임마다 한 번만 주소를 고정한다 (#657). 위치 권한을 다시 허용하면 게임 연결이
/// 한 번 더 도는데, 그때 다시 읽으면 같은 판에서 사진이 바뀐다.

@ProviderFor(EventEvidenceNotifier)
final eventEvidenceProvider = EventEvidenceNotifierProvider._();

/// 지금 판의 증거 사진.
///
/// 게임 중에 Remote Config가 바뀌어도 팝업과 보드의 사진이 어긋나지 않도록
/// 게임마다 한 번만 주소를 고정한다 (#657). 위치 권한을 다시 허용하면 게임 연결이
/// 한 번 더 도는데, 그때 다시 읽으면 같은 판에서 사진이 바뀐다.
final class EventEvidenceNotifierProvider
    extends $NotifierProvider<EventEvidenceNotifier, EventEvidence> {
  /// 지금 판의 증거 사진.
  ///
  /// 게임 중에 Remote Config가 바뀌어도 팝업과 보드의 사진이 어긋나지 않도록
  /// 게임마다 한 번만 주소를 고정한다 (#657). 위치 권한을 다시 허용하면 게임 연결이
  /// 한 번 더 도는데, 그때 다시 읽으면 같은 판에서 사진이 바뀐다.
  EventEvidenceNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'eventEvidenceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$eventEvidenceNotifierHash();

  @$internal
  @override
  EventEvidenceNotifier create() => EventEvidenceNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(EventEvidence value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<EventEvidence>(value),
    );
  }
}

String _$eventEvidenceNotifierHash() =>
    r'c59460cb429c2b66f6bc5ad96bb160677e5e4d79';

/// 지금 판의 증거 사진.
///
/// 게임 중에 Remote Config가 바뀌어도 팝업과 보드의 사진이 어긋나지 않도록
/// 게임마다 한 번만 주소를 고정한다 (#657). 위치 권한을 다시 허용하면 게임 연결이
/// 한 번 더 도는데, 그때 다시 읽으면 같은 판에서 사진이 바뀐다.

abstract class _$EventEvidenceNotifier extends $Notifier<EventEvidence> {
  EventEvidence build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<EventEvidence, EventEvidence>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<EventEvidence, EventEvidence>,
              EventEvidence,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
