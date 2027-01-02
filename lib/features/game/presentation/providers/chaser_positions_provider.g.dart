// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chaser_positions_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// 보안관 위치 채널의 지금 상태 (participantId → 위치). [isStale]이면 흐리게 그린다.
///
/// 2초마다 바뀌므로 [GameEventState]와 따로 둔다 — 화면 전체가 아니라 마커만 다시 그린다.

@ProviderFor(ChaserPositions)
final chaserPositionsProvider = ChaserPositionsProvider._();

/// 보안관 위치 채널의 지금 상태 (participantId → 위치). [isStale]이면 흐리게 그린다.
///
/// 2초마다 바뀌므로 [GameEventState]와 따로 둔다 — 화면 전체가 아니라 마커만 다시 그린다.
final class ChaserPositionsProvider
    extends
        $NotifierProvider<
          ChaserPositions,
          Map<int, ({bool isStale, GeoPoint point})>
        > {
  /// 보안관 위치 채널의 지금 상태 (participantId → 위치). [isStale]이면 흐리게 그린다.
  ///
  /// 2초마다 바뀌므로 [GameEventState]와 따로 둔다 — 화면 전체가 아니라 마커만 다시 그린다.
  ChaserPositionsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'chaserPositionsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$chaserPositionsHash();

  @$internal
  @override
  ChaserPositions create() => ChaserPositions();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Map<int, ({bool isStale, GeoPoint point})> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride:
          $SyncValueProvider<Map<int, ({bool isStale, GeoPoint point})>>(value),
    );
  }
}

String _$chaserPositionsHash() => r'c99b90176101664b4a80fed0b737662c8254d571';

/// 보안관 위치 채널의 지금 상태 (participantId → 위치). [isStale]이면 흐리게 그린다.
///
/// 2초마다 바뀌므로 [GameEventState]와 따로 둔다 — 화면 전체가 아니라 마커만 다시 그린다.

abstract class _$ChaserPositions
    extends $Notifier<Map<int, ({bool isStale, GeoPoint point})>> {
  Map<int, ({bool isStale, GeoPoint point})> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<
              Map<int, ({bool isStale, GeoPoint point})>,
              Map<int, ({bool isStale, GeoPoint point})>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                Map<int, ({bool isStale, GeoPoint point})>,
                Map<int, ({bool isStale, GeoPoint point})>
              >,
              Map<int, ({bool isStale, GeoPoint point})>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
