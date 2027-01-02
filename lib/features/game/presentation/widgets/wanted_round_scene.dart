import 'dart:async';

import 'package:clock/clock.dart';
import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/spacing_and_radius.dart';
import '../../../../core/constants/text_styles.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/models/wanted_round_model.dart';

/// 현상수배 판 전환 임시 장면 — 지난 판 결과, 이번 판 수배범, 현상금을 글자로만 보여 준다.
///
/// #825·#827의 연출이 이 위젯을 갈아 끼운다. 생성자는 그대로 두고, 교체 장면도 출동 카운팅이
/// 덮이기 전에 [onDone]을 불러야 한다. 판 테마가 역할을 먼저 드러내지 않게 누구에게나 검은 바탕이다.
class WantedRoundScene extends StatefulWidget {
  const WantedRoundScene({
    super.key,
    required this.round,
    required this.participants,
    required this.myParticipantId,
    required this.startedAt,
    required this.onDone,
  });

  /// 판 번호, 전체 판 수, 지난 판 결과, 새 수배범, 현상금
  final WantedRoundModel round;
  final List<({int participantId, String nickname})> participants;
  final int myParticipantId;

  /// 이번 판 시작 시각 (단말 시계 기준) — 장면은 여기서 [duration]이 지나면 끝난다
  final DateTime startedAt;
  final VoidCallback onDone;

  static const Duration duration = Duration(seconds: 4);

  @override
  State<WantedRoundScene> createState() => _WantedRoundSceneState();
}

class _WantedRoundSceneState extends State<WantedRoundScene> {
  late final Duration _left = widget.startedAt
      .add(WantedRoundScene.duration)
      .difference(clock.now());
  late final Timer _timer;

  @override
  void initState() {
    super.initState();
    // 이미 지났으면(늦은 접속·재접속) 남은 시간이 음수라 바로 닫힌다
    _timer = Timer(_left, () => widget.onDone());
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  /// 명단을 아직 못 받았거나 나간 사람이면 null — 그 줄은 띄우지 않는다
  String? _nameOf(int? participantId) {
    for (final p in widget.participants) {
      if (p.participantId == participantId) return p.nickname;
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    if (_left <= Duration.zero) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context);
    final round = widget.round;
    final previous = round.previousRound;
    final winner = _nameOf(previous?.winnerParticipantId);
    final wanted = _nameOf(round.wantedParticipantId);
    final result = switch (previous?.reason) {
      null => null,
      'CAUGHT' => winner == null ? null : l10n.wantedSceneCaught(winner),
      'ESCAPED' => l10n.wantedSceneSurvived,
      _ => l10n.wantedSceneCarried,
    };
    final wantedLine = round.wantedParticipantId == widget.myParticipantId
        ? l10n.wantedSceneYou
        : wanted == null
        ? null
        : l10n.wantedSceneOther(wanted);

    Widget line(String text, TextStyle style, Color color) => Text(
      text,
      textAlign: TextAlign.center,
      // 긴 닉네임은 두 줄이 된다 — 토큰의 줄 높이 1.0은 붙어 보인다
      style: style.copyWith(color: color, height: 1.4),
    );

    // ColoredBox가 터치를 받아 아래 지도·버튼으로 넘어가지 않는다
    return ColoredBox(
      color: AppColors.pureBlack,
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: AppSpacing.horizontal24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              line(
                l10n.wantedSceneRound(round.wantedRound, round.totalRounds),
                AppTextStyles.label_16,
                AppColors.black400,
              ),
              SizedBox(height: AppSpacing.vertical32),
              if (result != null) ...[
                line(result, AppTextStyles.subHeading_18, AppColors.black200),
                SizedBox(height: AppSpacing.vertical12),
              ],
              if (wantedLine != null)
                line(wantedLine, AppTextStyles.heading_24, AppColors.white),
              SizedBox(height: AppSpacing.vertical32),
              line(
                l10n.wantedSceneBounty(round.bounty),
                AppTextStyles.subHeading_18,
                AppColors.white,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
