import 'package:cops_and_robbers/features/session/domain/entities/home_event_link.dart';
import 'package:cops_and_robbers/features/session/domain/entities/home_event_modal.dart';
import 'package:cops_and_robbers/features/session/domain/home_event_rules.dart';
import 'package:flutter_test/flutter_test.dart';

final _now = DateTime(2026, 12, 24, 9);

HomeEventModal _modal({
  HomeEventDismiss dismiss = HomeEventDismiss.forever,
  DateTime? from,
  DateTime? until,
}) => HomeEventModal(
  id: 'xmas',
  title: const LocalizedText({'ko': '제목'}),
  dismiss: dismiss,
  from: from,
  until: until,
);

bool _shows(
  HomeEventModal modal, {
  Set<String> ids = const {},
  String? today,
}) => shouldShowHomeEvent(
  modal: modal,
  now: _now,
  dismissedIds: ids,
  dismissedToday: today,
);

void main() {
  group('보여 줄지', () {
    test('modal_is_shown_when_never_dismissed', () {
      expect(_shows(_modal()), isTrue);
    });

    test('modal_is_hidden_when_same_event_was_dismissed_forever', () {
      expect(_shows(_modal(), ids: {'xmas'}), isFalse);
    });

    test(
      'modal_is_shown_again_when_a_new_event_replaces_the_dismissed_one',
      () {
        expect(_shows(_modal(), ids: {'halloween'}), isTrue);
      },
    );

    test('modal_is_hidden_when_dismissed_today', () {
      final modal = _modal(dismiss: HomeEventDismiss.today);
      expect(_shows(modal, today: todayKey('xmas', _now)), isFalse);
    });

    test('modal_is_shown_again_when_dismissed_yesterday', () {
      final modal = _modal(dismiss: HomeEventDismiss.today);
      final yesterday = _now.subtract(const Duration(days: 1));
      expect(_shows(modal, today: todayKey('xmas', yesterday)), isTrue);
    });

    test('modal_ignores_records_when_dismiss_is_none', () {
      final modal = _modal(dismiss: HomeEventDismiss.none);
      expect(
        _shows(modal, ids: {'xmas'}, today: todayKey('xmas', _now)),
        isTrue,
      );
    });

    test('modal_is_hidden_when_outside_the_period', () {
      expect(_shows(_modal(from: _now.add(const Duration(hours: 1)))), isFalse);
      expect(_shows(_modal(until: _now)), isFalse);
      expect(
        _shows(
          _modal(
            from: _now.subtract(const Duration(days: 1)),
            until: _now.add(const Duration(days: 1)),
          ),
        ),
        isTrue,
      );
    });
  });

  group('언어별 문구', () {
    const text = LocalizedText({'ko': '한국어', 'en': 'English'});

    test('text_uses_user_language_when_present', () {
      expect(text.resolve('en'), 'English');
    });

    // 일본어 문구를 비워 두면 한국어보다 영어가 읽힐 가능성이 크다
    test('text_falls_back_to_english_when_user_language_is_missing', () {
      expect(text.resolve('ja'), 'English');
    });

    test('text_falls_back_to_korean_when_english_is_also_missing', () {
      expect(const LocalizedText({'ko': '한국어'}).resolve('ja'), '한국어');
    });
  });

  group('이동할 곳', () {
    test('link_opens_allowed_app_screens', () {
      expect(
        HomeEventLink.tryParse('/community'),
        const HomeEventLink.inApp('/community'),
      );
      expect(
        HomeEventLink.tryParse('/mypage/credits/'),
        const HomeEventLink.inApp('/mypage/credits'),
      );
    });

    test('link_opens_recruit_post_when_number_is_valid', () {
      expect(
        HomeEventLink.tryParse('/community/42'),
        const HomeEventLink.inApp('/community/42'),
      );
      expect(HomeEventLink.tryParse('/community/0'), isNull);
    });

    // 게임·대기방은 참가 상태가 있어야 열리고, 모르는 경로는 빈 화면이 뜬다
    test('link_is_rejected_when_screen_is_not_allowed', () {
      expect(HomeEventLink.tryParse('/game/12'), isNull);
      expect(HomeEventLink.tryParse('/waiting-room/3'), isNull);
      expect(HomeEventLink.tryParse('community'), isNull);
    });

    test('link_opens_browser_only_for_https', () {
      expect(
        HomeEventLink.tryParse('https://dongsim.app/event'),
        HomeEventLink.external(Uri.parse('https://dongsim.app/event')),
      );
      expect(HomeEventLink.tryParse('http://dongsim.app/event'), isNull);
      expect(HomeEventLink.tryParse('javascript:alert(1)'), isNull);
    });

    test('tab_root_switches_tab_when_link_is_a_tab_first_screen', () {
      expect(const HomeEventLink.inApp('/community').isTabRoot, isTrue);
      expect(const HomeEventLink.inApp('/home/notices').isTabRoot, isFalse);
    });
  });

  group('이 언어로 보여 줄 것', () {
    // 일본어 문구만 있으면 한국어·영어 사용자에게는 아래 띠만 남은 빈 카드가 뜬다
    test('modal_has_no_content_when_only_another_language_is_filled', () {
      const modal = HomeEventModal(
        id: 'a',
        title: LocalizedText({'ja': 'タイトル'}),
      );

      expect(modal.hasContentFor('ko'), isFalse);
      expect(modal.hasContentFor('en'), isFalse);
      expect(modal.hasContentFor('ja'), isTrue);
    });

    test('card_draws_texts_when_only_button_is_filled', () {
      const modal = HomeEventModal(
        id: 'a',
        imageUrl: 'https://cdn.example.com/a.png',
        button: HomeEventButton(
          label: LocalizedText({'ko': '보러 가기'}),
          link: HomeEventLink.inApp('/community'),
        ),
      );

      expect(modal.showsTexts('ko'), isTrue);
    });
  });
}
