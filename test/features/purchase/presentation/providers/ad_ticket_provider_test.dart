import 'dart:async';

import 'package:cops_and_robbers/core/constants/ticket_policy.dart';
import 'package:cops_and_robbers/core/services/ads/rewarded_ad_service.dart';
import 'package:cops_and_robbers/features/lobby/data/models/lobby_event_dto.dart';
import 'package:cops_and_robbers/features/purchase/data/datasources/purchase_remote_datasource.dart';
import 'package:cops_and_robbers/features/purchase/data/models/purchase_models.dart';
import 'package:cops_and_robbers/features/purchase/presentation/providers/ad_ticket_provider.dart';
import 'package:cops_and_robbers/features/purchase/presentation/providers/purchase_provider.dart';
import 'package:cops_and_robbers/features/session/data/datasources/session_remote_datasource.dart';
import 'package:cops_and_robbers/features/session/data/models/lobby_info_response.dart';
import 'package:cops_and_robbers/features/session/presentation/providers/session_provider.dart';
import 'package:cops_and_robbers/features/session/presentation/providers/waiting_room_participants_provider.dart';
import 'package:fake_async/fake_async.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

/// 서버 한 대. 광고 티켓 장수와 통과 여부를 들고 있다.
class _Server implements PurchaseRemoteDataSource, SessionRemoteDataSource {
  int adCount = 0;

  /// 구글 알림이 도착해 티켓이 들어가기까지 앱이 장수를 묻는 횟수. null이면 오지 않는다
  int? grantAfterChecks;
  bool accountTokenFails = false;

  /// 광고를 본 뒤 첫 장수 확인이 실패한다
  bool firstCheckFails = false;
  bool waiverFails = false;
  bool adWatched = false;
  final waiverReasons = <Object?>[];

  @override
  Future<TicketCountResponseModel> getTicketCount() async {
    if (adWatched && firstCheckFails) {
      firstCheckFails = false;
      throw StateError('offline');
    }
    if (adWatched && grantAfterChecks != null) {
      grantAfterChecks = grantAfterChecks! - 1;
      if (grantAfterChecks == 0) adCount++;
    }
    return TicketCountResponseModel(count: 0, adCount: adCount);
  }

  @override
  Future<AccountTokenResponseModel> getAccountToken() async {
    if (accountTokenFails) throw StateError('500');
    return const AccountTokenResponseModel(accountToken: 'token-1');
  }

  @override
  Future<void> requestTicketWaiver(
    int gameId,
    Map<String, dynamic> body,
  ) async {
    if (waiverFails) throw StateError('offline');
    waiverReasons.add(body['reason']);
  }

  @override
  Future<LobbyInfoResponse> fetchLobbyInfo(int gameId) async =>
      LobbyInfoResponse(
        myParticipantId: 1,
        hostParticipantId: 1,
        participants: [_me(ready: adCount > 0 || waiverReasons.isNotEmpty)],
        ticketPolicy: TicketPolicy.ad,
      );

  @override
  dynamic noSuchMethod(Invocation invocation) => throw UnimplementedError();
}

LobbyParticipantInfo _me({required bool ready}) => LobbyParticipantInfo(
  participantId: 1,
  nickname: '나',
  team: 'POLICE',
  ticketReady: ready,
);

/// 광고 SDK 경계
class _Ad implements LoadedRewarded {
  _Ad(this.server, this.result);

  final _Server server;
  final RewardedAdResult result;
  int shown = 0;

  @override
  Future<RewardedAdResult> show() async {
    shown++;
    server.adWatched = result == RewardedAdResult.earned;
    return result;
  }

  @override
  void dispose() {}
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late _Server server;
  late _Ad ad;
  late RewardedLoader loader;

  setUp(() {
    server = _Server();
    ad = _Ad(server, RewardedAdResult.earned);
    loader = (_, _) async => ad;
  });

  ({ProviderContainer container, ProviderSubscription<AdTicketPhase> room})
  openRoom() {
    final container = ProviderContainer(
      retry: (_, _) => null, // 앱(main.dart)과 같이 자동 재시도를 끈다
      overrides: [
        purchaseRemoteDataSourceProvider.overrideWithValue(server),
        sessionRemoteDataSourceProvider.overrideWithValue(server),
        rewardedAdServiceProvider.overrideWithValue(
          RewardedAdService(
            isAdsEnabled: () => true,
            ensureInitialized: () async => true,
            loader: (unit, user) => loader(unit, user),
          ),
        ),
      ],
    );
    addTearDown(container.dispose);
    container.listen(waitingRoomParticipantsProvider, (_, _) {});
    container
        .read(waitingRoomParticipantsProvider.notifier)
        .initFromApi(
          participants: [_me(ready: server.adCount > 0)],
          hostParticipantId: 1,
        );
    final room = container.listen(adTicketProvider(7), (_, _) {});
    return (container: container, room: room);
  }

  bool ready(ProviderContainer c) =>
      c.read(waitingRoomParticipantsProvider).missingTicketCount == 0;

