import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/constants/spacing_and_radius.dart';
import '../../../../core/constants/text_styles.dart';
import '../../../../core/services/vibration_service.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/models/wanted_result_model.dart';
import 'game_over_result_dialog.dart';

/// 공유 시트에 넘길 순위 글자
String wantedRankingShareText(
  AppLocalizations l10n,
  WantedResultModel result,
) => [
  '${l10n.gameModeWanted} ${l10n.wantedResultRanking}',
  for (final r in result.ranking)
    '${l10n.wantedResultRank(r.rank)} ${r.nickname} · ${l10n.wantedSceneBounty(r.score)}',
].join('\n');

/// 현상수배의 마지막 순위 화면. 승리 팀이 없어 순위와 판별 결과를 보여 준다.
///
/// 마지막 판의 역할이 사람마다 달라 팀 테마 없이 밝은 바탕 하나만 쓴다.
class WantedResultView extends StatelessWidget {
  const WantedResultView({
    super.key,
    required this.result,
    required this.myParticipantId,
    required this.onShare,
    required this.onHome,
    required this.onRematch,
  });

  final WantedResultModel result;
  final int myParticipantId;
  final VoidCallback onShare;
  final VoidCallback onHome;
  final VoidCallback onRematch;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final heading = AppTextStyles.label16Medium.copyWith(
      color: AppColors.black600,
    );
    return Material(
      color: AppColors.white,
      child: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: AppSpacing.horizontal8,
                vertical: AppSpacing.vertical8,
              ),
              child: Row(
                children: [
                  // 오른쪽 아이콘만큼 왼쪽을 비워 제목이 가운데에 온다
                  const SizedBox(width: kMinInteractiveDimension),
                  Expanded(
                    child: Text(
                      l10n.gameOverBannerTitle,
                      textAlign: TextAlign.center,
                      style: AppTextStyles.subHeading_18.copyWith(
                        color: AppColors.black,
                      ),
                    ),
                  ),
                  IconButton(
                    tooltip: l10n.buttonShare,
                    onPressed: () {
                      VibrationService.instance().buttonTap();
                      onShare();
                    },
                    icon: SvgPicture.asset(AppIcons.upload, width: 20.w),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                padding: EdgeInsets.symmetric(
                  horizontal: AppSpacing.horizontal24,
                  vertical: AppSpacing.vertical12,
                ),
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(l10n.wantedResultRanking, style: heading),
                      ),
                      Text(l10n.wantedResultBounty, style: heading),
                    ],
                  ),
                  for (final rank in result.ranking)
                    _RankRow(
                      rank: rank,
                      isMe: rank.participantId == myParticipantId,
                    ),
                  if (result.rounds.isNotEmpty) ...[
                    SizedBox(height: AppSpacing.vertical32),
                    Text(l10n.wantedResultRounds, style: heading),
                    for (final round in result.rounds) _RoundRow(round: round),
                  ],
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: AppSpacing.horizontal24,
                vertical: AppSpacing.vertical16,
              ),
              child: GameResultActionButtons(
                isDarkMode: false,
                onGoHome: onHome,
                onRematch: onRematch,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RankRow extends StatelessWidget {
  const _RankRow({required this.rank, required this.isMe});

  final WantedRankModel rank;
  final bool isMe;

  @override
  Widget build(BuildContext context) {
    final style = isMe
        ? AppTextStyles.subHeading_18.copyWith(color: AppColors.blue)
        : AppTextStyles.label16Medium.copyWith(color: AppColors.black800);
    return Padding(
      padding: EdgeInsets.only(top: AppSpacing.vertical16),
      child: Row(
        children: [
          ConstrainedBox(
            // 닉네임 시작 위치를 맞춘다. 글자가 커지면 그만큼 넓어진다
            constraints: BoxConstraints(minWidth: 48.w),
            child: Text(
              AppLocalizations.of(context).wantedResultRank(rank.rank),
              style: style,
            ),
          ),
          SizedBox(width: AppSpacing.horizontal8),
          Expanded(
            child: Text(
              rank.nickname,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: style,
            ),
          ),
          SizedBox(width: AppSpacing.horizontal8),
          Text('${rank.score}', style: style),
        ],
      ),
    );
  }
}

class _RoundRow extends StatelessWidget {
  const _RoundRow({required this.round});

  final WantedRoundResultModel round;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final winner = round.winnerParticipantId;
    final escaped = winner == null
        ? round.reason == 'SURVIVED'
        : winner == round.wantedParticipantId;
    final outcome = escaped
        ? l10n.wantedSceneSurvived
        : winner == null
        ? l10n.wantedResultNoWinner
        : l10n.wantedSceneCaught(
            round.winnerNickname ?? l10n.gameRoleSheriffLabel,
          );

    return Padding(
      padding: EdgeInsets.only(top: AppSpacing.vertical16),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.wantedResultRoundWanted(round.roundNumber),
                  style: AppTextStyles.paragraph_14.copyWith(
                    color: AppColors.black500,
                  ),
                ),
                SizedBox(height: AppSpacing.vertical4),
                Text(
                  round.wantedNickname,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.label_16.copyWith(
                    color: AppColors.black900,
                  ),
                ),
                SizedBox(height: AppSpacing.vertical4),
                Text(
                  outcome,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.paragraph_14.copyWith(
                    color: AppColors.black600,
                  ),
                ),
              ],
            ),
          ),
          // 아무도 못 받은 판의 금액은 받은 것처럼 읽혀 적지 않는다
          if (escaped || winner != null) ...[
            SizedBox(width: AppSpacing.horizontal8),
            Text(
              '${round.bounty}',
              style: AppTextStyles.label16Medium.copyWith(
                color: AppColors.black800,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
