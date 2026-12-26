// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'purchase_session_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// 로그인~로그아웃 동안 스토어 구매를 받아 처리한다
///
/// 상점 화면이 아니라 여기가 스트림을 듣는다. 끝내지 못한 구매는 화면과
/// 상관없이 올라오기 때문이다. 로그아웃 상태에서는 듣지 않는다. 그동안의
/// 거래는 스토어에 남아 있어, 로그인할 때의 재확인으로 되찾는다.
///
/// 상태는 가장 최근 구매의 결과다. 화면은 `ref.listen`으로 받는다.

@ProviderFor(PurchaseSession)
final purchaseSessionProvider = PurchaseSessionProvider._();

/// 로그인~로그아웃 동안 스토어 구매를 받아 처리한다
///
/// 상점 화면이 아니라 여기가 스트림을 듣는다. 끝내지 못한 구매는 화면과
/// 상관없이 올라오기 때문이다. 로그아웃 상태에서는 듣지 않는다. 그동안의
/// 거래는 스토어에 남아 있어, 로그인할 때의 재확인으로 되찾는다.
///
/// 상태는 가장 최근 구매의 결과다. 화면은 `ref.listen`으로 받는다.
final class PurchaseSessionProvider
    extends $NotifierProvider<PurchaseSession, PurchaseOutcome?> {
  /// 로그인~로그아웃 동안 스토어 구매를 받아 처리한다
  ///
  /// 상점 화면이 아니라 여기가 스트림을 듣는다. 끝내지 못한 구매는 화면과
  /// 상관없이 올라오기 때문이다. 로그아웃 상태에서는 듣지 않는다. 그동안의
  /// 거래는 스토어에 남아 있어, 로그인할 때의 재확인으로 되찾는다.
  ///
  /// 상태는 가장 최근 구매의 결과다. 화면은 `ref.listen`으로 받는다.
  PurchaseSessionProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'purchaseSessionProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$purchaseSessionHash();

  @$internal
  @override
  PurchaseSession create() => PurchaseSession();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PurchaseOutcome? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PurchaseOutcome?>(value),
    );
  }
}

String _$purchaseSessionHash() => r'f472fab5f1e6d8fb8cb1342d5dc806210eb27339';

/// 로그인~로그아웃 동안 스토어 구매를 받아 처리한다
///
/// 상점 화면이 아니라 여기가 스트림을 듣는다. 끝내지 못한 구매는 화면과
/// 상관없이 올라오기 때문이다. 로그아웃 상태에서는 듣지 않는다. 그동안의
/// 거래는 스토어에 남아 있어, 로그인할 때의 재확인으로 되찾는다.
///
/// 상태는 가장 최근 구매의 결과다. 화면은 `ref.listen`으로 받는다.

abstract class _$PurchaseSession extends $Notifier<PurchaseOutcome?> {
  PurchaseOutcome? build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<PurchaseOutcome?, PurchaseOutcome?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<PurchaseOutcome?, PurchaseOutcome?>,
              PurchaseOutcome?,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
