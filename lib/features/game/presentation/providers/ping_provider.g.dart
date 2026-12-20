// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ping_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// 핑 상태 관리자 (@riverpod, autoDispose)
///
/// echo 기반: [addPing]은 전송 요청만 하고, 서버가 팀 채널로 돌려준 핑을
/// [_onPingReceived]에서 수신해 표시한다. 소멸 2.5초 / rate-limit(5초 8회) 유지.
/// game_page는 build()에서 watch로 생존을 유지해야 함(autoDispose).

@ProviderFor(PingNotifier)
final pingProvider = PingNotifierProvider._();

/// 핑 상태 관리자 (@riverpod, autoDispose)
///
/// echo 기반: [addPing]은 전송 요청만 하고, 서버가 팀 채널로 돌려준 핑을
/// [_onPingReceived]에서 수신해 표시한다. 소멸 2.5초 / rate-limit(5초 8회) 유지.
/// game_page는 build()에서 watch로 생존을 유지해야 함(autoDispose).
final class PingNotifierProvider
    extends $NotifierProvider<PingNotifier, List<Ping>> {
  /// 핑 상태 관리자 (@riverpod, autoDispose)
  ///
  /// echo 기반: [addPing]은 전송 요청만 하고, 서버가 팀 채널로 돌려준 핑을
  /// [_onPingReceived]에서 수신해 표시한다. 소멸 2.5초 / rate-limit(5초 8회) 유지.
  /// game_page는 build()에서 watch로 생존을 유지해야 함(autoDispose).
  PingNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'pingProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$pingNotifierHash();

  @$internal
  @override
  PingNotifier create() => PingNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<Ping> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<Ping>>(value),
    );
  }
}

String _$pingNotifierHash() => r'55195ee452739ad346eaa5c82101280b5494c570';

/// 핑 상태 관리자 (@riverpod, autoDispose)
///
/// echo 기반: [addPing]은 전송 요청만 하고, 서버가 팀 채널로 돌려준 핑을
/// [_onPingReceived]에서 수신해 표시한다. 소멸 2.5초 / rate-limit(5초 8회) 유지.
/// game_page는 build()에서 watch로 생존을 유지해야 함(autoDispose).

abstract class _$PingNotifier extends $Notifier<List<Ping>> {
  List<Ping> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<List<Ping>, List<Ping>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<List<Ping>, List<Ping>>,
              List<Ping>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
