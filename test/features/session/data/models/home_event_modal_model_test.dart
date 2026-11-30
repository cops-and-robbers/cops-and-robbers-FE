import 'dart:convert';

import 'package:cops_and_robbers/features/session/data/models/home_event_modal_model.dart';
import 'package:cops_and_robbers/features/session/domain/entities/home_event_link.dart';
import 'package:cops_and_robbers/features/session/domain/entities/home_event_modal.dart';
import 'package:flutter_test/flutter_test.dart';

HomeEventModal? _parse(Map<String, Object?> json) =>
    HomeEventModalModel.tryParse(jsonEncode(json));

const _image = {'url': 'https://cdn.example.com/xmas.png', 'ratio': '16:9'};

void main() {
  test('modal_is_read_in_full_when_every_field_is_filled', () {
    final modal = _parse({
      'id': 'xmas-2026',
      'style': 'card',
      'position': 'bottom',
      'image': {'url': 'https://cdn.example.com/xmas.png', 'ratio': '4:5'},
      'badge': {'ko': '12.20 ~ 12.25'},
      'title': {'ko': '제목', 'en': 'Title'},
      'body': {'ko': '설명'},
      'button': {
        'label': {'ko': '보러 가기'},
        'link': '/community',
      },
      'dismiss': 'today',
      'from': '2026-12-20T00:00:00+09:00',
      'until': '2026-12-26T00:00:00+09:00',
    });

    expect(
      modal,
      HomeEventModal(
        id: 'xmas-2026',
        position: HomeEventPosition.bottom,
        imageUrl: 'https://cdn.example.com/xmas.png',
        ratio: HomeEventRatio.portrait,
        badge: const LocalizedText({'ko': '12.20 ~ 12.25'}),
        title: const LocalizedText({'ko': '제목', 'en': 'Title'}),
        body: const LocalizedText({'ko': '설명'}),
        button: const HomeEventButton(
          label: LocalizedText({'ko': '보러 가기'}),
          link: HomeEventLink.inApp('/community'),
        ),
        dismiss: HomeEventDismiss.today,
        from: DateTime.parse('2026-12-20T00:00:00+09:00'),
        until: DateTime.parse('2026-12-26T00:00:00+09:00'),
      ),
    );
  });

  test(
    'defaults_to_centered_card_dismissed_forever_when_optional_fields_are_missing',
    () {
      expect(
        _parse({
          'id': 'notice',
          'title': {'ko': '새 업데이트가 나왔어요'},
        }),
        const HomeEventModal(
          id: 'notice',
          title: LocalizedText({'ko': '새 업데이트가 나왔어요'}),
        ),
      );
    },
  );

  test('modal_is_not_shown_when_value_is_empty_or_not_json', () {
    expect(HomeEventModalModel.tryParse(''), isNull);
    expect(HomeEventModalModel.tryParse('{not json'), isNull);
    expect(HomeEventModalModel.tryParse('[1, 2]'), isNull);
  });

  // id가 없으면 "다시 보지 않기"를 기록할 수 없어 매번 뜬다
  test('modal_is_not_shown_when_id_is_missing', () {
    expect(
      _parse({
        'title': {'ko': '제목'},
      }),
      isNull,
    );
    expect(
      _parse({
        'id': '  ',
        'title': {'ko': '제목'},
      }),
      isNull,
    );
  });

  test('picture_styles_are_not_shown_when_image_is_missing', () {
    expect(_parse({'id': 'a', 'style': 'poster'}), isNull);
    expect(
      _parse({
        'id': 'a',
        'style': 'full',
        'title': {'ko': '제목'},
      }),
      isNull,
    );
  });

  test('card_is_not_shown_when_both_image_and_title_are_missing', () {
    expect(
      _parse({
        'id': 'a',
        'body': {'ko': '설명만'},
      }),
      isNull,
    );
  });

  // http 그림은 iOS가 막고, 다른 주소는 어드민이 올린 그림이 아니다
  test('image_is_ignored_when_url_is_not_https', () {
    expect(
      _parse({
        'id': 'a',
        'image': {'url': 'http://cdn.example.com/x.png'},
        'title': {'ko': '제목'},
      })?.imageUrl,
      isNull,
    );
  });

  test('button_is_dropped_when_link_is_not_allowed', () {
    expect(
      _parse({
        'id': 'a',
        'image': _image,
        'button': {
          'label': {'ko': '가기'},
          'link': '/game/12',
        },
      })?.button,
      isNull,
    );
  });

  test('unknown_style_falls_back_to_card_when_value_is_mistyped', () {
    expect(
      _parse({'id': 'a', 'style': 'popup', 'image': _image})?.style,
      HomeEventStyle.card,
    );
  });

  // 콘솔에서 링크 칸에 숫자를 넣어도 모달 전체가 아니라 버튼만 빠진다
  test('button_is_dropped_when_link_is_not_a_string', () {
    final modal = _parse({
      'id': 'notice',
      'title': {'ko': '공지'},
      'button': {
        'label': {'ko': '보러 가기'},
        'link': 42,
      },
    });

    expect(modal, isNotNull);
    expect(modal!.button, isNull);
  });
}
