import 'dart:convert';

import '../../domain/entities/home_event_link.dart';
import '../../domain/entities/home_event_modal.dart';

/// Remote Config `home_event_modal` 값(JSON)을 [HomeEventModal]로 읽는다 (#730).
///
/// 어드민이 저장한 값이지만 콘솔에서 손으로 고칠 수도 있어 믿지 않는다.
/// 모르는 값은 기본값으로, 띄울 수 없는 값은 null로 돌려 모달을 띄우지 않는다.
/// 여러 칸을 Remote Config 값 하나에 묶은 것은, 어드민이 한 번에 저장해도
/// 앱이 그 사이 값을 섞어 읽지 않게 하기 위해서다.
///
/// ```json
/// {
///   "id": "xmas-2026",
///   "style": "card",
///   "position": "center",
///   "image": {"url": "https://...", "ratio": "16:9"},
///   "badge": {"ko": "12.20 (토) ~ 12.25 (목)"},
///   "title": {"ko": "...", "en": "...", "ja": "..."},
///   "body": {"ko": "..."},
///   "button": {"label": {"ko": "보러 가기"}, "link": "/community"},
///   "dismiss": "forever",
///   "from": "2026-12-20T00:00:00+09:00",
///   "until": "2026-12-26T00:00:00+09:00"
/// }
/// ```
class HomeEventModalModel {
  HomeEventModalModel._();

  /// Returns: 띄울 수 있는 모달, 아니면 null
  ///
  /// - 빈 값, JSON 객체가 아님, id 없음 → null
  /// - 그림형(poster, full)인데 그림이 없음 → null
  /// - 그림도 제목도 없음 → null (빈 카드가 뜨지 않게)
  static HomeEventModal? tryParse(String raw) {
    if (raw.trim().isEmpty) return null;
    final Object? decoded;
    try {
      decoded = jsonDecode(raw);
    } on FormatException {
      return null;
    }
    if (decoded is! Map<String, Object?>) return null;

    final id = decoded['id'];
    if (id is! String || id.trim().isEmpty) return null;

    final image = decoded['image'];
    final imageJson = image is Map<String, Object?>
        ? image
        : const <String, Object?>{};
    final buttonJson = decoded['button'];
    // 콘솔에서 고친 값에 숫자 등이 들어와도 모달 전체를 버리지 않고 버튼만 뺀다
    final rawLink = buttonJson is Map<String, Object?>
        ? buttonJson['link']
        : null;
    final link = rawLink is String ? HomeEventLink.tryParse(rawLink) : null;

    final modal = HomeEventModal(
      id: id.trim(),
      style: _pick(
        HomeEventStyle.values,
        decoded['style'],
        HomeEventStyle.card,
      ),
      position: _pick(
        HomeEventPosition.values,
        decoded['position'],
        HomeEventPosition.center,
      ),
      imageUrl: _httpsUrl(imageJson['url']),
      ratio: HomeEventRatio.values.firstWhere(
        (r) => r.label == imageJson['ratio'],
        orElse: () => HomeEventRatio.wide,
      ),
      badge: _text(decoded['badge']),
      title: _text(decoded['title']),
      body: _text(decoded['body']),
      button: link == null || buttonJson is! Map<String, Object?>
          ? null
          : HomeEventButton(label: _text(buttonJson['label']), link: link),
      dismiss: _pick(
        HomeEventDismiss.values,
        decoded['dismiss'],
        HomeEventDismiss.forever,
      ),
      from: _time(decoded['from']),
      until: _time(decoded['until']),
    );

    if (modal.style != HomeEventStyle.card && !modal.hasImage) return null;
    if (!modal.hasImage && modal.title.isEmpty) return null;
    return modal;
  }

  static T _pick<T extends Enum>(List<T> values, Object? raw, T fallback) =>
      values.firstWhere((v) => v.name == raw, orElse: () => fallback);

  /// http 그림은 iOS가 막는다. 어드민이 올리는 그림은 모두 https다
  static String? _httpsUrl(Object? raw) {
    if (raw is! String) return null;
    final uri = Uri.tryParse(raw.trim());
    return uri != null && uri.scheme == 'https' && uri.host.isNotEmpty
        ? raw.trim()
        : null;
  }

  /// `{"ko": "...", "en": "..."}`. 빈 문구는 없는 것으로 본다
  static LocalizedText _text(Object? raw) {
    if (raw is! Map<String, Object?>) return LocalizedText.empty;
    return LocalizedText({
      for (final MapEntry(:key, :value) in raw.entries)
        if (value is String && value.trim().isNotEmpty) key: value.trim(),
    });
  }

  static DateTime? _time(Object? raw) =>
      raw is String ? DateTime.tryParse(raw.trim()) : null;
}
