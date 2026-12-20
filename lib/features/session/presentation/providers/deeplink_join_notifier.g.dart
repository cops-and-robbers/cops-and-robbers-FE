// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'deeplink_join_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// 딥링크 초대 코드 수신 후 인증 확인 + join API 호출 + 에러 분기.
///
/// BuildContext 의존성이 없으므로 단위 테스트에서 ProviderContainer 만으로 검증 가능합니다.
/// UI 레이어가 [DeepLinkJoinOutcome] 을 받아 라우팅/토스트를 처리합니다.

@ProviderFor(DeepLinkJoinNotifier)
final deepLinkJoinProvider = DeepLinkJoinNotifierProvider._();

/// 딥링크 초대 코드 수신 후 인증 확인 + join API 호출 + 에러 분기.
///
/// BuildContext 의존성이 없으므로 단위 테스트에서 ProviderContainer 만으로 검증 가능합니다.
/// UI 레이어가 [DeepLinkJoinOutcome] 을 받아 라우팅/토스트를 처리합니다.
final class DeepLinkJoinNotifierProvider
    extends $AsyncNotifierProvider<DeepLinkJoinNotifier, void> {
  /// 딥링크 초대 코드 수신 후 인증 확인 + join API 호출 + 에러 분기.
  ///
  /// BuildContext 의존성이 없으므로 단위 테스트에서 ProviderContainer 만으로 검증 가능합니다.
  /// UI 레이어가 [DeepLinkJoinOutcome] 을 받아 라우팅/토스트를 처리합니다.
  DeepLinkJoinNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'deepLinkJoinProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$deepLinkJoinNotifierHash();

  @$internal
  @override
  DeepLinkJoinNotifier create() => DeepLinkJoinNotifier();
}

String _$deepLinkJoinNotifierHash() =>
    r'b2c9bcf09b4d7c937e4bddd63e9edd845ab754a7';

/// 딥링크 초대 코드 수신 후 인증 확인 + join API 호출 + 에러 분기.
///
/// BuildContext 의존성이 없으므로 단위 테스트에서 ProviderContainer 만으로 검증 가능합니다.
/// UI 레이어가 [DeepLinkJoinOutcome] 을 받아 라우팅/토스트를 처리합니다.

abstract class _$DeepLinkJoinNotifier extends $AsyncNotifier<void> {
  FutureOr<void> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<void>, void>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<void>, void>,
              AsyncValue<void>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
