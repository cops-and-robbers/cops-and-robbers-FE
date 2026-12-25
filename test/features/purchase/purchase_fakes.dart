import 'dart:async';

import 'package:cops_and_robbers/features/purchase/domain/entities/purchase_verification.dart';
import 'package:cops_and_robbers/features/purchase/domain/entities/store_purchase.dart';
import 'package:cops_and_robbers/features/purchase/domain/repositories/purchase_repository.dart';
import 'package:cops_and_robbers/features/purchase/domain/repositories/store_gateway.dart';

/// 서버 자리. 다음 응답이나 예외를 정해 두고, [hold]로 응답을 붙잡아 둘 수 있다.
class FakePurchaseRepository implements PurchaseRepository {
  PurchaseVerification? next;
  Object? error;
  Completer<PurchaseVerification>? _held;

  String accountToken = '3f2b6c1e-8a4d-4e0b-9a51-0c2f7d6e1b90';
  int ticketCount = 0;

  int appleCalls = 0;
  int googleCalls = 0;
  ({String productId, String purchaseToken})? lastGoogle;

  int get verifyCalls => appleCalls + googleCalls;

  void hold() => _held = Completer<PurchaseVerification>();
  void release(PurchaseVerification v) => _held!.complete(v);

  Future<PurchaseVerification> _respond() async {
    if (_held != null) return _held!.future;
    if (error != null) throw error!;
    return next!;
  }

  @override
  Future<PurchaseVerification> verifyApplePurchase({
    required String transactionId,
  }) {
    appleCalls++;
    return _respond();
  }

  @override
  Future<PurchaseVerification> verifyGooglePurchase({
    required String productId,
    required String purchaseToken,
  }) {
    googleCalls++;
    lastGoogle = (productId: productId, purchaseToken: purchaseToken);
    return _respond();
  }

  @override
  Future<String> getAccountToken() async => accountToken;

  @override
  Future<Map<String, int>> getTicketProducts() => throw UnimplementedError();

  @override
  Future<int> getTicketCount() async => ticketCount;
}

/// 스토어 자리. 마무리된 거래를 [finished]에 쌓는다.
///
/// 실제 스토어처럼, 끝내지 않은 거래([unfinished])는 [requestUnfinished]를
/// 부를 때마다 [purchases]로 다시 올라온다.
class FakeStoreGateway implements StoreGateway {
  final _purchases = StreamController<StorePurchase>.broadcast();
  final finished = <StorePurchase>[];
  final unfinished = <StorePurchase>[];
  final accountTokens = <String>[];
  Object? finishError;
  Object? buyError;
  Completer<void>? sheet;
  int recheckCalls = 0;

  void emit(StorePurchase purchase) => _purchases.add(purchase);

  @override
  Future<void> finish(StorePurchase purchase) async {
    if (finishError != null) throw finishError!;
    finished.add(purchase);
    unfinished.remove(purchase);
  }

  @override
  Stream<StorePurchase> get purchases => _purchases.stream;

  @override
  Future<void> requestUnfinished() async {
    recheckCalls++;
    unfinished.toList().forEach(emit);
  }

  @override
  Future<List<StoreProduct>> queryProducts(Set<String> ids) =>
      throw UnimplementedError();

  @override
  Future<void> buy(
    StoreProduct product, {
    required String accountToken,
    required bool consumable,
  }) async {
    accountTokens.add(accountToken);
    if (buyError != null) throw buyError!;
    await sheet?.future;
  }
}

const ticket5 = StoreProduct(
  id: 'ticket_5',
  price: '₩4,000',
  rawPrice: 4000,
  currencyCode: 'KRW',
  currencySymbol: '₩',
);

StorePurchase applePurchased(String? transactionId) => StorePurchase(
  productId: 'credits_10',
  platform: StorePlatform.apple,
  status: StorePurchaseStatus.purchased,
  transactionId: transactionId,
);

StorePurchase googlePurchased(
  String purchaseToken, {
  String productId = 'credits_10',
}) => StorePurchase(
  productId: productId,
  platform: StorePlatform.google,
  status: StorePurchaseStatus.purchased,
  purchaseToken: purchaseToken,
);

const granted = PurchaseVerification(
  result: PurchaseResult.granted,
  finish: true,
);
