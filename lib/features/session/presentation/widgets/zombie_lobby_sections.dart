import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/constants/character_assets.dart';
import '../../../../core/constants/game_mode.dart';
import '../../../../core/constants/game_team.dart';
import '../../../../core/constants/spacing_and_radius.dart';
import '../../../../core/constants/text_styles.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../lobby/data/models/lobby_event_dto.dart';
import 'participant_card.dart';
import 'team_section.dart';

/// 좀비 모드 대기실 — 위쪽 모드 소개와 "참가자" 한 칸(#808).
///
/// 팀은 시작할 때 서버가 뽑으므로 로비의 `team` 값은 의미가 없다. 그래서 전원을 참가자 칸에
/// 모은다. 좀비 칸을 따로 두면 그 안의 캐릭터가 참가자처럼 보여, 소개 영역으로 올렸다.
/// 팀을 옮기는 카드와 접기·펼치기는 없다. 대기 중에는 항상 밝은 화면이다.
class ZombieLobbySections extends StatelessWidget {
  const ZombieLobbySections({
    required this.members,
    required this.startChaserCount,
    this.hostParticipantId,
    this.myParticipantId,
    this.onMemberTap,
    super.key,
  });

  final List<LobbyParticipantInfo> members;

  /// 시작할 때 뽑는 좀비 수
  final int startChaserCount;
  final int? hostParticipantId;
  final int? myParticipantId;
  final void Function(LobbyParticipantInfo)? onMemberTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    // 로비 팀 값은 무시하고 전원을 같은 쪽으로 그린다
    final sorted =
        sortParticipantsForDisplay(
          members,
          hostParticipantId: hostParticipantId,
          myParticipantId: myParticipantId,
        ).map(
          (p) => LobbyParticipantInfo(
            participantId: p.participantId,
            nickname: p.nickname,
            team: GameTeam.robber,
          ),
        );

    return Column(
      children: [
        _ZombieIntro(startChaserCount: startChaserCount),
        Padding(
          padding: AppPadding.horizontal20,
          child: const Divider(height: 1, color: AppColors.black100),
        ),
        _Header(
          iconPath: AppIcons.role(
            isPolice: false,
            isDark: false,
            mode: GameMode.zombie,
          ),
          title: l10n.lobbyParticipantsTitle,
          trailing: l10n.teamSectionCurrentCount(members.length),
        ),
        _Cards(
          children: [
            for (final member in sorted)
              ParticipantCard(
                participant: member,
                isHost: member.participantId == hostParticipantId,
                isMe: member.participantId == myParticipantId,
                gameMode: GameMode.zombie,
                onTap: onMemberTap != null ? () => onMemberTap!(member) : null,
              ),
          ],
        ),
      ],
    );
  }
}

/// 좀비 그림, 뽑는 방식, 감염·승리 규칙.
class _ZombieIntro extends StatelessWidget {
  const _ZombieIntro({required this.startChaserCount});

  final int startChaserCount;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final ruleStyle = AppTextStyles.tag_12.copyWith(
      height: 1.4,
      color: AppColors.black600,
    );
    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.horizontal24,
        AppSpacing.vertical12,
        AppSpacing.horizontal24,
        AppSpacing.vertical28,
      ),
      child: SizedBox(
        width: double.infinity,
        child: Column(
          children: [
            SizedBox(
              width: 160.w,
              height: 128.h,
              child: SvgPicture.asset(
                modeCharacterAssetPath(GameMode.zombie, isPolice: true),
                fit: BoxFit.contain,
              ),
            ),
            SizedBox(height: AppSpacing.vertical16),
            Text(
              l10n.lobbyZombieWhoLabel,
              textAlign: TextAlign.center,
              style: AppTextStyles.heading_20.copyWith(
                height: 1.3,
                color: AppColors.black,
              ),
            ),
            SizedBox(height: AppSpacing.vertical8),
            Text(
              '${l10n.lobbyZombieTitle} · '
              '${l10n.lobbyZombieRandomCount(startChaserCount)}',
              textAlign: TextAlign.center,
              style: AppTextStyles.paragraph_14.copyWith(
                color: AppColors.black800,
              ),
            ),
            SizedBox(height: AppSpacing.vertical8),
            Text(
              l10n.modeCardZombieDescription,
              textAlign: TextAlign.center,
              style: ruleStyle,
            ),
            SizedBox(height: AppSpacing.vertical4),
            Text(
              l10n.modeCardZombieWin,
              textAlign: TextAlign.center,
              style: ruleStyle,
            ),
          ],
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({
    required this.iconPath,
    required this.title,
    required this.trailing,
  });

  final String iconPath;
  final String title;
  final String trailing;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
      child: Row(
        children: [
          SvgPicture.asset(iconPath, width: 28.w, height: 28.w),
          SizedBox(width: 8.w),
          Text(
            title,
            style: AppTextStyles.label_16.copyWith(color: AppColors.black),
          ),
          SizedBox(width: 4.w),
          Text(
            trailing,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.tag_12.copyWith(color: AppColors.black600),
          ),
        ],
      ),
    );
  }
}

class _Cards extends StatelessWidget {
  const _Cards({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topLeft,
      child: Padding(
        padding: EdgeInsets.only(left: 30.w, right: 24.w, bottom: 20.h),
        child: Wrap(spacing: 16.w, runSpacing: 16.h, children: children),
      ),
    );
  }
}
