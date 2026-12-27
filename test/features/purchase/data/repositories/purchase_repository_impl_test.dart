import 'package:cops_and_robbers/core/errors/app_exception.dart';
import 'package:cops_and_robbers/features/purchase/data/datasources/purchase_remote_datasource.dart';
import 'package:cops_and_robbers/features/purchase/data/models/purchase_models.dart';
import 'package:cops_and_robbers/features/purchase/data/repositories/purchase_repository_impl.dart';
import 'package:cops_and_robbers/features/purchase/domain/entities/purchase_verification.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

/// 서버 응답 JSON을 그대로 넣어 두는 가짜 데이터소스.
/// 모델의 fromJson까지 실제 코드로 지나가게 하려고 Map으로 받는다.
class _FakePurchaseRemoteDataSource implements PurchaseRemoteDataSource {
  Map<String, dynamic>? accountTokenResponse;
  Map<String, dynamic>? productsResponse;
  Map<String, dynamic>? ticketCountResponse;
  Map<String, dynamic>? verifyResponse;
  Object? errorToThrow;

  String? lastAppleTransactionId;
  GooglePurchaseRequestModel? lastGoogleRequest;

  @override
  Future<AccountTokenResponseModel> getAccountToken() async {
    if (errorToThrow != null) throw errorToThrow!;
    return AccountTokenResponseModel.fromJson(accountTokenResponse!);
  }

  @override
  Future<PurchaseProductsResponseModel> getProducts() async {
    if (errorToThrow != null) throw errorToThrow!;
    return PurchaseProductsResponseModel.fromJson(productsResponse!);
  }

  @override
  Future<TicketCountResponseModel> getTicketCount() async {
    if (errorToThrow != null) throw errorToThrow!;
    return TicketCountResponseModel.fromJson(ticketCountResponse!);
  }

  @override
  Future<PurchaseVerificationResponseModel> verifyApplePurchase(
    ApplePurchaseRequestModel request,
  ) async {
    lastAppleTransactionId = request.transactionId;
    if (errorToThrow != null) throw errorToThrow!;
    return PurchaseVerificationResponseModel.fromJson(verifyResponse!);
  }

  @override
  Future<PurchaseVerificationResponseModel> verifyGooglePurchase(
    GooglePurchaseRequestModel request,
  ) async {
    lastGoogleRequest = request;
    if (errorToThrow != null) throw errorToThrow!;
    return PurchaseVerificationResponseModel.fromJson(verifyResponse!);
  }
}

DioException _dioError(int statusCode) => DioException(
  requestOptions: RequestOptions(path: '/api/purchases/apple'),
  response: Response(
    requestOptions: RequestOptions(path: '/api/purchases/apple'),
    statusCode: statusCode,
    data: {
      'title': 'error',
      'status': statusCode,
      'detail': 'msg',
      'instance': '/api/purchases/apple',
    },
  ),
  type: DioExceptionType.badResponse,
);

