import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/constants/game_mode.dart';
import '../../../../core/constants/game_team.dart';
import '../../../../core/constants/ticket_policy.dart';
import '../../../../core/utils/read_future.dart';
import '../../../lobby/data/models/lobby_event_dto.dart';
import '../../data/models/lobby_info_response.dart';
import 'game_participant_provider.dart';
import 'session_provider.dart';

part 'waiting_room_participants_provider.g.dart';

/// 대기실 참가자 목록 상태
class WaitingRoomParticipantsState {
  final List<LobbyParticipantInfo> participants;
  final int? hostParticipantId;

  const WaitingRoomParticipantsState({
    this.participants = const [],
    this.hostParticipantId,
  });

  /// 팀별 참가자 필터
  List<LobbyParticipantInfo> byTeam(String team) => participants
      .where((p) => p.team.toUpperCase() == team.toUpperCase())
      .toList();

  /// 다음 판에 쓸 티켓이 없는 사람 수
  int get missingTicketCount =>
      participants.where((p) => p.ticketReady == false).length;

  /// 맛보기 티켓이 없는 사람 수. 모르면 없는 것으로 센다. 권했다가 서버가 거절하지 않게 한다
  int get missingTrialCount =>
      participants.where((p) => p.trialReady != true).length;

  /// 방장이 게임을 시작할 수 있는지.
  ///
  /// 서버 시작 검사와 같게 경찰과 도둑이 각각 1명 이상이어야 한다(#661, BE #230).
  /// 혼자 있을 때와 모두 한 팀일 때가 여기에 걸린다. 이벤트 게임은 운영진만 먼저
  /// 들어오고 경찰은 시작 뒤 코드로 합류하므로 서버도 팀 구성을 보지 않는다.
  ///
  /// 좀비 모드는 팀을 시작할 때 서버가 뽑으므로 로비 팀 값을 보지 않는다. 2명 이상이고
  /// 시작 좀비 수보다 많아야 생존자가 남는다.
  ///
  /// 광고 티켓을 쓰는 방은 모두 티켓이 있거나, 대신 쓸 다른 티켓([hasOtherTicket])이
  /// 있어야 한다(#816, #818). 프리미엄 방은 방장이 시작할 때 가린다.
  bool canStart({
    required bool isEventGame,
    GameMode gameMode = GameMode.copsAndRobbers,
    int startChaserCount = 1,
    TicketPolicy ticketPolicy = TicketPolicy.none,
    bool hasOtherTicket = false,
  }) {
    if (ticketPolicy == TicketPolicy.ad &&
        missingTicketCount > 0 &&
        !hasOtherTicket) {
      return false;
    }
    if (gameMode.assignsTeamsAtStart) {
      return participants.length >= 2 && startChaserCount < participants.length;
    }
    return isEventGame ||
        (byTeam(GameTeam.police).isNotEmpty &&
            byTeam(GameTeam.robber).isNotEmpty);
  }

  WaitingRoomParticipantsState copyWith({
    List<LobbyParticipantInfo>? participants,
    int? hostParticipantId,
  }) {
    return WaitingRoomParticipantsState(
      participants: participants ?? this.participants,
      hostParticipantId: hostParticipantId ?? this.hostParticipantId,
    );
  }
}

/// 대기실 참가자 목록 관리 Notifier
///
/// 흐름: WaitingRoomPage에서 fetchLobbyInfoProvider로 초기 목록 조회 →
/// [initFromApi]로 상태 초기화 → 이후 STOMP 로비 이벤트로 증분 업데이트.
@riverpod
class WaitingRoomParticipants extends _$WaitingRoomParticipants {
  @override
  WaitingRoomParticipantsState build() => const WaitingRoomParticipantsState();

  /// 티켓 조회가 실패했을 때 다시 묻기까지 기다리는 시간(초)
  static const _ticketRetryDelays = [2, 4];

  /// 티켓 상태나 정책이 바뀔 때마다 오른다. 조회 앞뒤 값이 다르면 그 응답은 옛 상태일 수 있다
  int get ticketVersion => _ticketVersion;
  int _ticketVersion = 0;

  /// 방장 설정
  void setHost(int participantId) {
    state = state.copyWith(hostParticipantId: participantId);
  }

  /// 로비 조회 응답으로 초기 참가자 목록 및 방장 설정.
  ///
  /// WaitingRoomPage가 fetchLobbyInfoProvider(gameId) 결과를 받아 호출하며,
  /// 이후 STOMP 로비 이벤트는 _listenLobbyEvents()에서 증분 업데이트만 담당.
  void initFromApi({
    required List<LobbyParticipantInfo> participants,
    required int hostParticipantId,
  }) {
    state = WaitingRoomParticipantsState(
      participants: participants,
      hostParticipantId: hostParticipantId,
    );
  }

