/// 방장이 게임을 시작할 때 쓰는 티켓 (#818). 선언 순서가 기본으로 고르는 순서다
enum TicketType {
  /// 참가자마다 광고 티켓 1장
  ad('AD'),

  /// 방장의 프리미엄 티켓 1장
  premium('PREMIUM'),

  /// 참가자마다 맛보기 티켓 1장. 그 판만 길어도 [trialMaxMinutes]분 게임이 된다
  trial('TRIAL');

  /// 맛보기 게임의 최대 시간(분). 방 설정이 더 짧으면 방 설정을 따른다. 서버와 같은 값이다
  static const trialMaxMinutes = 10;

  const TicketType(this.apiValue);

  final String apiValue;
}
