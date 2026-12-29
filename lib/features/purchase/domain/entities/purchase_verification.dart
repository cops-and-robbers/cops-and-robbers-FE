/// 서버가 구매 한 건을 확인한 결과
enum PurchaseResult {
  /// 이번 요청으로 지급함
  granted,

  /// 전에 이미 지급한 구매 (앱이 꺼졌다가 같은 거래를 다시 보낸 경우 등)
  alreadyGranted,

  /// 다른 계정이 한 구매라 원래 주인에게 지급함
  grantedToOwner,

  /// 이미 환불된 구매
  refunded,

  /// 결제가 취소된 구매. 지급한 적이 없다
  canceled,

  /// 스토어 쪽 결제가 아직 끝나지 않음
  pending,

  /// 누가 산 것인지 몰라 서버가 보류함. 운영자가 연결하면 지급된다
  held,

  /// 이 앱 버전이 모르는 값. 서버가 먼저 바뀐 경우다
  unknown,
}

/// 구매 확인 응답 중 앱이 쓰는 부분
class PurchaseVerification {
  final PurchaseResult result;

  /// 스토어 거래를 마무리해도 되는지. 서버가 처리를 끝냈을 때만 true다.
  /// 앱은 [result]가 아니라 이 값으로 마무리 여부를 정한다.
  final bool finish;

  const PurchaseVerification({required this.result, required this.finish});
}