  /// 대기방을 다시 조회해 티켓 정책과 준비 여부만 반영한다.
  ///
  /// 목록은 STOMP 이벤트가 관리하므로 건드리지 않는다. 조회하는 사이 티켓 이벤트가 왔으면
  /// 옛 응답이 새 상태를 덮지 않게 다시 묻는다.
  ///
  /// 끝내 실패하면 티켓을 요구하지 않는 방으로 둔다. 옛 상태를 믿으면 시작 버튼이 계속 꺼져
  /// 있을 수 있고, 실제 확인은 서버가 시작할 때 다시 한다.
  Future<void> refreshTickets(int gameId) async {
    // 진행 중인 다른 조회(입장 조회 포함)의 응답을 옛 것으로 표시한다
    _ticketVersion++;
    var failures = 0;
    while (true) {
      final version = _ticketVersion;
      try {
        ref.invalidate(fetchLobbyInfoProvider(gameId));
        final lobby = await ref.readFuture(
          fetchLobbyInfoProvider(gameId).future,
        );
        if (!ref.mounted) return;
        if (version != _ticketVersion) continue;
        _applyTickets(lobby);
        return;
      } catch (e) {
        debugPrint('[WaitingRoomParticipants] 티켓 상태 조회 실패: $e');
        if (!ref.mounted) return;
        if (failures == _ticketRetryDelays.length) {
          ref
              .read(gameParticipantProvider.notifier)
              .setTicketPolicy(TicketPolicy.none);
          return;
        }
        await Future<void>.delayed(
          Duration(seconds: _ticketRetryDelays[failures++]),
        );
        if (!ref.mounted) return;
      }
    }
  }

  void _applyTickets(LobbyInfoResponse lobby) {
    final latest = {for (final p in lobby.participants) p.participantId: p};
    state = state.copyWith(
      participants: [
        for (final p in state.participants)
          if (latest[p.participantId] case final now?)
            p.copyWith(ticketReady: now.ticketReady, trialReady: now.trialReady)
          else
            p,
      ],
    );
    ref
        .read(gameParticipantProvider.notifier)
        .setTicketPolicy(lobby.ticketPolicy);
  }

  /// [임시] 더미 데이터 로드 (서버 미연동 시 UI 확인용)
  ///
  /// participantId=3이 나(방장), 경찰과 도둑이 모두 있어
  /// 방장 왕관 표시 및 게임 시작 버튼 활성화를 확인할 수 있다.
  void loadDummyData() {
    state = WaitingRoomParticipantsState(
      hostParticipantId: 3,
      participants: const [
        LobbyParticipantInfo(
          participantId: 3,
          nickname: '포근포근곰...',
          team: GameTeam.police,
        ),
        LobbyParticipantInfo(
          participantId: 1,
          nickname: '오동통 너구리',
          team: GameTeam.police,
        ),
        LobbyParticipantInfo(
          participantId: 2,
          nickname: '닉네임',
          team: GameTeam.police,
        ),
        LobbyParticipantInfo(
          participantId: 4,
          nickname: '닉네임',
          team: GameTeam.robber,
        ),
      ],
    );
  }

  /// 로비 이벤트 처리
  void handleLobbyEvent(LobbyEventDto event) {
    debugPrint('[WaitingRoomParticipants] 이벤트 처리: ${event.type}');

    switch (event.type) {
      case LobbyEventType.enter:
        _handleEnter(event.data);
      case LobbyEventType.exit:
        _handleExit(event.data);
      case LobbyEventType.teamUpdate:
        _handleUpdate(event.data);
      case LobbyEventType.hostChanged:
        _handleHostChanged(event.data);
      case LobbyEventType.kicked:
        _handleKicked(event.data);
      case LobbyEventType.ticketUpdated:
        _handleTicketUpdated(event.data);
      default:
        break;
    }
  }

  /// data에서 participant 정보를 추출
  ///
  /// 서버 이벤트 data 구조 (이벤트별 키가 다름):
  /// - ENTER: `{ "newParticipant": { ... } }` 또는 `{ "participant": { ... } }`
  /// - HOST_CHANGED: `{ "newHost": { ... } }` 또는 `{ "participant": { ... } }`
  /// - 기타: `{ "participant": { ... } }` 또는 직접 포함
  Map<String, dynamic> _extractParticipant(Map<String, dynamic> data) {
    // 서버 명세 우선 키
    for (final key in ['newParticipant', 'newHost', 'participant']) {
      if (data.containsKey(key) && data[key] is Map) {
        return data[key] as Map<String, dynamic>;
      }
    }
    return data;
  }

