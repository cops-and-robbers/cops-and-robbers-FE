import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/constants/app_shadows.dart';
import '../../../../core/constants/spacing_and_radius.dart';
import '../../../../core/services/vibration_service.dart';
import '../../../../l10n/app_localizations.dart';
import '../providers/radio_session_provider.dart';

/// 무전 상태가 [previous]에서 [next]로 바뀔 때 스낵바로 알릴 문구. 알릴 게 없으면 null. (#722)
///
/// 혼잡으로 막힌 순간과, 혼잡이 풀려 방에 들어간 순간만 알린다.
String? radioStatusNotice(
  AppLocalizations l10n,
  RadioStatus? previous,
  RadioStatus next,
) {
  if (next == RadioStatus.serverBusy && previous != RadioStatus.serverBusy) {
    return l10n.errorCodeRadioServerBusy;
  }
  if (previous == RadioStatus.serverBusy && next == RadioStatus.ready) {
    return l10n.radioConnected;
  }
  return null;
}

/// 누르고 있는 동안만 말하는 무전 버튼 (#697). 게임 화면 좌우 버튼(SvgIconButton)과 같은 크기.
///
/// 누름/뗌을 받아야 해서 [Listener]를 쓴다 — 포인터가 취소돼도 [onRelease]가 불려 마이크가 닫힌다.
class RadioPttButton extends StatelessWidget {
  const RadioPttButton({
    super.key,
    required this.state,
    required this.onPress,
    required this.onRelease,
    required this.onBlockedTap,
    this.isDarkMode = false,
  });

  final RadioSessionState state;

  /// 좀비 모드 경찰(좀비)은 다크 테마다 — 옆 버튼들처럼 검정 배경 + 초록으로 바꾼다
  final bool isDarkMode;
  final VoidCallback onPress;
  final VoidCallback onRelease;

  /// 대기 시간·서버 혼잡·다른 경찰 송신 중에 눌렀을 때 — 왜 안 되는지 알려 준다
  final VoidCallback onBlockedTap;

  bool get _canTalk =>
      state.status == RadioStatus.ready && state.speakerIdentity == null;

  @override
  Widget build(BuildContext context) {
    final isTalking = state.isTalking;
    final accent = isDarkMode ? AppColors.green : AppColors.blue;
    final iconColor = isTalking
        // 초록 위 흰 아이콘은 대비가 약해 다크에선 검정으로 뺀다
        ? (isDarkMode ? AppColors.black : AppColors.white)
        : _canTalk
        ? accent
        : (isDarkMode ? AppColors.black700 : AppColors.black200);

    return Semantics(
      button: true,
      enabled: _canTalk,
      label: AppLocalizations.of(context).radioPttLabel,
      child: Listener(
        behavior: HitTestBehavior.opaque,
        onPointerDown: (_) {
          // 마이크 거부 상태는 그대로 넘긴다 — 설정에서 허용하고 돌아왔으면 누를 때 다시 준비된다
          if (state.status == RadioStatus.micDenied) return onPress();
          if (!_canTalk) return onBlockedTap();
          VibrationService.instance().buttonTap();
          onPress();
        },
        onPointerUp: (_) => onRelease(),
        onPointerCancel: (_) => onRelease(),
        child: AnimatedScale(
          scale: isTalking ? 1.08 : 1,
          duration: const Duration(milliseconds: 80),
          child: Container(
            width: 56.w,
            height: 56.w,
            decoration: BoxDecoration(
              color: isTalking
                  ? accent
                  : (isDarkMode ? AppColors.black : AppColors.white),
              borderRadius: AppRadius.xlarge,
              boxShadow: AppShadows.softThemed(isDarkMode),
            ),
            alignment: Alignment.center,
            child: SvgPicture.asset(
              AppIcons.mic,
              width: 32.w,
              height: 32.w,
              colorFilter: ColorFilter.mode(iconColor, BlendMode.srcIn),
            ),
          ),
        ),
      ),
    );
  }
}
