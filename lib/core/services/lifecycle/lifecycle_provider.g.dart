// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lifecycle_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// AppLifecycleService 싱글톤 Provider
///
/// 앱 전체에서 하나의 생명주기 서비스 인스턴스를 공유합니다.
/// Provider dispose 시 서비스도 자동으로 정리됩니다.
///
/// ⚠️ 중요: Widget의 dispose()에서 직접 deactivate()를 호출하지 마세요.
/// Provider가 자동으로 처리합니다. (ref after disposed 에러 방지)

@ProviderFor(appLifecycleService)
final appLifecycleServiceProvider = AppLifecycleServiceProvider._();

/// AppLifecycleService 싱글톤 Provider
///
/// 앱 전체에서 하나의 생명주기 서비스 인스턴스를 공유합니다.
/// Provider dispose 시 서비스도 자동으로 정리됩니다.
///
/// ⚠️ 중요: Widget의 dispose()에서 직접 deactivate()를 호출하지 마세요.
/// Provider가 자동으로 처리합니다. (ref after disposed 에러 방지)

final class AppLifecycleServiceProvider
    extends
        $FunctionalProvider<
          AppLifecycleService,
          AppLifecycleService,
          AppLifecycleService
        >
    with $Provider<AppLifecycleService> {
  /// AppLifecycleService 싱글톤 Provider
  ///
  /// 앱 전체에서 하나의 생명주기 서비스 인스턴스를 공유합니다.
  /// Provider dispose 시 서비스도 자동으로 정리됩니다.
  ///
  /// ⚠️ 중요: Widget의 dispose()에서 직접 deactivate()를 호출하지 마세요.
  /// Provider가 자동으로 처리합니다. (ref after disposed 에러 방지)
  AppLifecycleServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appLifecycleServiceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appLifecycleServiceHash();

  @$internal
  @override
  $ProviderElement<AppLifecycleService> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AppLifecycleService create(Ref ref) {
    return appLifecycleService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AppLifecycleService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AppLifecycleService>(value),
    );
  }
}

String _$appLifecycleServiceHash() =>
    r'5a893d629aedaf80fd7d4e400c8777c016eafb47';

/// 현재 생명주기 상태 Stream Provider
///
/// 생명주기 상태가 변경될 때마다 새로운 값을 방출합니다.
/// UI에서 실시간으로 상태를 감시할 때 사용합니다.
///
/// 사용 예시:
/// ```dart
/// final stateAsync = ref.watch(lifecycleStateProvider);
/// stateAsync.when(
///   data: (state) => Text(state.name),
///   loading: () => CircularProgressIndicator(),
///   error: (e, _) => Text('에러: $e'),
/// );
/// ```

@ProviderFor(lifecycleState)
final lifecycleStateProvider = LifecycleStateProvider._();

/// 현재 생명주기 상태 Stream Provider
///
/// 생명주기 상태가 변경될 때마다 새로운 값을 방출합니다.
/// UI에서 실시간으로 상태를 감시할 때 사용합니다.
///
/// 사용 예시:
/// ```dart
/// final stateAsync = ref.watch(lifecycleStateProvider);
/// stateAsync.when(
///   data: (state) => Text(state.name),
///   loading: () => CircularProgressIndicator(),
///   error: (e, _) => Text('에러: $e'),
/// );
/// ```

final class LifecycleStateProvider
    extends
        $FunctionalProvider<
          AsyncValue<AppLifecycleState>,
          AppLifecycleState,
          Stream<AppLifecycleState>
        >
    with
        $FutureModifier<AppLifecycleState>,
        $StreamProvider<AppLifecycleState> {
  /// 현재 생명주기 상태 Stream Provider
  ///
  /// 생명주기 상태가 변경될 때마다 새로운 값을 방출합니다.
  /// UI에서 실시간으로 상태를 감시할 때 사용합니다.
  ///
  /// 사용 예시:
  /// ```dart
  /// final stateAsync = ref.watch(lifecycleStateProvider);
  /// stateAsync.when(
  ///   data: (state) => Text(state.name),
  ///   loading: () => CircularProgressIndicator(),
  ///   error: (e, _) => Text('에러: $e'),
  /// );
  /// ```
  LifecycleStateProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'lifecycleStateProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$lifecycleStateHash();

  @$internal
  @override
  $StreamProviderElement<AppLifecycleState> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<AppLifecycleState> create(Ref ref) {
    return lifecycleState(ref);
  }
}

String _$lifecycleStateHash() => r'794b2e02fae56201530b0ba2eb7a3a1f2f6d7744';
