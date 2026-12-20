import 'package:freezed_annotation/freezed_annotation.dart';

import 'home_event_link.dart';

part 'home_event_modal.freezed.dart';

/// 홈 행사 모달 모양 (#730)
enum HomeEventStyle {
  /// 그림 + 칩 + 제목 + 설명 + 버튼. 기본 틀이다.
  /// 그림을 비우면 글만, 글을 비우면 그림만 남는다.
  card,

  /// 그림 한 장. 그림을 누르면 이동한다(글은 그림 안에 넣어 만든다)
  poster,

  /// 그림을 꽉 채우고 버튼을 그림 위에 얹는다
  full,
}

/// 모달을 띄우는 자리
enum HomeEventPosition {
  /// 화면 가운데. 앱 공용 다이얼로그와 같은 애니메이션을 쓴다
  center,

  /// 아래에서 올라오는 시트. 홈을 덜 가린다
  bottom,
}

/// 닫을 때 다시 띄우지 않는 방식
enum HomeEventDismiss {
  /// "다시 보지 않기": 이 행사(id)는 다시 띄우지 않는다
  forever,

  /// "오늘은 다시 보지 않기": 다음 날 다시 띄운다
  today,

  /// 닫기만 둔다. 앱을 켤 때마다 한 번 뜬다
  none,
}

/// 그림 비율. 어드민 올리기 기준과 같은 세 가지만 받는다
enum HomeEventRatio {
  wide(16 / 9, '16:9'),
  portrait(4 / 5, '4:5'),
  square(1, '1:1');

  const HomeEventRatio(this.value, this.label);

  final double value;

  /// 설정값에 적는 이름
  final String label;
}

/// 언어별 문구
@freezed
abstract class LocalizedText with _$LocalizedText {
  const LocalizedText._();

  const factory LocalizedText(Map<String, String> values) = _LocalizedText;

  static const empty = LocalizedText({});

  bool get isEmpty => values.isEmpty;

  /// 사용자 언어 → 영어 → 한국어 순서로 찾는다. 모두 없으면 빈 문자열(그 줄을 숨긴다).
  ///
  /// 영어를 두 번째로 두는 까닭: 일본어 문구를 비워 두었을 때 한국어보다
  /// 영어가 읽힐 가능성이 크다. 한국어는 어드민이 늘 채우는 기본 언어다.
  String resolve(String languageCode) =>
      values[languageCode] ?? values['en'] ?? values['ko'] ?? '';
}

/// 모달 버튼. 이동할 곳이 없으면 버튼째 없다
@freezed
abstract class HomeEventButton with _$HomeEventButton {
  const factory HomeEventButton({
    /// 버튼 글자. 그림형(poster)은 그림을 누르면 이동하므로 비어도 된다
    required LocalizedText label,

    /// 눌렀을 때 갈 곳
    required HomeEventLink link,
  }) = _HomeEventButton;
}

/// 홈 행사 모달 (#730)
///
/// Remote Config `home_event_modal`에서 읽는다. 행사 때마다 앱을 배포하지 않고
/// 어드민에서 모양, 그림, 문구, 버튼, 이동할 곳, 기간을 바꾸기 위해서다.
/// 칸을 비우면 그 줄이 사라지는 규칙은 웹 행사 설정(dongsim-web
/// `lib/event/settings.ts`)과 같다.
@freezed
abstract class HomeEventModal with _$HomeEventModal {
  const HomeEventModal._();

  const factory HomeEventModal({
    /// 행사 식별값. 바뀌면 닫았던 사람에게도 다시 띄운다
    required String id,
    @Default(HomeEventStyle.card) HomeEventStyle style,
    @Default(HomeEventPosition.center) HomeEventPosition position,

    /// https 그림 주소. 없으면 그림 칸을 숨긴다
    String? imageUrl,
    @Default(HomeEventRatio.wide) HomeEventRatio ratio,

    /// 제목 위 작은 칩(기간 등)
    @Default(LocalizedText.empty) LocalizedText badge,
    @Default(LocalizedText.empty) LocalizedText title,
    @Default(LocalizedText.empty) LocalizedText body,
    HomeEventButton? button,
    @Default(HomeEventDismiss.forever) HomeEventDismiss dismiss,

    /// 띄우는 기간. 비운 쪽은 열려 있다
    DateTime? from,
    DateTime? until,
  }) = _HomeEventModal;

  bool get hasImage => imageUrl != null;

  /// 기간 안인지 (from 포함, until 제외)
  bool isActiveAt(DateTime now) =>
      (from == null || !now.isBefore(from!)) &&
      (until == null || now.isBefore(until!));

  /// 버튼을 그릴지. 그림형은 그림 자체가 버튼이라 따로 그리지 않고,
  /// 이 언어의 버튼 글자가 비어도 그리지 않는다(빈 버튼이 뜨지 않게)
  bool showsButton(String languageCode) =>
      button != null &&
      style != HomeEventStyle.poster &&
      button!.label.resolve(languageCode).isNotEmpty;

  /// 카드형 글 칸(칩, 제목, 설명, 버튼)을 그릴지. 칩만 있으면 그리지 않는다.
  /// 버튼은 글 칸 안에 있어서, 제목과 설명이 비어도 버튼이 있으면 그린다
  bool showsTexts(String languageCode) =>
      style == HomeEventStyle.card &&
      (title.resolve(languageCode).isNotEmpty ||
          body.resolve(languageCode).isNotEmpty ||
          showsButton(languageCode));

  /// 이 언어로 보여 줄 게 있는지. 다른 언어 문구만 있으면 아래 띠만 남은
  /// 빈 카드가 뜨므로 띄우지 않는다
  bool hasContentFor(String languageCode) =>
      hasImage || showsTexts(languageCode);
}
