import 'package:cops_and_robbers/core/network/dio_client.dart';
import 'package:cops_and_robbers/core/services/permission/game_entry_gate.dart';
import 'package:cops_and_robbers/core/services/permission/location_permission_messages.dart';
import 'package:cops_and_robbers/features/auth/domain/entities/auth_result_entity.dart';
import 'package:cops_and_robbers/features/auth/presentation/providers/auth_provider.dart';
import 'package:cops_and_robbers/features/session/presentation/pages/home_page.dart';
import 'package:cops_and_robbers/l10n/app_localizations.dart';
import 'package:cops_and_robbers/router/route_paths.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'creation_flow_fakes.dart';

class _OpenGate implements GameEntryGate {
  @override
  Future<bool> ensure({
    required BuildContext context,
    required LocationPermissionContext locationContext,
  }) async => true;
}

class _LoggedInAuth extends AuthNotifier {
  @override
  Future<AuthResultEntity?> build() async => const AuthResultEntity(
    userId: 1,
    nickname: '도둑1',
    isNewUser: false,
    requiresAgreement: false,
  );
}

/// 홈에서 방 참여를 눌러 초대 코드를 넣고 참여한다.
Future<void> _joinByCode(
  WidgetTester tester,
  FakeRejectingGameServer server,
) async {
  final router = GoRouter(
    initialLocation: RoutePaths.home,
    routes: [
      GoRoute(
        path: RoutePaths.home,
        builder: (_, _) => const HomePage(skipActiveGameCheck: true),
      ),
      GoRoute(
        path: RoutePaths.waitingRoom,
        builder: (_, state) => Text('waiting-room ${state.uri.path}'),
      ),
    ],
  );
  addTearDown(router.dispose);
  // 앱(main.dart)의 디자인 기준과 같은 폰 크기
  tester.view.physicalSize = const Size(393 * 3, 852 * 3);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    ProviderScope(
      retry: (_, _) => null, // 앱(main.dart)과 같이 자동 재시도를 끈다
      overrides: [
        dioProvider.overrideWithValue(server.dio),
        gameEntryGateProvider.overrideWithValue(_OpenGate()),
        authProvider.overrideWith(_LoggedInAuth.new),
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
  await tester.pumpAndSettle();
  final l10n = lookupAppLocalizations(const Locale('ko'));
  await tester.tap(find.text(l10n.buttonJoinRoom));
  await tester.pumpAndSettle();
  await tester.enterText(find.byType(TextField), 'ABC123');
  await tester.pump();
  await tester.tap(find.text(l10n.buttonJoin));
  await tester.pumpAndSettle();
}

void main() {
  setUpAll(loadAppFonts);

  setUp(() {
    // 오늘 이미 안전 안내를 닫은 사용자
    SharedPreferences.setMockInitialValues({
      'safety_notice_dismissed_date': DateTime.now()
          .toIso8601String()
          .substring(0, 10),
    });
  });

  // 친구 여럿이 같은 방에 한꺼번에 들어와 서버가 3초 안에 처리하지 못했다.
  // 참가 중이 아니므로 다른 방으로 보내지 않고 다시 시도하라고 안내한다 (#769)
  testWidgets('join_asks_to_retry_and_stays_home_when_room_is_crowded', (
    tester,
  ) async {
    await _joinByCode(
      tester,
      FakeRejectingGameServer(status: 409, errorCode: 'LOCK_TIMEOUT'),
    );

    expect(find.text('요청이 몰려 처리하지 못했어요. 잠시 후 다시 시도해주세요'), findsOneWidget);
    expect(find.byType(HomePage), findsOneWidget);

    await tester.pump(const Duration(seconds: 3)); // 스낵바가 사라질 때까지
    await tester.pumpAndSettle();
  });

  // 이미 다른 대기방에 있는 사람이 초대 코드를 넣으면 있던 방으로 돌려보낸다
  testWidgets('join_moves_to_active_room_when_player_already_participates', (
    tester,
  ) async {
    await _joinByCode(
      tester,
      FakeRejectingGameServer(status: 409, errorCode: 'ALREADY_PARTICIPATING'),
    );

    expect(
      find.text('waiting-room ${RoutePaths.waitingRoomWithId('42')}'),
      findsOneWidget,
    );
  });
}
