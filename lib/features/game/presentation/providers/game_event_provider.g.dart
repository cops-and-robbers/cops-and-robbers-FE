// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_event_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// GameEventStompDatasource Provider (싱글톤)

@ProviderFor(gameEventStompDatasource)
final gameEventStompDatasourceProvider = GameEventStompDatasourceProvider._();

/// GameEventStompDatasource Provider (싱글톤)

final class GameEventStompDatasourceProvider
    extends
        $FunctionalProvider<
          GameEventStompDatasource,
          GameEventStompDatasource,
          GameEventStompDatasource
        >
    with $Provider<GameEventStompDatasource> {
  /// GameEventStompDatasource Provider (싱글톤)
  GameEventStompDatasourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'gameEventStompDatasourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$gameEventStompDatasourceHash();

  @$internal
  @override
  $ProviderElement<GameEventStompDatasource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  GameEventStompDatasource create(Ref ref) {
    return gameEventStompDatasource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GameEventStompDatasource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GameEventStompDatasource>(value),
    );
  }
}

String _$gameEventStompDatasourceHash() =>
    r'456acbf010848f20c40c4e90ac91e5185125dc77';

/// GameSystemApi Provider

@ProviderFor(gameSystemApi)
final gameSystemApiProvider = GameSystemApiProvider._();

/// GameSystemApi Provider

final class GameSystemApiProvider
    extends $FunctionalProvider<GameSystemApi, GameSystemApi, GameSystemApi>
    with $Provider<GameSystemApi> {
  /// GameSystemApi Provider
  GameSystemApiProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'gameSystemApiProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$gameSystemApiHash();

  @$internal
  @override
  $ProviderElement<GameSystemApi> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  GameSystemApi create(Ref ref) {
    return gameSystemApi(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GameSystemApi value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GameSystemApi>(value),
    );
  }
}

String _$gameSystemApiHash() => r'938956ae90567392f9f0b3cd399bdeb312c631a6';

/// 게임 이벤트 상태 관리 Notifier
///
/// STOMP 연결/구독/이벤트 처리 및 체포·탈옥 API 호출을 관리합니다.
/// GamePage 진입 시 [connectAndSubscribe]를 호출합니다.

@ProviderFor(GameEventNotifier)
final gameEventProvider = GameEventNotifierProvider._();

/// 게임 이벤트 상태 관리 Notifier
///
/// STOMP 연결/구독/이벤트 처리 및 체포·탈옥 API 호출을 관리합니다.
/// GamePage 진입 시 [connectAndSubscribe]를 호출합니다.
final class GameEventNotifierProvider
    extends $NotifierProvider<GameEventNotifier, GameEventState> {
  /// 게임 이벤트 상태 관리 Notifier
  ///
  /// STOMP 연결/구독/이벤트 처리 및 체포·탈옥 API 호출을 관리합니다.
  /// GamePage 진입 시 [connectAndSubscribe]를 호출합니다.
  GameEventNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'gameEventProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$gameEventNotifierHash();

  @$internal
  @override
  GameEventNotifier create() => GameEventNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GameEventState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GameEventState>(value),
    );
  }
}

String _$gameEventNotifierHash() => r'480f3bcece27bac0aa7802ccee8d766d5215457e';

/// 게임 이벤트 상태 관리 Notifier
///
/// STOMP 연결/구독/이벤트 처리 및 체포·탈옥 API 호출을 관리합니다.
/// GamePage 진입 시 [connectAndSubscribe]를 호출합니다.

abstract class _$GameEventNotifier extends $Notifier<GameEventState> {
  GameEventState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<GameEventState, GameEventState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<GameEventState, GameEventState>,
              GameEventState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
