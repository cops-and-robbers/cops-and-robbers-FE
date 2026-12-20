// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lobby_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// LobbyStompDatasource Provider (싱글톤)

@ProviderFor(lobbyStompDatasource)
final lobbyStompDatasourceProvider = LobbyStompDatasourceProvider._();

/// LobbyStompDatasource Provider (싱글톤)

final class LobbyStompDatasourceProvider
    extends
        $FunctionalProvider<
          LobbyStompDatasource,
          LobbyStompDatasource,
          LobbyStompDatasource
        >
    with $Provider<LobbyStompDatasource> {
  /// LobbyStompDatasource Provider (싱글톤)
  LobbyStompDatasourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'lobbyStompDatasourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$lobbyStompDatasourceHash();

  @$internal
  @override
  $ProviderElement<LobbyStompDatasource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  LobbyStompDatasource create(Ref ref) {
    return lobbyStompDatasource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LobbyStompDatasource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<LobbyStompDatasource>(value),
    );
  }
}

String _$lobbyStompDatasourceHash() =>
    r'93fc1702988f74637c967c5df359838e3f272574';

/// 로비 상태 관리 Notifier
///
/// STOMP 연결/구독/이벤트 처리를 관리합니다.
/// WaitingRoomPage 진입 시 [connectAndSubscribe]를 호출하고,
/// 이탈 시 [disconnectLobby]를 호출합니다.

@ProviderFor(LobbyNotifier)
final lobbyProvider = LobbyNotifierProvider._();

/// 로비 상태 관리 Notifier
///
/// STOMP 연결/구독/이벤트 처리를 관리합니다.
/// WaitingRoomPage 진입 시 [connectAndSubscribe]를 호출하고,
/// 이탈 시 [disconnectLobby]를 호출합니다.
final class LobbyNotifierProvider
    extends $NotifierProvider<LobbyNotifier, LobbyState> {
  /// 로비 상태 관리 Notifier
  ///
  /// STOMP 연결/구독/이벤트 처리를 관리합니다.
  /// WaitingRoomPage 진입 시 [connectAndSubscribe]를 호출하고,
  /// 이탈 시 [disconnectLobby]를 호출합니다.
  LobbyNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'lobbyProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$lobbyNotifierHash();

  @$internal
  @override
  LobbyNotifier create() => LobbyNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LobbyState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<LobbyState>(value),
    );
  }
}

String _$lobbyNotifierHash() => r'ddba7393f5f3e8cf00307f47db07f1244fb50d2c';

/// 로비 상태 관리 Notifier
///
/// STOMP 연결/구독/이벤트 처리를 관리합니다.
/// WaitingRoomPage 진입 시 [connectAndSubscribe]를 호출하고,
/// 이탈 시 [disconnectLobby]를 호출합니다.

abstract class _$LobbyNotifier extends $Notifier<LobbyState> {
  LobbyState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<LobbyState, LobbyState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<LobbyState, LobbyState>,
              LobbyState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
