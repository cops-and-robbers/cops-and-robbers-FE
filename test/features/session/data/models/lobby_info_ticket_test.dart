import 'package:cops_and_robbers/core/constants/ticket_policy.dart';
import 'package:cops_and_robbers/features/session/data/models/lobby_info_response.dart';
import 'package:flutter_test/flutter_test.dart';

LobbyInfoResponse _lobby(Map<String, dynamic> extra) =>
    LobbyInfoResponse.fromJson({
      'myParticipantId': 1,
      'hostParticipantId': 1,
      'participants': [
        {'participantId': 1, 'nickname': '방장', 'team': 'POLICE'},
      ],
      ...extra,
    });

void main() {
  test('room_needs_ad_tickets_when_server_says_ad', () {
    expect(_lobby({'ticketPolicy': 'AD'}).ticketPolicy, TicketPolicy.ad);
    expect(
      _lobby({'ticketPolicy': 'PREMIUM'}).ticketPolicy,
      TicketPolicy.premium,
    );
  });

  // 티켓을 모르는 지금 서버, 그리고 나중에 종류가 늘어난 서버
  test('room_needs_no_ticket_when_policy_is_missing_or_unknown', () {
    expect(_lobby({}).ticketPolicy, TicketPolicy.none);
    expect(_lobby({'ticketPolicy': null}).ticketPolicy, TicketPolicy.none);
    expect(_lobby({'ticketPolicy': 'GOLD'}).ticketPolicy, TicketPolicy.none);
    expect(_lobby({}).participants.single.ticketReady, isNull);
  });
}
