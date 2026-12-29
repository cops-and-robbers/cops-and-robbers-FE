import 'package:dio/dio.dart';

import '../../../../core/errors/app_exception.dart';
import '../../../../core/network/dio_exception_handler.dart';
import '../../domain/entities/purchase_verification.dart';
import '../../domain/repositories/purchase_repository.dart';
import '../datasources/purchase_remote_datasource.dart';
import '../models/purchase_models.dart';

/// Purchase Repository 구현체
class PurchaseRepositoryImpl implements PurchaseRepository {
  final PurchaseRemoteDataSource _dataSource;

  PurchaseRepositoryImpl(this._dataSource);

  @override
  Future<String> getAccountToken() =>
      _call(() async => (await _dataSource.getAccountToken()).accountToken);

  @override
  Future<Map<String, int>> getTicketProducts() => _call(
    () async => {
      // 몇 장인지 모르는 상품은 화면에 팔 수 없다
      for (final p in (await _dataSource.getProducts()).products)
        if (p.count case final count? when count > 0) p.productId: count,
    },
  );

  @override
  Future<int> getTicketCount() =>
      _call(() async => (await _dataSource.getTicketCount()).count);

  @override
  Future<PurchaseVerification> verifyApplePurchase({
    required String transactionId,
  }) => _call(
    () async => _toVerification(
      await _dataSource.verifyApplePurchase(
        ApplePurchaseRequestModel(transactionId: transactionId),
      ),
    ),
  );

  @override
  Future<PurchaseVerification> verifyGooglePurchase({
    required String productId,
    required String purchaseToken,
  }) => _call(
    () async => _toVerification(
      await _dataSource.verifyGooglePurchase(
        GooglePurchaseRequestModel(
          productId: productId,
          purchaseToken: purchaseToken,
        ),
      ),
    ),
  );

  Future<T> _call<T>(Future<T> Function() request) async {
    try {
      return await request();
    } on DioException catch (e) {
      throw DioExceptionHandler.handle(e);
    } catch (e) {
      // 응답 모양이 예상과 다를 때(필수 필드 누락 등)도 앱 예외로 바꿔 던진다
      throw ServerException(
        message: '결제 정보를 처리하는 중 오류가 발생했습니다.',
        messageKey: 'errorUnknown',
        originalException: e,
      );
    }
  }

  PurchaseVerification _toVerification(PurchaseVerificationResponseModel m) =>
      PurchaseVerification(result: _toResult(m.result), finish: m.finish);

  PurchaseResult _toResult(String? raw) => switch (raw) {
    'GRANTED' => PurchaseResult.granted,
    'ALREADY_GRANTED' => PurchaseResult.alreadyGranted,
    'GRANTED_TO_OWNER' => PurchaseResult.grantedToOwner,
    'REFUNDED' => PurchaseResult.refunded,
    'CANCELED' => PurchaseResult.canceled,
    'PENDING' => PurchaseResult.pending,
    'HELD' => PurchaseResult.held,
    _ => PurchaseResult.unknown,
  };
}
