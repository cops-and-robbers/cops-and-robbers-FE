import 'entities/home_event_modal.dart';

/// 홈 행사 모달을 지금 띄울지 (#730).
///
/// 닫은 기록은 저장소([HomeEventLocalDatasource])가 읽어 넘긴다. 판단을 저장소와
/// 떼어 둔 것은 기간·다시 보지 않기 조합을 저장 없이 시험하기 위해서다.
///
/// - 기간 밖이면 띄우지 않는다
/// - forever: 이 행사 id를 닫았으면 띄우지 않는다
/// - today: 이 행사를 오늘 닫았으면 띄우지 않는다(다음 날 다시 뜬다)
/// - none: 기록을 보지 않는다(앱을 켤 때마다 한 번)
bool shouldShowHomeEvent({
  required HomeEventModal modal,
  required DateTime now,
  required Set<String> dismissedIds,
  required String? dismissedToday,
}) {
  if (!modal.isActiveAt(now)) return false;
  return switch (modal.dismiss) {
    HomeEventDismiss.forever => !dismissedIds.contains(modal.id),
    HomeEventDismiss.today => dismissedToday != todayKey(modal.id, now),
    HomeEventDismiss.none => true,
  };
}

/// "오늘은 다시 보지 않기" 기록값. 날짜는 기기 시각 기준이다
String todayKey(String id, DateTime now) {
  String two(int n) => n.toString().padLeft(2, '0');
  return '$id|${now.year}-${two(now.month)}-${two(now.day)}';
}
