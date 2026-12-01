import 'package:cops_and_robbers/features/session/data/datasources/home_event_local_datasource.dart';
import 'package:cops_and_robbers/features/session/domain/entities/home_event_modal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

final _now = DateTime(2026, 12, 24, 9);

HomeEventModal _modal(
  String id, [
  HomeEventDismiss dismiss = HomeEventDismiss.forever,
]) => HomeEventModal(
  id: id,
  title: const LocalizedText({'ko': '제목'}),
  dismiss: dismiss,
);

Future<HomeEventLocalDatasource> _open() async =>
    HomeEventLocalDatasource(await SharedPreferences.getInstance());

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('dismissed_event_stays_hidden_when_home_is_opened_again', () async {
    await (await _open()).remember(_modal('xmas'), _now);

    // 앱을 다시 켠 것처럼 메모리 캐시가 아니라 저장소에서 다시 읽는다
    await (await SharedPreferences.getInstance()).reload();
    expect((await _open()).shouldShow(_modal('xmas'), _now), isFalse);
  });

  test('next_event_is_shown_when_previous_one_was_dismissed', () async {
    await (await _open()).remember(_modal('xmas'), _now);

    expect((await _open()).shouldShow(_modal('newyear'), _now), isTrue);
  });

  test('today_dismissal_expires_when_the_day_changes', () async {
    final modal = _modal('xmas', HomeEventDismiss.today);
    await (await _open()).remember(modal, _now);
    final store = await _open();

    expect(store.shouldShow(modal, _now), isFalse);
    expect(store.shouldShow(modal, _now.add(const Duration(days: 1))), isTrue);
  });

  // 행사가 몇 년 쌓여도 저장값이 끝없이 커지지 않게 최근 것만 남긴다
  test('only_recent_ids_are_kept_when_many_events_were_dismissed', () async {
    final store = await _open();
    for (var i = 0; i < 25; i++) {
      await store.remember(_modal('e$i'), _now);
    }

    expect(store.shouldShow(_modal('e24'), _now), isFalse);
    expect(store.shouldShow(_modal('e0'), _now), isTrue);
  });
}
