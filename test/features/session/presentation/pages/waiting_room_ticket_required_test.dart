import 'package:cops_and_robbers/core/constants/game_mode.dart';
import 'package:cops_and_robbers/core/widgets/dialogs/app_dialog.dart';
import 'package:cops_and_robbers/features/game/presentation/providers/game_event_provider.dart';
import 'package:cops_and_robbers/features/lobby/data/models/lobby_event_dto.dart';
import 'package:cops_and_robbers/features/lobby/presentation/providers/lobby_provider.dart';
import 'package:cops_and_robbers/features/purchase/presentation/providers/purchase_provider.dart';
import 'package:cops_and_robbers/features/session/data/datasources/session_remote_datasource.dart';
import 'package:cops_and_robbers/features/session/data/models/game_settings_response.dart';
import 'package:cops_and_robbers/features/session/data/models/lobby_info_response.dart';
import 'package:cops_and_robbers/features/session/presentation/pages/waiting_room_page.dart';
import 'package:cops_and_robbers/features/session/presentation/providers/session_provider.dart';
import 'package:cops_and_robbers/l10n/app_localizations.dart';
import 'package:cops_and_robbers/router/route_paths.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:geolocator/geolocator.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'creation_flow_fakes.dart';

class _FakeLobby extends LobbyNotifier {
  int disconnects = 0;

  @override
  LobbyState build() => const LobbyState();

  @override
  Future<void> connectAndSubscribe({
    required int gameId,
    void Function(LobbyEventDto event)? onGameStart,
  }) async {
    state = state.copyWith(connectionState: StompConnectionState.connected);
  }

  @override
  void disconnectLobby() => disconnects++;
}

/// 서버 자리. 방장에게 티켓이 없어 시작을 거부한다
class _NoTicketServer implements SessionRemoteDataSource {
  @override
  Future<void> startGame(int gameId) async {
    final request = RequestOptions(path: '/api/games/$gameId/lobby/start');
    throw DioException(
      requestOptions: request,
      type: DioExceptionType.badResponse,
      response: Response(
        requestOptions: request,
        statusCode: 409,
        data: const {
          'title': 'Conflict',
          'status': 409,
          'detail': '티켓이 부족합니다.',
          'errorCode': 'TICKET_REQUIRED',
        },
      ),
    );
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => throw UnimplementedError();
}

void main() {
  setUpAll(loadAppFonts);

  late _FakeLobby lobby;

  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 30; i++) {
      await tester.pump(const Duration(milliseconds: 50));
    }
  }

  /// 방장이 대기방에서 시작을 누르고 확인까지 한다
  Future<void> start(WidgetTester tester, {required bool isShopOpen}) async {
    SharedPreferences.setMockInitialValues({'tutorial_seen_classic': true});
    final oldLocation = GeolocatorPlatform.instance;
    GeolocatorPlatform.instance = FakeLocation();
    addTearDown(() => GeolocatorPlatform.instance = oldLocation);
    tester.view.physicalSize = const Size(393, 852) * 3;
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    lobby = _FakeLobby();

    final router = GoRouter(
      initialLocation: '/room',
      routes: [
        GoRoute(
          path: '/room',
          builder: (_, _) => const WaitingRoomPage(sessionId: '7'),
        ),
        GoRoute(
          path: RoutePaths.ticketShop,
          builder: (context, _) =>
              TextButton(onPressed: context.pop, child: const Text('상점 닫기')),
        ),
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(
      ProviderScope(
        retry: (_, _) => null,
        overrides: [
          lobbyProvider.overrideWith(() => lobby),
          sessionRemoteDataSourceProvider.overrideWithValue(_NoTicketServer()),
          ticketShopEnabledProvider.overrideWithValue(isShopOpen),
          fetchLobbyInfoProvider(7).overrideWith(
            (ref) async => const LobbyInfoResponse(
              myParticipantId: 11,
              hostParticipantId: 11,
              participants: [
                LobbyParticipantInfo(
                  participantId: 11,
                  nickname: '방장',
                  team: 'POLICE',
                ),
                LobbyParticipantInfo(
                  participantId: 22,
                  nickname: '친구',
                  team: 'ROBBER',
                ),
              ],
            ),
          ),
          fetchGameSettingsProvider(7).overrideWith(
            (ref) async => GameSettingsResponse(
              roundDurationMinutes: 30,
              locationRevealIntervalMinutes: 5,
              policeWaitMinutes: 5,
              maxParticipants: 10,
              gameMode: GameMode.copsAndRobbers,
            ),
          ),
        ],
        child: ScreenUtilInit(
          designSize: const Size(393, 852),
          builder: (_, _) => MaterialApp.router(
            routerConfig: router,
            locale: const Locale('ko'),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
          ),
        ),
      ),
    );
    await settle(tester);
    final l10n = AppLocalizations.of(
      tester.element(find.byType(WaitingRoomPage)),
    );
    await tester.tap(find.text(l10n.buttonStartGame).last);
    await settle(tester);
    await tester.tap(
      find.descendant(
        of: find.byType(AppDialog),
        matching: find.text(l10n.buttonStartGame),
      ),
    );
    await settle(tester);
  }

  // 친구들을 모아 놓고 시작했는데 티켓이 없다. 방은 그대로 있어야 한다
  testWidgets('host_returns_to_same_room_after_visiting_shop_without_ticket', (
    tester,
  ) async {
    await start(tester, isShopOpen: true);
    expect(find.text('티켓이 필요해요'), findsOneWidget);

    await tester.tap(find.text('티켓 받기'));
    await settle(tester);
    expect(find.text('상점 닫기'), findsOneWidget);

    await tester.tap(find.text('상점 닫기'));
    await settle(tester);

    expect(find.byType(WaitingRoomPage), findsOneWidget);
    expect(lobby.disconnects, 0);
    expect(find.byType(AppDialog), findsNothing);
  });

  // 판매를 멈춘 동안 열리지 않는 상점으로 보내지 않는다
  testWidgets('host_is_not_sent_to_shop_when_shop_is_closed', (tester) async {
    await start(tester, isShopOpen: false);

    expect(find.text('티켓이 필요해요'), findsOneWidget);
    expect(find.text('티켓 받기'), findsNothing);
  });
}
