import 'dart:async';

import 'package:cops_and_robbers/core/errors/app_exception.dart';
import 'package:cops_and_robbers/features/purchase/data/datasources/in_app_purchase_store_gateway.dart';
import 'package:cops_and_robbers/features/purchase/domain/entities/store_purchase.dart';
import 'package:cops_and_robbers/features/purchase/domain/repositories/store_gateway.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:in_app_purchase_storekit/store_kit_2_wrappers.dart';

/// 플러그인 자리. iOS 구현의 실제 제약(autoConsume이 꺼져 있으면 assert)을 흉내 낸다.
class _FakeInAppPurchase implements InAppPurchase {
  bool opensPaymentSheet = true;
  Object? buyError;
  PurchaseDetails? completed;
  final _restored = StreamController<List<PurchaseDetails>>.broadcast();
  List<PurchaseDetails> leftovers = [];
  bool? lastAutoConsume;
  List<PurchaseDetails> updates = [];

  @override
  Stream<List<PurchaseDetails>> get purchaseStream =>
      updates.isEmpty ? _restored.stream : Stream.value(updates);

  @override
  Future<void> restorePurchases({String? applicationUserName}) async {
    // iOS의 restorePurchases는 소모성 상품을 돌려주지 않는다
    if (defaultTargetPlatform == TargetPlatform.android) {
      _restored.add(leftovers);
    }
  }

  @override
  Future<void> completePurchase(PurchaseDetails purchase) async =>
      completed = purchase;

  @override
  Future<bool> buyConsumable({
    required PurchaseParam purchaseParam,
    bool autoConsume = true,
  }) async {
    assert(autoConsume || defaultTargetPlatform == TargetPlatform.android);
    lastAutoConsume = autoConsume;
    if (buyError != null) throw buyError!;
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

  // 지난번에 산 5장 팩이 확인되지 않은 채 남아 있는데 같은 팩을 또 산 경우
  test('buy_throws_unfinished_when_storekit_reports_duplicate', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    iap.buyError = PlatformException(code: 'storekit_duplicate_product_object');

    await expectLater(buy(), throwsA(isA<UnfinishedPurchaseException>()));
  });

  // 같은 상황을 Play는 결제 오류로 알려 준다. 카드 거절과 구분해야 한다.
  test('purchases_report_already_owned_when_play_says_so', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    PurchaseDetails playError(String message) =>
        PurchaseDetails(
            purchaseID: '',
            productID: '',
            status: PurchaseStatus.error,
            transactionDate: null,
            verificationData: PurchaseVerificationData(
              localVerificationData: '',
              serverVerificationData: '',
              source: 'google_play',
            ),
          )
          ..error = IAPError(
            source: 'google_play',
            code: 'purchase_error',
            message: message,
          );
    iap.updates = [
      playError('BillingResponse.itemAlreadyOwned'),
      playError('BillingResponse.error'),
    ];

    expect(await gateway.purchases.map((p) => p.status).take(2).toList(), [
      StorePurchaseStatus.alreadyOwned,
      StorePurchaseStatus.failed,
    ]);
  });

  // 결제 직후 앱이 꺼진 아이폰. 다시 켜면 남은 거래가 올라오고,
  // 서버 확인 뒤 그 거래 번호로 마무리할 수 있어야 한다.
  test('requestUnfinished_delivers_finishable_purchase_when_on_ios', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    gateway = InAppPurchaseStoreGateway(
      iap,
      () async => [
        SK2Transaction(
          id: '2000000123456789',
          originalId: '2000000123456789',
          productId: 'ticket_5',
          purchaseDate: '1766620800000',
          appAccountToken: null,
        ),
      ],
    );
    final next = gateway.purchases.first;

    await gateway.requestUnfinished();
    final purchase = await next;
    await gateway.finish(purchase);

    expect(purchase.status, StorePurchaseStatus.purchased);
    expect(purchase.transactionId, '2000000123456789');
    expect(iap.completed!.purchaseID, '2000000123456789');
  });

  // 안드로이드는 남은 구매를 조회로 되찾는다. 결제 대기 건도 "복원됨"으로 오므로
  // 앱이 지급을 판단하지 않고 서버에 물어볼 구매로 넘긴다.
  test(
    'requestUnfinished_delivers_restored_purchase_when_on_android',
    () async {
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      iap.leftovers = [
        PurchaseDetails(
          purchaseID: 'GPA.1',
          productID: 'ticket_5',
          status: PurchaseStatus.restored,
          transactionDate: null,
          verificationData: PurchaseVerificationData(
            localVerificationData: '',
            serverVerificationData: 'tok-1',
            source: 'google_play',
          ),
        ),
      ];
      final next = gateway.purchases.first;

      await gateway.requestUnfinished();

      expect((await next).status, StorePurchaseStatus.purchased);
      expect((await next).purchaseToken, 'tok-1');
    },
  );
}
