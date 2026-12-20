// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dio_client.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// 강제 로그아웃 콜백 Provider
///
/// auth 모듈에서 구체적인 로그아웃 동작을 등록합니다.
/// core 모듈이 feature 모듈에 의존하지 않기 위한 역전 패턴입니다.

@ProviderFor(ForceLogoutCallbackNotifier)
final forceLogoutCallbackProvider = ForceLogoutCallbackNotifierProvider._();

/// 강제 로그아웃 콜백 Provider
///
/// auth 모듈에서 구체적인 로그아웃 동작을 등록합니다.
/// core 모듈이 feature 모듈에 의존하지 않기 위한 역전 패턴입니다.
final class ForceLogoutCallbackNotifierProvider
    extends $NotifierProvider<ForceLogoutCallbackNotifier, ForceLogoutFn?> {
  /// 강제 로그아웃 콜백 Provider
  ///
  /// auth 모듈에서 구체적인 로그아웃 동작을 등록합니다.
  /// core 모듈이 feature 모듈에 의존하지 않기 위한 역전 패턴입니다.
  ForceLogoutCallbackNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'forceLogoutCallbackProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$forceLogoutCallbackNotifierHash();

  @$internal
  @override
  ForceLogoutCallbackNotifier create() => ForceLogoutCallbackNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ForceLogoutFn? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ForceLogoutFn?>(value),
    );
  }
}

String _$forceLogoutCallbackNotifierHash() =>
    r'11b51bf41013bbf90ec9e5b2ba79747031721301';

/// 강제 로그아웃 콜백 Provider
///
/// auth 모듈에서 구체적인 로그아웃 동작을 등록합니다.
/// core 모듈이 feature 모듈에 의존하지 않기 위한 역전 패턴입니다.

abstract class _$ForceLogoutCallbackNotifier extends $Notifier<ForceLogoutFn?> {
  ForceLogoutFn? build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<ForceLogoutFn?, ForceLogoutFn?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ForceLogoutFn?, ForceLogoutFn?>,
              ForceLogoutFn?,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// 필수 약관 미동의 감지 콜백 Provider
///
/// [ForceLogoutCallbackNotifier]와 같은 역전 패턴. auth 모듈이
/// `markNeedsAgreement` 호출을 등록한다.

@ProviderFor(RequiredTermsCallbackNotifier)
final requiredTermsCallbackProvider = RequiredTermsCallbackNotifierProvider._();

/// 필수 약관 미동의 감지 콜백 Provider
///
/// [ForceLogoutCallbackNotifier]와 같은 역전 패턴. auth 모듈이
/// `markNeedsAgreement` 호출을 등록한다.
final class RequiredTermsCallbackNotifierProvider
    extends $NotifierProvider<RequiredTermsCallbackNotifier, VoidCallback?> {
  /// 필수 약관 미동의 감지 콜백 Provider
  ///
  /// [ForceLogoutCallbackNotifier]와 같은 역전 패턴. auth 모듈이
  /// `markNeedsAgreement` 호출을 등록한다.
  RequiredTermsCallbackNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'requiredTermsCallbackProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$requiredTermsCallbackNotifierHash();

  @$internal
  @override
  RequiredTermsCallbackNotifier create() => RequiredTermsCallbackNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(VoidCallback? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<VoidCallback?>(value),
    );
  }
}

String _$requiredTermsCallbackNotifierHash() =>
    r'8e3fad1d90a483f51eeebc0f476e26078c3dc790';

/// 필수 약관 미동의 감지 콜백 Provider
///
/// [ForceLogoutCallbackNotifier]와 같은 역전 패턴. auth 모듈이
/// `markNeedsAgreement` 호출을 등록한다.

abstract class _$RequiredTermsCallbackNotifier
    extends $Notifier<VoidCallback?> {
  VoidCallback? build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<VoidCallback?, VoidCallback?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<VoidCallback?, VoidCallback?>,
              VoidCallback?,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Dio Provider (AuthInterceptor 포함)
///
/// 앱 생애주기 동안 유지 (keepAlive) — HTTP 클라이언트는 dispose되면 안 됨.
/// [forceLogoutCallbackNotifier]를 통해 강제 로그아웃 동작을 외부에서 주입받습니다.

@ProviderFor(dio)
final dioProvider = DioProvider._();

/// Dio Provider (AuthInterceptor 포함)
///
/// 앱 생애주기 동안 유지 (keepAlive) — HTTP 클라이언트는 dispose되면 안 됨.
/// [forceLogoutCallbackNotifier]를 통해 강제 로그아웃 동작을 외부에서 주입받습니다.

final class DioProvider extends $FunctionalProvider<Dio, Dio, Dio>
    with $Provider<Dio> {
  /// Dio Provider (AuthInterceptor 포함)
  ///
  /// 앱 생애주기 동안 유지 (keepAlive) — HTTP 클라이언트는 dispose되면 안 됨.
  /// [forceLogoutCallbackNotifier]를 통해 강제 로그아웃 동작을 외부에서 주입받습니다.
  DioProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dioProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$dioHash();

  @$internal
  @override
  $ProviderElement<Dio> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Dio create(Ref ref) {
    return dio(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Dio value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Dio>(value),
    );
  }
}

String _$dioHash() => r'a2dc2a4d6638a4d7981664386bfa110f23c311aa';
