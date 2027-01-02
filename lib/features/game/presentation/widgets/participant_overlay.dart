import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cops_and_robbers/core/utils/read_future.dart';

import '../../../../core/constants/game_mode.dart';
import '../../../../core/i18n/role_names.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/network/api_error_response.dart';
import '../../../../core/widgets/dividers/solid_divider.dart';
import '../../../../core/widgets/loading/shimmer_participant_skeleton.dart';
import '../../../../core/widgets/snackbars/app_snackbar.dart';
import '../../../../core/constants/text_styles.dart';
import '../../../lobby/data/models/lobby_event_dto.dart';
import '../../../session/data/models/in_game_participants_response.dart';
import '../../../session/presentation/providers/game_participant_provider.dart';
import '../../../session/presentation/providers/session_provider.dart';
import '../../../session/presentation/widgets/team_section.dart';
import '../../domain/robber_count.dart';
import '../helpers/game_over_guard.dart';
import '../providers/game_event_provider.dart';
import 'game_action_modal.dart';

import 'package:cops_and_robbers/core/constants/game_team.dart';
import 'package:cops_and_robbers/core/constants/participant_status.dart';

/// 게임 중 참가자 목록 오버레이
///
/// 사람 버튼 클릭 시 지도 위에 표시되는 참가자 목록.
/// 대기실과 동일한 TeamSection + ParticipantCard 스타일.
/// 하단 우측에 지도 버튼으로 복귀.
class ParticipantOverlay extends ConsumerStatefulWidget {
  const ParticipantOverlay({
    required this.onClose,
    required this.gameId,
    required this.myTeam,
    required this.myParticipantId,
    this.isDarkMode = false,
    super.key,
  });

  final VoidCallback onClose;

  /// 게임 ID
  final int gameId;

  /// 현재 플레이어 팀 ("POLICE" 또는 "ROBBER")
  final String myTeam;

  /// 현재 플레이어 참가자 ID
  final int myParticipantId;

  /// 다크 모드 여부 (도둑팀)
  final bool isDarkMode;

  @override
  ConsumerState<ParticipantOverlay> createState() => _ParticipantOverlayState();
}

class _ParticipantOverlayState extends ConsumerState<ParticipantOverlay> {
  bool _isPoliceExpanded = false;
  bool _isRobberExpanded = true;

