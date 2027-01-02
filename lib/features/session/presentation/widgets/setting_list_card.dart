import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/constants/game_mode.dart';
import '../../../../core/constants/spacing_and_radius.dart';
import '../../../../core/constants/text_styles.dart';
import '../../../../core/i18n/role_names.dart';
import '../../../../core/widgets/cards/info_card.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/entities/session_settings.dart';
import '../../domain/entities/wanted_settings.dart';
import 'game_setting_values_editor.dart';
import 'wanted_settings_editor.dart';

/// 게임 설정 목록 카드
///
/// 참여 인원, 라운드 시간, 위치 공유 간격, 경찰 출동 시간 등
/// 게임 설정 정보를 표시합니다.
///
/// 사용 예시:
/// ```dart
/// SettingListCard(
///   settings: SessionSettings(
///     maxPlayers: 50,
///     roundTimeMinutes: 30,
///     locationShareMinutes: 5,
///     policeStartDelayMinutes: 5,
///   ),
/// )
/// ```
class SettingListCard extends StatelessWidget {
  const SettingListCard({
    super.key,
    required this.settings,
    this.onTap,
    this.onTapField,
    this.isDarkMode = false,
    required this.gameMode,
    this.wanted,
  });

  /// 게임 설정 정보
  final SessionSettings settings;

  /// 현상수배 설정. 있으면 분 단위 항목 대신 판 수·초 단위 시간을 보인다.
  final WantedSettings? wanted;

  /// 술래잡기면 항목 이름을 술래·도망자 말로 바꾼다.
  final GameMode gameMode;

  /// 설정 카드 탭 콜백 (호스트 전용 — 설정 수정 페이지 이동)
  final VoidCallback? onTap;

  /// 행 탭 콜백 (최종 확인 화면 — 해당 항목을 고치러 이동)
  final ValueChanged<GameSettingField>? onTapField;

  /// 다크 모드 여부 (도둑팀)
  final bool isDarkMode;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: InfoCard(
        title: wanted == null
            ? l10n.sectionTitleSettings
            : l10n.wantedSettingsTitle,
        titleStyle: AppTextStyles.label_16.copyWith(
          color: isDarkMode ? AppColors.white : AppColors.black,
        ),
        titleTrailing: onTap != null
            ? Transform.rotate(
                angle: math.pi,
                child: SvgPicture.asset(
                  AppIcons.previous,
                  width: 16.w,
                  height: 16.w,
                  colorFilter: ColorFilter.mode(
                    isDarkMode ? AppColors.black400 : AppColors.black300,
                    BlendMode.srcIn,
                  ),
                ),
              )
            : null,
        backgroundColor: isDarkMode ? AppColors.black900 : null,
        borderColor: isDarkMode ? AppColors.black800 : null,
        padding: EdgeInsets.symmetric(
          vertical: AppSpacing.vertical20,
          horizontal: AppSpacing.horizontal24,
        ),
        child: Column(
          children: [
            _SettingRow(
              label: l10n.labelParticipantCount,
              onTap: onTapField == null
                  ? null
                  : () => onTapField!(GameSettingField.participants),
              value: l10n.gameSettingMaxPlayers(settings.maxPlayers.toString()),
              isDarkMode: isDarkMode,
            ),
            if (wanted case final wanted?)
              for (final item in wantedItems(
                l10n,
                participants: settings.maxPlayers,
                settings: wanted,
              )) ...[
                SizedBox(height: AppSpacing.vertical12),
                _SettingRow(
                  label: item.label,
                  chip: WantedRecommendChip(
                    recommended: item.recommended,
                    isDarkMode: isDarkMode,
                  ),
                  value: item.summary,
                  isDarkMode: isDarkMode,
                ),
              ]
            else ...[
              if (settings.startZombieCount != null) ...[
                SizedBox(height: AppSpacing.vertical12),
                _SettingRow(
                  label: l10n.fieldStartZombieCount,
                  onTap: onTapField == null
                      ? null
                      : () => onTapField!(GameSettingField.startZombies),
                  value: l10n.gameSettingMaxPlayers(
                    settings.startZombieCount.toString(),
                  ),
                  isDarkMode: isDarkMode,
                ),
              ],
              SizedBox(height: AppSpacing.vertical12),
              _SettingRow(
                label: l10n.fieldRoundTimeLimit,
                onTap: onTapField == null
                    ? null
                    : () => onTapField!(GameSettingField.roundDuration),
                value: l10n.gameSettingRoundMinutes(settings.roundTimeMinutes),
                isDarkMode: isDarkMode,
              ),
              SizedBox(height: AppSpacing.vertical12),
              _SettingRow(
                label: byMode(
                  gameMode,
                  classic: l10n.fieldLocationShareInterval,
                  tag: l10n.fieldLocationShareIntervalTag,
                  zombie: l10n.fieldLocationShareIntervalZombie,
                ),
                onTap: onTapField == null
                    ? null
                    : () => onTapField!(GameSettingField.locationShare),
                value: l10n.gameSettingLocationShareMinutes(
                  settings.locationShareMinutes,
                ),
                isDarkMode: isDarkMode,
              ),
              SizedBox(height: AppSpacing.vertical12),
              _SettingRow(
                label: byMode(
                  gameMode,
                  classic: l10n.fieldPoliceDispatchTime,
                  tag: l10n.fieldPoliceDispatchTimeTag,
                  zombie: l10n.fieldPoliceDispatchTimeZombie,
                ),
                onTap: onTapField == null
                    ? null
                    : () => onTapField!(GameSettingField.policeWait),
                value: byMode(
                  gameMode,
                  classic: l10n.gameSettingPoliceStartDelay(
                    settings.policeStartDelayMinutes,
                  ),
                  tag: l10n.gameSettingPoliceStartDelayTag(
                    settings.policeStartDelayMinutes,
                  ),
                  zombie: l10n.gameSettingPoliceStartDelayZombie(
                    settings.policeStartDelayMinutes,
                  ),
                ),
                isDarkMode: isDarkMode,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// 설정 행 (내부 위젯)
class _SettingRow extends StatelessWidget {
  const _SettingRow({
    required this.label,
    required this.value,
    this.isDarkMode = false,
    this.onTap,
    this.chip,
  });

  final String label;

  /// 이름 옆에 붙는 표시 (현상수배의 추천 칩)
  final Widget? chip;
  final String value;
  final bool isDarkMode;

  /// 행 탭 콜백. 주어지면 값 옆에 이동 표시가 붙는다.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Wrap(
              spacing: AppSpacing.horizontal4,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text(
                  label,
                  style: AppTextStyles.paragraph_14_100.copyWith(
                    color: isDarkMode ? AppColors.black200 : AppColors.black800,
                  ),
                ),
                ?chip,
              ],
            ),
          ),
          Row(
            children: [
              Text(
                value,
                style: AppTextStyles.paragraph14Semibold.copyWith(
                  color: isDarkMode ? AppColors.white : AppColors.black,
                ),
              ),
              if (onTap != null) ...[
                SizedBox(width: AppSpacing.horizontal8),
                Transform.rotate(
                  angle: math.pi,
                  child: SvgPicture.asset(
                    AppIcons.previous,
                    width: 14.w,
                    height: 14.w,
                    colorFilter: ColorFilter.mode(
                      isDarkMode ? AppColors.black400 : AppColors.black300,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}