  void _handleTicketUpdated(Map<String, dynamic> data) {
    final participant = _extractParticipant(data);
    final pid = participant['participantId'];
    final ticketReady = participant['ticketReady'];
    final trialReady = participant['trialReady'];
    if (pid is! int || (ticketReady is! bool && trialReady is! bool)) return;
    _ticketVersion++;
    state = state.copyWith(
      participants: [
        for (final p in state.participants)
          p.participantId == pid
              ? p.copyWith(
                  ticketReady: ticketReady is bool
                      ? ticketReady
                      : p.ticketReady,
                  trialReady: trialReady is bool ? trialReady : p.trialReady,
                )
              : p,
      ],
    );
  }

  void _handleEnter(Map<String, dynamic> data) {
    // 티켓을 모르는 서버는 이 키를 보내지 않는다. 그때는 알고 있던 정책을 둔다
    if (data['ticketPolicy'] case final Object json) {
      final policy = TicketPolicy.fromJson(json);
      if (policy != ref.read(gameParticipantProvider)?.ticketPolicy) {
        _ticketVersion++;
        ref.read(gameParticipantProvider.notifier).setTicketPolicy(policy);
      }
    }
    try {
      final participantData = _extractParticipant(data);
      final info = LobbyParticipantInfo.fromJson(participantData);
      if (!state.participants.any(
        (p) => p.participantId == info.participantId,
      )) {
        state = state.copyWith(participants: [...state.participants, info]);
      }
    } catch (e) {
      debugPrint('[WaitingRoomParticipants] ENTER 파싱 실패: $e');
    }
  }

  void _handleExit(Map<String, dynamic> data) {
    // 서버 EXIT data: { "exitedParticipantId": 37, "currentCount": 1, "maxCount": 27 }
    final pid =
        data['exitedParticipantId'] as int? ?? data['participantId'] as int?;
    if (pid == null) return;
    state = state.copyWith(
      participants: state.participants
          .where((p) => p.participantId != pid)
          .toList(),
    );
  }

  void _handleUpdate(Map<String, dynamic> data) {
    try {
      final participantData = _extractParticipant(data);
      var info = LobbyParticipantInfo.fromJson(participantData);
      final exists = state.participants.any(
        (p) => p.participantId == info.participantId,
      );

      if (!exists) {
        // 초기 fetch와 STOMP 이벤트 사이 race condition 방어 — 목록에 없는
        // 참가자의 UPDATE 이벤트가 먼저 도달하면 신규 ENTER로 간주해 추가한다.
        state = state.copyWith(participants: [...state.participants, info]);
        return;
      }

      final old = state.participants.firstWhere(
        (p) => p.participantId == info.participantId,
      );
      // 팀 이벤트에 티켓 값이 없으면 알고 있던 값을 잇는다
      info = info.copyWith(
        ticketReady: info.ticketReady ?? old.ticketReady,
        trialReady: info.trialReady ?? old.trialReady,
      );
      final teamChanged = old.team.toUpperCase() != info.team.toUpperCase();

      if (teamChanged) {
        // 팀 변경 시 기존 위치에서 제거 후 맨 뒤에 추가 → 새 팀 마지막 위치
        final updated =
            state.participants
                .where((p) => p.participantId != info.participantId)
                .toList()
              ..add(info);
        state = state.copyWith(participants: updated);
      } else {
        state = state.copyWith(
          participants: state.participants
              .map((p) => p.participantId == info.participantId ? info : p)
              .toList(),
        );
      }
    } catch (e) {
      debugPrint('[WaitingRoomParticipants] UPDATE 파싱 실패: $e');
    }
  }

  void _handleHostChanged(Map<String, dynamic> data) {
    // 서버 HOST_CHANGED data: { "participant": { "participantId": ... } }
    // 또는 { "newHostParticipantId": ... } 등 다양한 형태 대응
    final participantData = _extractParticipant(data);
    final newHostId =
        participantData['participantId'] as int? ??
        data['newHostParticipantId'] as int?;
    if (newHostId != null) {
      state = state.copyWith(hostParticipantId: newHostId);
    }
  }

  void _handleKicked(Map<String, dynamic> data) {
    // 서버 KICKED data: { "kickedParticipantId": 3, "nickname": "도둑1" }
    final pid = data['kickedParticipantId'] as int?;
    if (pid == null) return;
    state = state.copyWith(
      participants: state.participants
          .where((p) => p.participantId != pid)
          .toList(),
    );
  }

  /// [임시] 더미 참가자 팀 변경
  void changeDummyTeam(int participantId, String newTeam) {
    final target = state.participants.firstWhere(
      (p) => p.participantId == participantId,
    );
    final moved = target.copyWith(team: newTeam);
    final updated =
        state.participants
            .where((p) => p.participantId != participantId)
            .toList()
          ..add(moved);
    state = state.copyWith(participants: updated);
  }

  /// 상태 초기화
  void clear() {
    state = const WaitingRoomParticipantsState();
  }
}
