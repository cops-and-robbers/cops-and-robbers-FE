import 'package:flutter/widgets.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/services/ads/rewarded_ad_service.dart';
import '../../../session/presentation/providers/session_provider.dart';
import '../../../session/presentation/providers/waiting_room_participants_provider.dart';
import '../../data/models/purchase_models.dart';
import 'purchase_provider.dart';

part 'ad_ticket_provider.g.dart';

enum AdTicketPhase { idle, loadingAd, granting }

enum AdTicketOutcome {
  /// 티켓이 들어왔다
  granted,

  /// 광고는 봤는데 티켓이 아직 안 들어왔다
  delayed,

  /// 광고를 중간에 닫았다
  dismissed,

  /// 광고가 없어 이번 판만 티켓 없이 통과한다
  waived,

  /// 광고가 없다. 티켓은 이미 있어 통과할 필요가 없다
  noAd,

  /// 광고 티켓이 가득 찼다
  full,

  failed,
}

/// 대기방에서 광고를 보고 티켓을 받는 흐름 (#816)
///
/// 티켓은 구글의 시청 알림을 받은 서버가 넣는다. 앱은 늘어났는지 확인만 한다.
@riverpod
class AdTicket extends _$AdTicket {
  /// 광고를 본 뒤 장수를 다시 묻는 간격(초)
  static const _checkDelays = [1, 1, 2, 3, 5];

  @override
  AdTicketPhase build(int gameId) => AdTicketPhase.idle;

  /// 이미 진행 중이거나 도중에 대기방을 떠났으면 null
  ///
  /// [canShow]는 광고를 띄우기 직전에 대기방이 광고를 띄워도 되는 상태인지 답한다.
  Future<AdTicketOutcome?> watchAd({required bool Function() canShow}) async {
    if (state != AdTicketPhase.idle) return null;
    state = AdTicketPhase.loadingAd;
    try {
      return await _watchAd(canShow);
    } catch (e) {
      debugPrint('[AdTicket] ⚠️ 광고 티켓 실패: $e');
      return ref.mounted ? AdTicketOutcome.failed : null;
    } finally {
      if (ref.mounted) {
        state = AdTicketPhase.idle;
        ref.invalidate(ticketBalanceProvider);
      }
    }
  }

  Future<AdTicketOutcome?> _watchAd(bool Function() canShow) async {
    final tickets = ref.read(purchaseRemoteDataSourceProvider);
    final before = await tickets.getTicketCount();
    if (before.adCount >= before.adMax) return AdTicketOutcome.full;
    final token = (await tickets.getAccountToken()).accountToken;
    if (!ref.mounted) return null;

    final result = await ref
        .read(rewardedAdServiceProvider)
        .show(userId: token, canShow: () => _isAppInFront() && canShow());
    if (!ref.mounted) return null;

    switch (result) {
      case RewardedAdResult.earned:
        state = AdTicketPhase.granting;
        return _waitForGrant(before);
      case RewardedAdResult.dismissed:
        return AdTicketOutcome.dismissed;
      case RewardedAdResult.unavailable:
        if (before.adCount > 0) return AdTicketOutcome.noAd;
        await ref.read(sessionRemoteDataSourceProvider).requestTicketWaiver(
          gameId,
          {'reason': 'AD_UNAVAILABLE'},
        );
        await _refreshRoom();
        return AdTicketOutcome.waived;
    }
  }

  Future<AdTicketOutcome?> _waitForGrant(
    TicketCountResponseModel before,
  ) async {
    for (final seconds in _checkDelays) {
      await Future<void>.delayed(Duration(seconds: seconds));
      if (!ref.mounted) return null;
      try {
        final now = await ref
            .read(purchaseRemoteDataSourceProvider)
            .getTicketCount();
        if (now.adCount > before.adCount) {
          await _refreshRoom();
          return AdTicketOutcome.granted;
        }
      } catch (e) {
        debugPrint('[AdTicket] 장수 확인 실패, 다시 묻는다: $e');
      }
    }
    return AdTicketOutcome.delayed;
  }

  Future<void> _refreshRoom() async {
    if (!ref.mounted) return;
    await ref
        .read(waitingRoomParticipantsProvider.notifier)
        .refreshTickets(gameId);
  }

  bool _isAppInFront() {
    final lifecycle = WidgetsBinding.instance.lifecycleState;
    return ref.mounted &&
        (lifecycle == null || lifecycle == AppLifecycleState.resumed);
  }
}
