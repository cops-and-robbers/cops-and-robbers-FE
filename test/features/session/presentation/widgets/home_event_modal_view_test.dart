import 'package:cops_and_robbers/features/session/domain/entities/home_event_link.dart';
import 'package:cops_and_robbers/features/session/domain/entities/home_event_modal.dart';
import 'package:cops_and_robbers/features/session/presentation/widgets/home_event_modal_view.dart';
import 'package:cops_and_robbers/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';

const _button = HomeEventButton(
  label: LocalizedText({'ko': '보러 가기', 'en': 'Take a look'}),
  link: HomeEventLink.inApp('/community'),
);

// 그림은 네트워크라 시험에서 받지 않는다. 그림 없는 카드(글형)로 칸 규칙을 본다
Future<List<HomeEventModalAction>> _pump(
  WidgetTester tester,
  HomeEventModal modal, {
  String languageCode = 'ko',
}) async {
  final actions = <HomeEventModalAction>[];
  await tester.pumpWidget(
    ScreenUtilInit(
      designSize: const Size(393, 852),
      builder: (_, _) => MaterialApp(
        locale: Locale(languageCode),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: Center(
            child: HomeEventModalView(
              modal: modal,
              languageCode: languageCode,
              onAction: actions.add,
            ),
          ),
        ),
      ),
    ),
  );
  return actions;
}

void main() {
  testWidgets('text_card_shows_title_body_and_button_when_all_are_filled', (
    tester,
  ) async {
    final actions = await _pump(
      tester,
      const HomeEventModal(
        id: 'notice',
        badge: LocalizedText({'ko': '12.20 ~ 12.25'}),
        title: LocalizedText({'ko': '새 업데이트가 나왔어요'}),
        body: LocalizedText({'ko': '좀비 모드에 무전 기능이 생겼어요.'}),
        button: _button,
      ),
    );

    expect(find.text('12.20 ~ 12.25'), findsOneWidget);
    expect(find.text('새 업데이트가 나왔어요'), findsOneWidget);
    expect(find.text('좀비 모드에 무전 기능이 생겼어요.'), findsOneWidget);

    await tester.tap(find.text('보러 가기'));
    expect(actions, [HomeEventModalAction.open]);
  });

  testWidgets('empty_fields_are_not_drawn_when_only_title_is_filled', (
    tester,
  ) async {
    await _pump(
      tester,
      const HomeEventModal(id: 'notice', title: LocalizedText({'ko': '제목만'})),
    );

    expect(find.text('제목만'), findsOneWidget);
    expect(find.text('보러 가기'), findsNothing);
  });

  testWidgets('footer_records_dismissal_when_dont_show_again_is_tapped', (
    tester,
  ) async {
    final actions = await _pump(
      tester,
      const HomeEventModal(id: 'a', title: LocalizedText({'ko': '제목'})),
    );

    await tester.tap(find.text('다시 보지 않기'));
    await tester.tap(find.text('닫기'));
    expect(actions, [HomeEventModalAction.dismiss, HomeEventModalAction.close]);
  });

  testWidgets('footer_offers_today_option_when_dismiss_is_today', (
    tester,
  ) async {
    await _pump(
      tester,
      const HomeEventModal(
        id: 'a',
        title: LocalizedText({'ko': '제목'}),
        dismiss: HomeEventDismiss.today,
      ),
    );

    expect(find.text('오늘은 다시 보지 않기'), findsOneWidget);
    expect(find.text('다시 보지 않기'), findsNothing);
  });

  testWidgets('footer_shows_close_only_when_dismiss_is_none', (tester) async {
    await _pump(
      tester,
      const HomeEventModal(
        id: 'a',
        title: LocalizedText({'ko': '제목'}),
        dismiss: HomeEventDismiss.none,
      ),
    );

    expect(find.text('닫기'), findsOneWidget);
    expect(find.text('다시 보지 않기'), findsNothing);
  });

  testWidgets('text_follows_user_language_when_translation_exists', (
    tester,
  ) async {
    await _pump(
      tester,
      const HomeEventModal(
        id: 'a',
        title: LocalizedText({'ko': '제목', 'en': 'Title'}),
        button: _button,
      ),
      languageCode: 'en',
    );

    expect(find.text('Title'), findsOneWidget);
    expect(find.text('Take a look'), findsOneWidget);
  });
}
