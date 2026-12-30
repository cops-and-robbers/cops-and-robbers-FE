/// 방장이 게임을 시작할 때 쓰는 티켓 (#818). 선언 순서가 기본으로 고르는 순서다
enum TicketType {
  /// 참가자마다 광고 티켓 1장
  ad('AD'),

  /// 방장의 프리미엄 티켓 1장
  premium('PREMIUM'),

  /// 방장의 맛보기 티켓 1장. 그 판만 5분 게임이 된다
  trial('TRIAL');

  const TicketType(this.apiValue);

  final String apiValue;
}