  /// 광고를 보고 1분이 지난 뒤의 결과
  AdTicketOutcome? watch(FakeAsync async, ProviderContainer container) {
    AdTicketOutcome? outcome;
    container
        .read(adTicketProvider(7).notifier)
        .watchAd(canShow: () => true)
        .then((value) => outcome = value);
    async.elapse(const Duration(minutes: 1));
    return outcome;
  }

  test('player_is_ready_when_server_grants_a_little_late', () {
    fakeAsync((async) {
      server.grantAfterChecks = 3;
      final (:container, room: _) = openRoom();
      final phases = <AdTicketPhase>[];
      container.listen(adTicketProvider(7), (_, next) => phases.add(next));

      expect(watch(async, container), AdTicketOutcome.granted);
      expect(ready(container), isTrue);
      expect(phases, [
        AdTicketPhase.loadingAd,
        AdTicketPhase.granting,
        AdTicketPhase.idle,
      ]);
    });
  });

  // 광고가 닫히며 앱이 돌아오는 순간 연결이 잠깐 끊겼다
  test('player_is_ready_when_the_first_check_after_the_ad_fails', () {
    fakeAsync((async) {
      server
        ..firstCheckFails = true
        ..grantAfterChecks = 1;
      final (:container, room: _) = openRoom();

      expect(watch(async, container), AdTicketOutcome.granted);
      expect(ready(container), isTrue);
    });
  });

  test('player_can_watch_again_when_grant_never_arrives', () {
    fakeAsync((async) {
      final (:container, room: _) = openRoom();

      expect(watch(async, container), AdTicketOutcome.delayed);
      expect(ready(container), isFalse);
      expect(container.read(adTicketProvider(7)), AdTicketPhase.idle);
    });
  });

  test('player_gets_nothing_when_ad_is_closed_early', () {
    fakeAsync((async) {
      ad = _Ad(server, RewardedAdResult.dismissed);
      final (:container, room: _) = openRoom();

      expect(watch(async, container), AdTicketOutcome.dismissed);
      expect(ready(container), isFalse);
      expect(server.waiverReasons, isEmpty);
    });
  });

  // 계정 값 없이 광고를 보면 서버가 누구 티켓인지 알 수 없다
  test('ad_is_not_played_when_server_cannot_identify_the_player', () {
    fakeAsync((async) {
      server.accountTokenFails = true;
      final (:container, room: _) = openRoom();

      expect(watch(async, container), AdTicketOutcome.failed);
      expect(ad.shown, 0);
      expect(container.read(adTicketProvider(7)), AdTicketPhase.idle);
    });
  });

  test('player_passes_this_game_when_there_is_no_ad_to_watch', () {
    fakeAsync((async) {
      loader = (_, _) async => null;
      final (:container, room: _) = openRoom();

      expect(watch(async, container), AdTicketOutcome.waived);
      expect(server.waiverReasons, ['AD_UNAVAILABLE']);
      expect(ready(container), isTrue);
    });
  });

  test('player_is_told_it_failed_when_the_pass_request_fails', () {
    fakeAsync((async) {
      loader = (_, _) async => null;
      server.waiverFails = true;
      final (:container, room: _) = openRoom();

      expect(watch(async, container), AdTicketOutcome.failed);
      expect(ready(container), isFalse);
    });
  });

  test('no_pass_is_used_when_player_already_has_a_ticket', () {
    fakeAsync((async) {
      loader = (_, _) async => null;
      server.adCount = 2;
      final (:container, room: _) = openRoom();

      expect(watch(async, container), AdTicketOutcome.noAd);
      expect(server.waiverReasons, isEmpty);
    });
  });

  test('ad_is_not_played_when_player_already_has_five_tickets', () {
    fakeAsync((async) {
      server.adCount = 5;
      final (:container, room: _) = openRoom();

      expect(watch(async, container), AdTicketOutcome.full);
      expect(ad.shown, 0);
    });
  });

  test('second_tap_is_ignored_when_ad_is_still_loading', () {
    fakeAsync((async) {
      server.grantAfterChecks = 1;
      final (:container, room: _) = openRoom();
      final notifier = container.read(adTicketProvider(7).notifier);

      final outcomes = <AdTicketOutcome?>[];
      notifier.watchAd(canShow: () => true).then(outcomes.add);
      notifier.watchAd(canShow: () => true).then(outcomes.add);
      async.elapse(const Duration(minutes: 1));

      expect(outcomes, [null, AdTicketOutcome.granted]);
      expect(ad.shown, 1);
    });
  });

  // 광고를 불러오는 사이 방장이 게임을 시작했다
  test('ad_does_not_cover_the_game_when_player_left_while_it_loaded', () {
    fakeAsync((async) {
      final loading = Completer<LoadedRewarded?>();
      loader = (_, _) => loading.future;
      final (:container, :room) = openRoom();

      container.read(adTicketProvider(7).notifier).watchAd(canShow: () => true);
      async.flushMicrotasks();
      room.close();
      async.elapse(const Duration(seconds: 1));
      loading.complete(ad);
      async.elapse(const Duration(minutes: 1));

      expect(ad.shown, 0);
      expect(server.waiverReasons, isEmpty);
    });
  });
}
