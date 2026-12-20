// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'background_service_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// 플랫폼별 BackgroundService 구현체를 제공하는 싱글톤 Provider
///
/// keepAlive: true → 게임 세션 라이프사이클을 넘어서도 동일 인스턴스 유지.
/// 게임 화면이 dispose되어도 isRunning 상태가 보존되어 재진입 시 정확한
/// idempotent 동작을 보장한다.

@ProviderFor(backgroundService)
final backgroundServiceProvider = BackgroundServiceProvider._();

/// 플랫폼별 BackgroundService 구현체를 제공하는 싱글톤 Provider
///
/// keepAlive: true → 게임 세션 라이프사이클을 넘어서도 동일 인스턴스 유지.
/// 게임 화면이 dispose되어도 isRunning 상태가 보존되어 재진입 시 정확한
/// idempotent 동작을 보장한다.

final class BackgroundServiceProvider
    extends
        $FunctionalProvider<
          BackgroundService,
          BackgroundService,
          BackgroundService
        >
    with $Provider<BackgroundService> {
  /// 플랫폼별 BackgroundService 구현체를 제공하는 싱글톤 Provider
  ///
  /// keepAlive: true → 게임 세션 라이프사이클을 넘어서도 동일 인스턴스 유지.
  /// 게임 화면이 dispose되어도 isRunning 상태가 보존되어 재진입 시 정확한
  /// idempotent 동작을 보장한다.
  BackgroundServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'backgroundServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$backgroundServiceHash();

  @$internal
  @override
  $ProviderElement<BackgroundService> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  BackgroundService create(Ref ref) {
    return backgroundService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(BackgroundService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<BackgroundService>(value),
    );
  }
}

String _$backgroundServiceHash() => r'11f9bbab7ec8694f4dfa67dfebb214439fabd2ba';
