import 'package:shared_preferences/shared_preferences.dart';

import '../../domain/entities/home_event_modal.dart';
import '../../domain/home_event_rules.dart';

/// 홈 행사 모달을 닫은 기록 (#730).
///
/// "다시 보지 않기"는 닫은 행사 id를 쌓아 두고, "오늘은 다시 보지 않기"는
/// 마지막으로 닫은 행사와 날짜 하나만 둔다. 행사 id가 바뀌면 다시 뜬다.
/// 그냥 닫기는 기록하지 않는다(앱을 다시 켜면 다시 뜬다).
class HomeEventLocalDatasource {
  HomeEventLocalDatasource(this._prefs);

  final SharedPreferences _prefs;

  static const _dismissedIdsKey = 'home_event_dismissed_ids';
  static const _dismissedTodayKey = 'home_event_dismissed_today';

  /// 행사가 해마다 쌓여도 저장값이 끝없이 커지지 않게 최근 것만 남긴다
  static const _maxIds = 20;

  static Future<HomeEventLocalDatasource> open() async =>
      HomeEventLocalDatasource(await SharedPreferences.getInstance());

  /// 지금 띄울지 ([shouldShowHomeEvent]에 저장된 기록을 넘긴다)
  bool shouldShow(HomeEventModal modal, DateTime now) => shouldShowHomeEvent(
    modal: modal,
    now: now,
    dismissedIds: (_prefs.getStringList(_dismissedIdsKey) ?? const []).toSet(),
    dismissedToday: _prefs.getString(_dismissedTodayKey),
  );

  /// 사용자가 "다시 보지 않기" 쪽을 눌렀을 때 기록한다
  Future<void> remember(HomeEventModal modal, DateTime now) async {
    switch (modal.dismiss) {
      case HomeEventDismiss.forever:
        final ids = [...?_prefs.getStringList(_dismissedIdsKey)]
          ..remove(modal.id)
          ..add(modal.id);
        await _prefs.setStringList(
          _dismissedIdsKey,
          ids.length > _maxIds ? ids.sublist(ids.length - _maxIds) : ids,
        );
      case HomeEventDismiss.today:
        await _prefs.setString(_dismissedTodayKey, todayKey(modal.id, now));
      case HomeEventDismiss.none:
        break;
    }
  }
}
