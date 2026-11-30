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

/// 좀비 모드 대기실의 두 칸 — "좀비"와 "참가자".
///
/// 팀은 시작할 때 서버가 뽑으므로 로비의 `team` 값은 의미가 없다. 그래서 전원을 참가자 칸에
/// 모으고, 좀비 칸에는 누가 될지 모른다는 뜻의 캐릭터 하나만 둔다. 팀을 옮기는 카드와
/// 접기·펼치기는 없다. 대기 중에는 항상 밝은 화면이다.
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
        _Header(
          iconPath: AppIcons.role(
            isPolice: true,
            isDark: false,
            mode: GameMode.zombie,
          ),
          title: l10n.lobbyZombieTitle,
          trailing: l10n.lobbyZombieRandomCount(startChaserCount),
          flexibleTrailing: true,
        ),
        _Cards(
          children: [
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  width: 72.w,
                  height: 84.h,
                  child: SvgPicture.asset(
                    modeCharacterAssetPath(GameMode.zombie, isPolice: true),
                    fit: BoxFit.contain,
                  ),
                ),
                SizedBox(height: AppSpacing.vertical4),
                SizedBox(
                  width: 72.w,
                  child: Text(
                    l10n.lobbyZombieWhoLabel,
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.tag_10.copyWith(
                      color: AppColors.black800,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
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

class _Header extends StatelessWidget {
  const _Header({
    required this.iconPath,
    required this.title,
    required this.trailing,
    this.flexibleTrailing = false,
  });

  final String iconPath;
  final String title;
  final String trailing;

  /// 남는 폭에서 줄어들어야 하는 문구인지 (en·ja 가 길다)
  final bool flexibleTrailing;

  @override
  Widget build(BuildContext context) {
    final trailingText = Text(
      trailing,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: AppTextStyles.tag_12.copyWith(color: AppColors.black600),
    );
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
          if (flexibleTrailing) Flexible(child: trailingText) else trailingText,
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
