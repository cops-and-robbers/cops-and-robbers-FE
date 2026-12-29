/// 구매 한 건을 처리한 결과
enum PurchaseOutcome {
  /// 내 계정에 지급됨 (전에 이미 지급된 거래도 포함)
  granted,

  /// 다른 계정이 한 구매라 그 계정에 지급됨. 나에게 들어온 것은 없다
  grantedToOwner,

  /// 이미 환불된 구매라 지급할 것이 없음
  refunded,

  /// 스토어에서 결제가 취소된 구매라 지급할 것이 없음
  paymentCanceled,

  /// 서버가 끝냈지만 이 앱 버전이 모르는 결과. 지급됐다고 단정하지 않는다
  closed,

  /// 스토어나 서버에서 결제가 아직 진행 중
  pending,

  /// 돈이 나갔을 수 있지만 서버 확인이 끝나지 않음. 거래가 남아 있어
  /// 로그인하거나 앱으로 돌아올 때 다시 확인한다
  confirmationDelayed,

  /// 스토어에 없는 거래. 다시 보내도 답이 같아 문의로 안내한다
  notFound,

  /// 사용자가 결제 창을 닫음
  canceled,
  failed,
}
