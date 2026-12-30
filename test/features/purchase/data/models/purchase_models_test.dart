import 'package:cops_and_robbers/features/purchase/data/models/purchase_models.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('both_ticket_kinds_are_read_when_server_sends_both', () {
    expect(
      TicketCountResponseModel.fromJson({'count': 7, 'adCount': 3, 'adMax': 5}),
      const TicketCountResponseModel(count: 7, adCount: 3, adMax: 5),
    );
  });

  // 광고 티켓을 아직 모르는 서버에서도 앱이 깨지지 않아야 한다
  test('ad_count_is_zero_when_server_only_knows_premium', () {
    final tickets = TicketCountResponseModel.fromJson({'count': 7});

    expect(tickets.adCount, 0);
    expect(tickets.adMax, 5);
  });

  test('trial_count_is_read_when_server_gives_a_first_time_ticket', () {
    final tickets = TicketCountResponseModel.fromJson({
      'count': 0,
      'trialCount': 1,
    });

    expect(tickets.trialCount, 1);
  });

  test('trial_count_is_zero_when_server_does_not_know_trial_tickets', () {
    expect(TicketCountResponseModel.fromJson({'count': 7}).trialCount, 0);
  });
}