void main() {
  late _FakePurchaseRemoteDataSource fake;
  late PurchaseRepositoryImpl repo;

  setUp(() {
    fake = _FakePurchaseRemoteDataSource();
    repo = PurchaseRepositoryImpl(fake);
  });

  group('구매 확인', () {
    // 방장이 아이폰에서 결제를 마쳤고 서버가 바로 지급한 경우.
    // 서버는 잔액 같은 값도 함께 주지만 뼈대는 result와 finish만 읽는다.
    test(
      'verifyApplePurchase_returns_granted_and_finish_when_server_grants',
      () async {
        fake.verifyResponse = {
          'result': 'GRANTED',
          'finish': true,
          'credits': 10,
          'balance': 17,
        };

        final v = await repo.verifyApplePurchase(
          transactionId: '2000000123456789',
        );

        expect(v.result, PurchaseResult.granted);
        expect(v.finish, isTrue);
        expect(fake.lastAppleTransactionId, '2000000123456789');
      },
    );

    // 안드로이드에서 편의점 결제를 골라 아직 돈을 내지 않은 경우
    test('verifyGooglePurchase_returns_pending_without_finish_when_payment_is_pending', () async {
      fake.verifyResponse = {'result': 'PENDING', 'finish': false};

      final v = await repo.verifyGooglePurchase(
        productId: 'credits_10',
        purchaseToken: 'tok-1',
      );

      expect(v.result, PurchaseResult.pending);
      expect(v.finish, isFalse);
      expect(
        fake.lastGoogleRequest,
        const GooglePurchaseRequestModel(
          productId: 'credits_10',
          purchaseToken: 'tok-1',
        ),
      );
    });

    // 서버가 구매 주인을 몰라 보류한 경우
    test('verifyApplePurchase_returns_held_when_owner_is_unknown', () async {
      fake.verifyResponse = {'result': 'HELD', 'finish': false};

      final v = await repo.verifyApplePurchase(transactionId: 't1');

      expect(v.result, PurchaseResult.held);
      expect(v.finish, isFalse);
    });

    // 편의점 결제를 고르고 기한 안에 돈을 내지 않아 취소된 경우
    test(
      'verifyGooglePurchase_returns_canceled_when_payment_was_canceled',
      () async {
        fake.verifyResponse = {'result': 'CANCELED', 'finish': true};

        final v = await repo.verifyGooglePurchase(
          productId: 'ticket_5',
          purchaseToken: 'tok-1',
        );

        expect(v.result, PurchaseResult.canceled);
        expect(v.finish, isTrue);
      },
    );

    // 서버가 먼저 배포돼, 이 앱 버전이 모르는 결과 값을 주는 경우.
    // 앱이 죽지 않고 마무리 여부는 서버가 준 finish를 따라야 한다.
    test('verifyApplePurchase_returns_unknown_and_keeps_finish_when_result_is_unrecognized', () async {
      fake.verifyResponse = {'result': 'GRANTED_WITH_BONUS', 'finish': true};

      final v = await repo.verifyApplePurchase(transactionId: 't1');

      expect(v.result, PurchaseResult.unknown);
      expect(v.finish, isTrue);
    });

    // finish가 빠진 응답이면 거래를 끝내지 않는다.
    // 끝내 버리면 지급되지 않은 결제를 다시 확인할 방법이 없어진다.
    test(
      'verifyApplePurchase_defaults_finish_to_false_when_field_is_missing',
      () async {
        fake.verifyResponse = {'result': 'GRANTED'};

        final v = await repo.verifyApplePurchase(transactionId: 't1');

        expect(v.finish, isFalse);
      },
    );

    test(
      'verifyApplePurchase_throws_app_exception_when_server_returns_500',
      () async {
        fake.errorToThrow = _dioError(500);

        expect(
          () => repo.verifyApplePurchase(transactionId: 't1'),
          throwsA(isA<AppException>()),
        );
      },
    );
  });

  group('상품과 결제용 토큰', () {
    // 서버가 장수 없이 상품만 먼저 등록한 경우. 몇 장인지 모르는 상품은 팔 수 없다
    test(
      'getTicketProducts_skips_product_when_ticket_count_is_missing',
      () async {
        fake.productsResponse = {
          'products': [
            {'productId': 'ticket_1', 'count': 1},
            {'productId': 'ticket_5', 'count': 5},
            {'productId': 'ticket_10'},
          ],
        };

        expect(await repo.getTicketProducts(), {'ticket_1': 1, 'ticket_5': 5});
      },
    );

    // 산 티켓을 쓴 뒤 환불받아 장수가 모자란 방장
    test(
      'getTicketCount_returns_negative_when_used_ticket_was_refunded',
      () async {
        fake.ticketCountResponse = {'count': -1};

        expect(await repo.getTicketCount(), -1);
      },
    );

    test('getAccountToken_returns_token_when_server_responds', () async {
      fake.accountTokenResponse = {
        'accountToken': '3f2b6c1e-8a4d-4e0b-9a51-0c2f7d6e1b90',
      };

      expect(
        await repo.getAccountToken(),
        '3f2b6c1e-8a4d-4e0b-9a51-0c2f7d6e1b90',
      );
    });
  });
}
