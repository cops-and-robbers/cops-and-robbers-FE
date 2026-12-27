import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart' show AppLifecycleState;
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/services/lifecycle/lifecycle_provider.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../../domain/entities/purchase_outcome.dart';
import '../../domain/entities/store_purchase.dart';
import 'purchase_provider.dart';

part 'purchase_session_provider.g.dart';

/// 로그인~로그아웃 동안 스토어 구매를 받아 처리한다
///
/// 상점 화면이 아니라 여기가 스트림을 듣는다. 끝내지 못한 구매는 화면과
/// 상관없이 올라오기 때문이다. 로그아웃 상태에서는 듣지 않는다. 그동안의
/// 거래는 스토어에 남아 있어, 로그인할 때의 재확인으로 되찾는다.
///
/// 상태는 가장 최근 구매의 결과다. 화면은 `ref.listen`으로 받는다.
@Riverpod(keepAlive: true)
class PurchaseSession extends _$PurchaseSession {
  bool _opening = false;

  @override
  PurchaseOutcome? build() {
    final userId = ref.watch(currentUserIdProvider);
    if (userId == null) return null;

    final coordinator = ref.watch(purchaseCoordinatorProvider);
    final sub = ref.watch(storeGatewayProvider).purchases.listen(
      (purchase) async {
        final outcome = await coordinator.handle(purchase);
        if (outcome != null) _report(userId, outcome);
      },
      onError: (Object e) =>
          debugPrint('[Purchase] ❌ 구매 스트림 오류: ${e.runtimeType}'),
    );
    ref.onDispose(sub.cancel);

    ref.listen(lifecycleStateProvider, (_, next) {
      if (next.value == AppLifecycleState.resumed) coordinator.recheck();
    });
    coordinator.recheck();
    return null;
  }

  /// 결제 창을 띄운다. 창을 여는 중에 또 누르면 무시한다
  Future<void> buy(StoreProduct product) async {
    final userId = ref.read(currentUserIdProvider);
    if (_opening || userId == null) return;
    _opening = true;
    try {
      final failure = await ref.read(purchaseCoordinatorProvider).buy(product);
      if (failure != null) _report(userId, failure);
    } finally {
      _opening = false;
    }
  }

  void _report(int userId, PurchaseOutcome outcome) {
    // 확인을 기다리는 사이 계정이 바뀌었으면 남의 결과다
    if (!ref.mounted || ref.read(currentUserIdProvider) != userId) return;
    ref.invalidate(ticketCountProvider);
    state = outcome;
  }

  /// 연달아 산 두 건의 결과가 같아도 화면은 둘 다 알아야 한다
  @override
  bool updateShouldNotify(PurchaseOutcome? previous, PurchaseOutcome? next) =>
      true;
}
