import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/game_mode.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/constants/app_shadows.dart';
import '../../../../core/constants/spacing_and_radius.dart';
import '../../../../core/constants/text_styles.dart';
import '../../../../core/i18n/role_names.dart';
import '../../../../l10n/app_localizations.dart';

/// "상희 무전 중" — 참가자 목록에 없으면 이름 대신 "경찰"(술래잡기는 "술래", 좀비는 "좀비", 현상수배는 "보안관")
String radioSpeakerLabel(
  AppLocalizations l10n,
  String identity,
  Map<String, String> nicknamesByParticipantId, {
  required GameMode mode,
}) => l10n.radioSpeaking(
  nicknamesByParticipantId[identity] ??
      byMode(
        mode,
        classic: l10n.radioSpeakerFallback,
        tag: l10n.radioSpeakerFallbackTag,
        zombie: l10n.radioSpeakerFallbackZombie,
        wanted: l10n.radioSpeakerFallbackWanted,
      ),
);

/// 다른 경찰이 무전으로 말하는 동안 무전 버튼 위에 뜨는 파란 알약 (#697). 다크 테마(좀비)는 초록
///
/// 채팅 미리보기(흰 말풍선 + 본문)와 헷갈리지 않게 파란 바탕·알약 모양·"무전 중" 문구로 구분한다.
/// 말이 끝날 때까지 떠 있고, 깜박이는 점이 지금 송신 중이라는 뜻이다.
class RadioSpeakerPill extends StatefulWidget {
  const RadioSpeakerPill({
    super.key,
    required this.label,
    this.isDarkMode = false,
  });

  final String label;

  /// 좀비 모드 경찰(좀비)은 다크 테마다 — 무전 버튼처럼 초록 바탕 + 검정 글자로 바꾼다
  final bool isDarkMode;

  @override
  State<RadioSpeakerPill> createState() => _RadioSpeakerPillState();
}

class _RadioSpeakerPillState extends State<RadioSpeakerPill>
    with SingleTickerProviderStateMixin {
  late final _blink = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 500),
    lowerBound: 0.3,
  )..repeat(reverse: true);

  @override
  void dispose() {
    _blink.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dark = widget.isDarkMode;
    // 초록 위 흰 글자는 대비가 약해 다크에선 검정으로 뺀다
    final onPill = dark ? AppColors.black : AppColors.white;
    return ConstrainedBox(
      constraints: BoxConstraints(maxWidth: 300.w),
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: AppSpacing.horizontal14,
          vertical: AppSpacing.vertical10,
        ),
        decoration: BoxDecoration(
          color: dark ? AppColors.green : AppColors.blue,
          borderRadius: AppRadius.pill,
          boxShadow: dark ? AppShadows.softThemed(true) : AppShadows.soft,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            FadeTransition(
              opacity: _blink,
              child: Container(
                width: AppSpacing.horizontal8,
                height: AppSpacing.horizontal8,
                decoration: BoxDecoration(
                  color: onPill,
                  shape: BoxShape.circle,
                ),
              ),
            ),
            SizedBox(width: AppSpacing.horizontal6),
            SvgPicture.asset(
              AppIcons.mic,
              width: AppSpacing.horizontal16,
              height: AppSpacing.horizontal16,
              colorFilter: ColorFilter.mode(onPill, BlendMode.srcIn),
            ),
            SizedBox(width: AppSpacing.horizontal6),
            Flexible(
              child: Text(
                widget.label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.paragraph14Semibold.copyWith(
                  color: onPill,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
