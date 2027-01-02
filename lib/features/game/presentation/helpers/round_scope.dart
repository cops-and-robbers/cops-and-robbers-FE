import 'package:geolocator/geolocator.dart';

import 'dart:async';

import 'package:flutter/widgets.dart';

import '../../../../core/widgets/map/app_map.dart' show LatLng;
import '../../domain/entities/area_shape.dart';
import '../../domain/jail_escape_detector.dart';
import '../../domain/shrink_schedule.dart';
import '../../domain/zone_exit_detector.dart';
import '../../domain/zone_warning_flow.dart';
import 'shrink_controller.dart';
import 'start_intro_controller.dart';

/// 한 판 동안만 사는 값과 타이머. 판이 바뀌면 [dispose]하고 새로 만든다.
///
/// 게임 화면·소켓·GPS·지도처럼 판이 바뀌어도 살아 있는 것은 여기 두지 않는다.
class RoundScope {
  RoundScope({required this.zoneExitDetector});

  bool showParticipants = false;
  bool showChat = false;
  bool showArrestInfo = false;

  // 핑 선택 카드 위치(logical px). null이면 카드 미표시.
  Offset? pingCardOffset;
  // 카드에서 선택 시 사용할 롱프레스 좌표
  LatLng? pendingPingLatLng;

  /// 마지막으로 그린 좀비 모드 시야 마커(같은 편 포함)
  ({Map<int, GeoPoint> visible, Set<int> allies})? lastVision;

  // 재연결 시 시스템 메시지 중복 방지용 last-handled 값
  DateTime? lastHandledPoliceMove;
  DateTime? lastHandledLocationReveal;
  int lastHandledArrestCount = 0;
  int lastHandledEscapeCount = 0;
  int lastHandledMyArrestSeq = 0;

  /// 현상수배: 판 전환 장면을 띄우는 중
  bool showRoundScene = false;

  /// 현상수배: 판 시간이 끝나면 다음 판·게임 종료를 기다리며 10초 유예를 알린다
  Timer? timeUpTimer;
  bool isGrace = false;

  /// 구역 이탈/복귀 상태 전환 감지기
  final ZoneExitDetector zoneExitDetector;

  /// 이번 수감의 자동 탈옥 판정기. 수감이 시작되거나 풀리면 버리고 새로 만든다.
  /// 연결 끊김·재동기화로는 버리지 않는다(스펙 5장).
  JailEscapeDetector? jailEscapeDetector;

  /// 이탈 경고(배너·펄스·보더·반복 진동) 노출 중 여부
  ///
  /// 의미: "구역 밖에 있어 시각·진동 신호가 노출 중".
  /// `zoneExitDetector.isOutside`와 동기화되며, build 트리거를 위해 별도 보유.
  bool isZoneExitWarningActive = false;

  /// 구역 밖 체류 중 반복 진동 Timer (5초 주기)
  Timer? zoneExitVibrationTimer;

  /// 재연결 모달 종료 후 구역 이탈 팝업을 복구해야 함을 표시하는 보류 플래그.
  ///
  /// 다음 두 경로에서 `true` 로 세팅된다:
  /// 1) 재연결 모달 표시 중 새로 구역을 벗어난 경우 (`zoneExitDetector.onExitZone`)
  /// 2) 재연결 모달 진입 시점에 이미 구역 밖이거나 이탈 팝업이 떠 있던 경우
  ///    (`_showReconnectModalIfNeeded` → `shouldMarkZoneExitAsPendingOnReconnect`)
  ///
  /// 모달이 닫히면 `_processPendingZoneExit()` 이 `zoneExitDetector.isOutside`
  /// 를 재확인한 뒤 이탈 팝업과 진동을 복구한다. 구역으로 복귀하면
  /// `onEnterZone` 에서 `false` 로 리셋된다.
  bool pendingZoneExit = false;

  /// 구역 축소 (#668). 축소를 쓰지 않거나 시작 시각을 모르면 null — 원래 구역으로 판정한다.
  ShrinkState Function(DateTime now)? shrinkAt;
  ShrinkController? shrinkController;
  DateTime? shrinkStart;

  /// 현상수배의 이번 판 원 — 시간에 따라 줄지 않아 [shrinkController]가 없다. 그 밖에는 null.
  CircleShape? fixedCircle;

  /// 지도에 마지막으로 그린 지금 원 — 축소 순간 여기서부터 줄어들게 그린다
  CircleShape? drawnShrinkCircle;
  Timer? shrinkTweenTimer;

  /// 설정 조회 실패·시작 시각 없음일 때 축소 시계 만들기 재시도 (DEC-0149)
  Timer? shrinkRetryTimer;

  /// 밀려난 사람 위치에 빨간 링을 띄울 화면 좌표. 띄울 때마다 키를 바꿔 다시 재생한다.
  Offset? shrinkPulseAt;
  Key shrinkPulseKey = UniqueKey();

  /// 구역 밖 경고 누적 (#668). 축소 켠 일반 게임의 도둑과 현상수배의 수배범만 — 그 밖에는 null.
  ZoneWarningFlow? warningFlow;

  /// 위치가 안 와도 1초마다 경고 시간을 이어 센다 — iOS는 가만히 있으면 위치를 거의 안 준다
  Timer? zoneWarningTicker;

  /// 게임 시작 흐름(역할 배너·경찰 대기·도둑 설명·출동 카운팅). 더미 모드이거나 시작 시각을 모르면 null.
  StartIntroController? intro;
  Timer? policeReleaseTimer;
  Timer? dispatchCountdownTimer;
  DateTime? introStartTime;

  /// 현상수배 보안관이 출동을 기다리기 시작한 자리 — 여기서 벗어나면 한 번 안내한다
  Position? stayAnchor;
  bool stayPutAsked = false;

  /// 역할 배너를 다 함께 띄울 시각까지 감춰 둔다
  Timer? roleBannerTimer;
  DateTime? policeReleaseAt;
  int introWaitMinutes = 0;
  int introRevealMinutes = 5;
  bool rulesHintRequested = false;
  Timer? rulesHintTimer;

  /// 시작 시스템 메시지의 마지막 공지 배너가 내려가는 시각. 보내지 않았으면 null.
  DateTime? startBannersEndAt;

  /// 시간차로 보내는 시작 공지 예약
  final List<Timer> noticeTimers = [];

  /// 대기·설명 장면이 막 열렸는지 — 열리는 순간 한 번만 공지 시간을 다시 잡는다.
  bool sceneWasOpen = false;

  /// 판의 타이머를 모두 끊는다. 하나라도 남으면 다음 판 화면을 건드린다.
  void dispose() {
    zoneExitVibrationTimer?.cancel();
    shrinkController?.dispose();
    shrinkTweenTimer?.cancel();
    shrinkRetryTimer?.cancel();
    zoneWarningTicker?.cancel();
    policeReleaseTimer?.cancel();
    dispatchCountdownTimer?.cancel();
    roleBannerTimer?.cancel();
    rulesHintTimer?.cancel();
    timeUpTimer?.cancel();
    for (final timer in noticeTimers) {
      timer.cancel();
    }
    intro?.dispose();
  }
}
