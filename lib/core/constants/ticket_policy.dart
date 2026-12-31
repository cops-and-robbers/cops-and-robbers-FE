/// 이 방에서 게임을 시작할 때 필요한 티켓. 서버가 게임 구역의 나라로 정한다 (#816)
enum TicketPolicy {
  /// 티켓 없이 시작한다
  none,

  /// 참가자 모두 광고 티켓 1장씩
  ad,

  /// 방장의 프리미엄 티켓 1장
  premium;

  /// 값이 없거나 이 앱이 모르는 값이면 [none]. 서버가 먼저 바뀌어도 시작을 막지 않는다
  static TicketPolicy fromJson(Object? raw) => switch (raw) {
    'AD' => ad,
    'PREMIUM' => premium,
    _ => none,
  };
}
