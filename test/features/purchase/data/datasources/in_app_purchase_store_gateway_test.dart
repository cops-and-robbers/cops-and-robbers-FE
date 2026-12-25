import 'package:cops_and_robbers/core/errors/app_exception.dart';
import 'package:cops_and_robbers/features/purchase/data/datasources/in_app_purchase_store_gateway.dart';
import 'package:cops_and_robbers/features/purchase/domain/entities/store_purchase.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:in_app_purchase/in_app_purchase.dart';

/// 플러그인 자리. iOS 구현의 실제 제약(autoConsume이 꺼져 있으면 assert)을 흉내 낸다.
class _FakeInAppPurchase implements InAppPurchase {
  bool opensPaymentSheet = true;
  bool? lastAutoConsume;
  List<PurchaseDetails> updates = [];

  @override
  Stream<List<PurchaseDetails>> get purchaseStream => Stream.value(updates);

  @override
  Future<bool> buyConsumable({
    required PurchaseParam purchaseParam,
    bool autoConsume = true,
  }) async {
    assert(autoConsume || defaultTargetPlatform == TargetPlatform.android);
    lastAutoConsume = autoConsume;
    return opensPaymentSheet;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

final _credits10 = StoreProduct(
  id: 'credits_10',
  price: r'$1.99',
  rawPrice: 1.99,
  currencyCode: 'USD',
  currencySymbol: r'$',
  raw: ProductDetails(
    id: 'credits_10',
    title: '10 credits',
    description: '',
    price: r'$1.99',
    rawPrice: 1.99,
    currencyCode: 'USD',
  ),
);

void main() {
  late _FakeInAppPurchase iap;
  late InAppPurchaseStoreGateway gateway;

  setUp(() {
    iap = _FakeInAppPurchase();
    gateway = InAppPurchaseStoreGateway(iap);
  });
  tearDown(() => debugDefaultTargetPlatformOverride = null);

  Future<void> buy() =>
      gateway.buy(_credits10, accountToken: 'uuid-1', consumable: true);

  // 방장이 아이폰에서 10크레딧 구매 버튼을 누른 경우
  test('buy_opens_payment_sheet_when_consumable_is_bought_on_ios', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;

    await expectLater(buy(), completes);
  });

  // 안드로이드에서 앱이 먼저 소비하면, 서버 확인 실패 때 결제를 되찾을 수 없다
  test('buy_leaves_consumption_to_server_when_on_android', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;

    await buy();

    expect(iap.lastAutoConsume, isFalse);
  });

  // Play 스토어가 결제 창을 못 띄운 경우. 스트림으로는 아무것도 안 오므로
  // 여기서 알리지 않으면 구매 버튼이 끝없이 로딩된다.
  test('buy_throws_when_store_cannot_open_payment_sheet', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    iap.opensPaymentSheet = false;

    await expectLater(buy(), throwsA(isA<AppException>()));
  });

  // Play가 구매 목록 없이 "성공"만 알려 주면 플러그인은 토큰을 빈 문자열로 채운다
  test(
    'purchases_have_no_token_when_play_reports_success_without_purchase',
    () async {
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      iap.updates = [
        PurchaseDetails(
          purchaseID: '',
          productID: '',
          status: PurchaseStatus.purchased,
          transactionDate: null,
          verificationData: PurchaseVerificationData(
            localVerificationData: '',
            serverVerificationData: '',
            source: 'google_play',
          ),
        ),
      ];

      expect((await gateway.purchases.first).purchaseToken, isNull);
    },
  );
}