  InGameParticipantsResponse? _participants;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _loadParticipants());
  }

  Future<void> _loadParticipants() async {
    if (!mounted) return;
    if (ref.read(gameEventProvider).isGameOver) return;

    final gameInfo = ref.read(gameParticipantProvider);
    if (gameInfo == null) return;

    try {
      final result = await ref.readFuture(
        fetchGameParticipantsProvider(gameInfo.gameId).future,
      );
      if (!mounted) return;
      if (ref.read(gameEventProvider).isGameOver) return;
      setState(() => _participants = result);
    } catch (e) {
      if (_isGameNotInProgressError(e)) return;
      debugPrint('[ParticipantOverlay] 참가자 조회 실패: $e');
    }
  }

  bool _isGameNotInProgressError(Object error) {
    if (error is! DioException) return false;
    final apiError = ApiErrorResponse.tryParse(error.response?.data);
    return GameOverGuard.isGameNotInProgressError(
      statusCode: error.response?.statusCode,
      errorCode: apiError?.errorCode,
    );
  }

  /// [InGameParticipant] → [LobbyParticipantInfo] 변환. 카드 모습은 [ParticipantCard]의
  /// gameStatus 로 정하므로 여기서는 이름과 팀만 옮긴다.
  LobbyParticipantInfo _toParticipantInfo(
    InGameParticipant p, {
    required bool isPolice,
  }) {
    return LobbyParticipantInfo(
      participantId: p.participantId,
      nickname: p.nickname,
      team: isPolice ? GameTeam.police : GameTeam.robber,
    );
  }

  /// 체포·탈옥 낙관적 반영까지 더한 도둑의 지금 수감 여부.
  ///
  /// 예전에는 카드 정보의 준비 필드를 수감 표시로 빌려 썼는데, 준비 상태가 없어지며(#661)
  /// 같은 판정을 여기서 직접 한다.
  bool _isRobberJailedNow(int participantId) {
    final gameEventState = ref.read(gameEventProvider);
    final robber = _participants?.robbers
        .where((p) => p.participantId == participantId)
        .firstOrNull;
    return isRobberJailed(
      participantId: participantId,
      serverStatus: robber?.status ?? ParticipantStatus.alive,
      arrestedIds: gameEventState.arrestedParticipantIds,
      escapedIds: gameEventState.escapedParticipantIds,
    );
  }

  /// 체포/탈옥 낙관적 업데이트를 반영한 도둑의 유효 상태.
  /// STOMP 이벤트 도착 전에 UI 가 즉시 반영되도록 보정된 값을 반환한다.
  String _effectiveRobberStatus(
    InGameParticipant p, {
    required bool isArrested,
    required bool isEscaped,
  }) {
    if (isEscaped) return ParticipantStatus.alive;
    if (isArrested) return ParticipantStatus.jailed;
    return p.status;
  }

  /// 경찰 역할 → ALIVE 도둑 카드 탭 시 체포 모달 표시
  ///
  /// 실제 게임에서는 QR 스캔(대면 확인)으로만 체포 가능하다.
  /// 카드 탭 체포는 디버그 빌드 전용 — 시뮬레이터/에뮬레이터로 흐름을 검증하기 위함.
  void _onRobberCardTap(LobbyParticipantInfo member) {
    if (!GameTeam.isPolice(widget.myTeam)) return;
    if (!kDebugMode) return;

    final gameEventState = ref.read(gameEventProvider);
    final participantInfo = ref.read(gameParticipantProvider);
    final mode = participantInfo?.gameMode ?? GameMode.copsAndRobbers;

    if (!gameEventState.canPoliceArrest(participantInfo: participantInfo)) {
      AppSnackbar.show(
        context,
        message: byMode(
          mode,
          classic: AppLocalizations.of(context).errorCannotArrestDuringWait,
          tag: AppLocalizations.of(context).errorCannotArrestDuringWaitTag,
          zombie: AppLocalizations.of(context)
              .errorCannotArrestDuringWaitZombie,
          wanted: AppLocalizations.of(context).errorCannotArrestDuringWaitWanted,
        ),
      );
      return;
    }

    // JAILED 상태는 체포 불가
    final participant = _participants?.robbers.firstWhere(
      (p) => p.participantId == member.participantId,
      orElse: () => InGameParticipant(
        participantId: member.participantId,
        nickname: member.nickname,
        status: ParticipantStatus.jailed,
      ),
    );
    if (participant?.status == ParticipantStatus.jailed) return;

    FocusScope.of(context).unfocus();
    final l10n = AppLocalizations.of(context);
    GameActionModal.show(
      context: context,
      title: byMode(
        mode,
        classic: l10n.dialogArrestConfirmTitle,
        tag: l10n.dialogArrestConfirmTitleTag,
        zombie: l10n.dialogArrestConfirmTitleZombie,
      ),
      message: '',
      confirmLabel: l10n.buttonYes,
      nickname: member.nickname,
      onConfirm: () => ref
          .read(gameEventProvider.notifier)
          .arrestRobber(widget.gameId, member.participantId),
    );
  }

  /// 도둑팀 카드 탭 통합 핸들러
  ///
  /// - 경찰 역할: ALIVE 도둑 체포 모달 표시
  /// - 도둑 역할 + 본인 카드 + JAILED 상태: 탈옥 모달 표시
  void _onRobberTeamCardTap(LobbyParticipantInfo member) {
    if (GameTeam.isPolice(widget.myTeam)) {
      _onRobberCardTap(member);
    } else {
      // 도둑 역할: 본인 카드 + JAILED 상태일 때만 탈옥
      if (member.participantId != widget.myParticipantId) return;
      // 감옥 없는 모드는 탈옥이 없다 (서버도 거절)
      if (!(ref.read(gameParticipantProvider)?.gameMode ??
              GameMode.copsAndRobbers)
          .usesJail) {
        return;
      }
      if (!_isRobberJailedNow(member.participantId)) return;

      // 모달 닫힘 시 채팅 입력 TextField로 포커스가 복원되어
      // 채팅 시트가 올라오는 현상 방지
      FocusScope.of(context).unfocus();
      final l10n = AppLocalizations.of(context);
      final arrestRevision = ref.read(gameEventProvider).localArrestRevision;
      GameActionModal.show(
        context: context,
        title: l10n.buttonEscape,
        message: l10n.dialogEscapeAttemptMessage,
        confirmLabel: l10n.buttonEscape,
        isDarkMode: widget.isDarkMode,
        onConfirm: () => ref
            .read(gameEventProvider.notifier)
            .escape(
              widget.gameId,
              widget.myParticipantId,
              expectedArrestRevision: arrestRevision,
            ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final gameInfo = ref.watch(gameParticipantProvider);
    final hostParticipantId = gameInfo?.hostParticipantId;
    final gameMode = gameInfo?.gameMode ?? GameMode.copsAndRobbers;

    // 게임 이벤트 상태 구독 (체포/탈옥 상태 반영용)
    final gameEventState = ref.watch(gameEventProvider);
    final arrestedIds = gameEventState.arrestedParticipantIds;
    // 탈옥 낙관적 업데이트 반영용 (STOMP 이벤트 도착 전 즉시 UI 반영)
    final escapedIds = gameEventState.escapedParticipantIds;

    // 체포 이벤트 수신 시 참가자 목록 갱신
    // 좀비 모드 감염은 수감 집합을 바꾸지 않으므로(생존자 칸 → 좀비 칸) 체포 횟수로도 본다
    ref.listen(gameEventProvider, (prev, next) {
      if (next.isGameOver) return;
      if (prev?.arrestEventCount != next.arrestEventCount ||
          prev?.arrestedParticipantIds != next.arrestedParticipantIds ||
          prev?.escapedParticipantIds != next.escapedParticipantIds ||
          prev?.leftParticipantIds != next.leftParticipantIds) {
        _loadParticipants();
      }
    });

    final policeMembers =
        _participants?.police
            .map((p) => _toParticipantInfo(p, isPolice: true))
            .toList() ??
        const [];

    final robberMembers =
        _participants?.robbers
            .map((p) => _toParticipantInfo(p, isPolice: false))
            .toList() ??
        const [];

    // ALIVE 도둑 수 (도주 중). 체포·탈옥 낙관적 업데이트를 서버 상태 위에 얹어 센다.
    final aliveCount =
        _participants?.robbers
            .where(
              (p) => !isRobberJailed(
                participantId: p.participantId,
                serverStatus: p.status,
                arrestedIds: arrestedIds,
                escapedIds: escapedIds,
              ),
            )
            .length ??
        0;

    // 게임방 컨텍스트에서 ParticipantCard 의 SVG 선택을 위한 상태 맵.
    // 낙관적 체포/탈옥 업데이트를 반영한 유효 상태 사용.
    final gameStatusMap = <int, String>{
      for (final p in _participants?.police ?? const <InGameParticipant>[])
        p.participantId: p.status,
      for (final p in _participants?.robbers ?? const <InGameParticipant>[])
        p.participantId: _effectiveRobberStatus(
          p,
          isArrested: arrestedIds.contains(p.participantId),
          isEscaped: escapedIds.contains(p.participantId),
        ),
    };

    // 참가자 데이터 로딩 중 → shimmer 스켈레톤 표시
    if (_participants == null) {
      return Container(
        color: widget.isDarkMode ? AppColors.black900 : AppColors.white,
        child: ShimmerParticipantSkeleton(isDarkMode: widget.isDarkMode),
      );
    }

    return Container(
      color: widget.isDarkMode ? AppColors.black900 : AppColors.white,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 경찰팀 섹션 (인원 카운트·빈 슬롯 미표시)
            TeamSection(
              team: GameTeam.police,
              members: policeMembers,
              isExpanded: _isPoliceExpanded,
              onToggle: () =>
                  setState(() => _isPoliceExpanded = !_isPoliceExpanded),
              hostParticipantId: hostParticipantId,
              myParticipantId: widget.myParticipantId,
              badge: const SizedBox.shrink(),
              isDarkMode: widget.isDarkMode,
              gameStatusByParticipantId: gameStatusMap,
              gameMode: gameMode,
            ),
            SolidDivider(
              color: widget.isDarkMode
                  ? AppColors.black800
                  : AppColors.black200,
            ),
            // 도둑팀 섹션 (도주 중 배지 표시, 빈 슬롯 미표시)
            TeamSection(
              team: GameTeam.robber,
              members: robberMembers,
              isExpanded: _isRobberExpanded,
              onToggle: () =>
                  setState(() => _isRobberExpanded = !_isRobberExpanded),
              hostParticipantId: hostParticipantId,
              myParticipantId: widget.myParticipantId,
              badge: _participants != null
                  ? _buildRobberBadge(aliveCount)
                  : null,
              onMemberTap: _onRobberTeamCardTap,
              isDarkMode: widget.isDarkMode,
              gameStatusByParticipantId: gameStatusMap,
              gameMode: gameMode,
            ),
          ],
        ),
      ),
    );
  }

  /// 도둑팀 헤더 배지: "현재 X명 도주 중!"
  Widget _buildRobberBadge(int count) {
    final badgeColor = widget.isDarkMode
        ? AppColors.green800
        : AppColors.blue800;
    final badgeBoldColor = widget.isDarkMode ? AppColors.green : AppColors.blue;
    final l10n = AppLocalizations.of(context);
    return RichText(
      text: TextSpan(
        style: AppTextStyles.tag_12.copyWith(color: badgeColor),
        children: [
          TextSpan(text: '${l10n.gameParticipantOverlayCurrent} '),
          TextSpan(
            text: l10n.gameParticipantOverlayCount(count),
            style: AppTextStyles.tag_12.copyWith(
              color: badgeBoldColor,
              fontWeight: FontWeight.w700,
            ),
          ),
          TextSpan(text: ' ${l10n.gameRobberStatusEscaping}'),
        ],
      ),
    );
  }
}
