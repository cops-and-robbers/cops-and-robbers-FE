/// 구매 한 건을 처리한 결과
enum PurchaseOutcome {
  /// 서버가 처리를 끝냈고 스토어 거래도 정리함
  /// (지급, 이미 지급, 원래 주인에게 지급, 환불된 거래 모두)
  completed,

  /// 스토어나 서버에서 결제가 아직 진행 중
  pending,

  /// 결제는 됐지만 서버 확인을 못 받음. 거래가 남아 있어 다음에 다시 시도된다
  confirmationDelayed,

  canceled,
  failed,
}
