import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/spacing_and_radius.dart';
import '../../../../core/constants/text_styles.dart';
import '../../../../core/widgets/buttons/app_button.dart';
import '../../../../core/widgets/cards/info_card.dart';
import '../../../../core/widgets/inputs/app_stepper.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../community/presentation/widgets/community_wheel_sheet.dart';
import '../../domain/entities/wanted_settings.dart';

/// 현상수배의 초 단위 시간 표기 (90 → 1분 30초)
String wantedDurationText(AppLocalizations l10n, int seconds) {
  final minutes = seconds ~/ 60;
  final rest = seconds % 60;
  if (minutes == 0) return l10n.wantedDurationSeconds(rest);
  if (rest == 0) return l10n.gameSettingRoundMinutes(minutes);
  return l10n.wantedDurationMinutesSeconds(minutes, rest);
}

/// 현상수배 설정 한 항목. 세부 설정 화면과 요약 카드가 같이 쓴다.
typedef WantedItem = ({
  String label,
  String hint,
  int value,

  /// 조절 화면에 보이는 값
  String text,

  /// 요약 카드에 보이는 값
  String summary,

  /// 추천에서 벗어났을 때의 추천값 문구. 추천 그대로면 null
  String? recommended,

  /// −/+ 한 번에 바뀌는 크기
  int step,

  /// 지금 조건에서 휠에 올릴 값
  List<int> options,

  /// 값의 표기
  String Function(int value) format,
  WantedSettings Function(int value) withValue,
});

/// 판 수·수배 시간·도망 시간·위치 공개 순서
List<WantedItem> wantedItems(
  AppLocalizations l10n, {
  required int participants,
  required WantedSettings settings,
}) {
  final recommended = WantedSettings.recommended(participants: participants);

  WantedItem item(
    String label,
    String hint,
    int Function(WantedSettings) read,
    WantedSettings Function(int) withValue, {
    bool isTime = true,
    String Function(String)? summary,
  }) {
    String format(int v) =>
        isTime ? wantedDurationText(l10n, v) : l10n.wantedSettingRoundsValue(v);
    final value = read(settings);
    // 지금 조건에서 고를 수 있는 추천값 — 2분 판의 위치 공개는 1분이 아니라 30초다
    final best = read(
      withValue(read(recommended)).fitted(participants: participants),
    );
    final text = format(value);
    return (
      label: label,
      hint: hint,
      value: value,
      text: text,
      summary: summary?.call(text) ?? text,
      recommended: value == best ? null : format(best),
      step: isTime ? 30 : 1,
      // 상한·하한을 따로 적지 않고, 맞춰도 그대로인 값만 남긴다.
      // 600은 가장 긴 수배 시간, 50은 가장 많은 인원이다
      options: [
        for (
          var v = isTime ? 30 : 1;
          v <= (isTime ? 600 : 50);
          v += isTime ? 30 : 1
        )
          if (read(withValue(v).fitted(participants: participants)) == v) v,
      ],
      format: format,
      withValue: withValue,
    );
  }

  return [
    item(
      l10n.wantedSettingRounds,
      l10n.wantedSettingRoundsHint,
      (s) => s.rounds,
      (v) => settings.copyWith(rounds: v),
      isTime: false,
    ),
    item(
      l10n.wantedSettingRoundTime,
      l10n.wantedSettingRoundTimeHint,
      (s) => s.roundSeconds,
      (v) => settings.copyWith(roundSeconds: v),
    ),
    item(
      l10n.wantedSettingHeadStart,
      l10n.wantedSettingHeadStartHint,
      (s) => s.headStartSeconds,
      (v) => settings.copyWith(headStartSeconds: v),
    ),
    item(
      l10n.wantedSettingRevealInterval,
      l10n.wantedSettingRevealHint,
      (s) => s.revealIntervalSeconds,
      (v) => settings.copyWith(revealIntervalSeconds: v),
      summary: l10n.wantedRevealEvery,
    ),
  ];
}

/// "추천" 칩. [recommended]가 있으면 지금 값이 추천과 달라 그 값을 알려 준다.
class WantedRecommendChip extends StatelessWidget {
  const WantedRecommendChip({
    super.key,
    this.recommended,
    this.isDarkMode = false,
  });

  final String? recommended;
  final bool isDarkMode;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final other = recommended;
    final (background, foreground) = other == null
        ? (
            isDarkMode ? AppColors.black800 : AppColors.blueVer2_50,
            isDarkMode ? AppColors.green : AppColors.blue,
          )
        : (
            isDarkMode ? AppColors.black800 : AppColors.black100,
            isDarkMode ? AppColors.black400 : AppColors.black600,
          );
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.horizontal8,
        vertical: AppSpacing.vertical4,
      ),
      decoration: BoxDecoration(
        color: background,
        borderRadius: AppRadius.pill,
      ),
      child: Text(
        other == null
            ? l10n.wantedSettingRecommended
            : l10n.wantedSettingRecommendedValue(other),
        style: AppTextStyles.tag_10.copyWith(color: foreground),
      ),
    );
  }
}

/// 현상수배 설정 조절 카드들 (#832)
///
/// 항목별 상한·하한은 따로 두지 않고 [WantedSettings.fitted]에 맡긴다. 한 칸
/// 움직여도 맞춘 값이 그대로면 그 버튼을 끈다. 따라서 [settings]는 [participants]에
/// 맞춰진 값이어야 한다.
class WantedSettingsEditor extends StatelessWidget {
  const WantedSettingsEditor({
    super.key,
    required this.participants,
    required this.settings,
    required this.onChanged,
    this.isDarkMode = false,
  });

  /// 현상수배는 4명부터 한다
  static const int minParticipants = 4;
  static const int maxParticipants = 50;

  final int participants;
  final WantedSettings settings;
  final void Function(int participants, WantedSettings settings) onChanged;
  final bool isDarkMode;

  /// 눌렀거나 골랐을 때 낼 값. 지금과 같으면 null — 버튼이 꺼진다.
  VoidCallback? _change(int people, WantedSettings next) {
    final count = people.clamp(minParticipants, maxParticipants);
    final fitted = next.fitted(participants: count);
    if (count == participants && fitted == settings) return null;
    return () => onChanged(count, fitted);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      children: [
        _StepCard(
          label: l10n.labelParticipantCount,
          hint: l10n.wantedSettingParticipantsHint,
          text: l10n.gameSettingMaxPlayers('$participants'),
          selected: participants,
          options: [for (var n = minParticipants; n <= maxParticipants; n++) n],
          format: (n) => l10n.gameSettingMaxPlayers('$n'),
          onPicked: (v) => _change(v, settings)?.call(),
          onMinus: _change(participants - 1, settings),
          onPlus: _change(participants + 1, settings),
          isDarkMode: isDarkMode,
        ),
        for (final item in wantedItems(
          l10n,
          participants: participants,
          settings: settings,
        )) ...[
          SizedBox(height: AppSpacing.vertical8),
          _StepCard(
            label: item.label,
            chip: WantedRecommendChip(
              recommended: item.recommended,
              isDarkMode: isDarkMode,
            ),
            hint: item.hint,
            text: item.text,
            selected: item.value,
            options: item.options,
            format: item.format,
            onPicked: (v) => _change(participants, item.withValue(v))?.call(),
            onMinus: _change(
              participants,
              item.withValue(item.value - item.step),
            ),
            onPlus: _change(
              participants,
              item.withValue(item.value + item.step),
            ),
            isDarkMode: isDarkMode,
          ),
        ],
        SizedBox(height: AppSpacing.vertical12),
        Text(
          l10n.wantedSettingPickHint,
          textAlign: TextAlign.center,
          style: AppTextStyles.tag_12.copyWith(
            color: isDarkMode ? AppColors.black400 : AppColors.black600,
          ),
        ),
      ],
    );
  }
}

/// 항목 하나 — 이름·설명과 −, 값, +. 값을 누르면 휠에서 고른다.
class _StepCard extends StatelessWidget {
  const _StepCard({
    required this.label,
    required this.hint,
    required this.text,
    required this.selected,
    required this.options,
    required this.format,
    required this.onPicked,
    required this.onMinus,
    required this.onPlus,
    required this.isDarkMode,
    this.chip,
  });

  final String label;
  final Widget? chip;
  final String hint;
  final String text;

  /// 휠이 처음 가리키는 값
  final int selected;
  final List<int> options;
  final String Function(int value) format;
  final ValueChanged<int> onPicked;
  final VoidCallback? onMinus;
  final VoidCallback? onPlus;
  final bool isDarkMode;

  Future<void> _pick(BuildContext context) async {
    final picked = await CommunityWheelSheet.show(
      context,
      title: label,
      values: options,
      selected: selected,
      label: format,
      isDarkMode: isDarkMode,
    );
    if (picked != null && context.mounted) onPicked(picked);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return InfoCard(
      backgroundColor: isDarkMode ? AppColors.black900 : null,
      borderColor: isDarkMode ? AppColors.black800 : null,
      // 시안: 글자 쪽은 넓게, 버튼 쪽은 좁게
      padding: EdgeInsets.fromLTRB(
        AppSpacing.horizontal20,
        AppSpacing.vertical16,
        AppSpacing.horizontal12,
        AppSpacing.vertical16,
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 긴 번역·큰 글자에서는 칩이 다음 줄로 내려간다
                Wrap(
                  spacing: AppSpacing.horizontal4,
                  runSpacing: AppSpacing.vertical4,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      label,
                      style: AppTextStyles.label_16.copyWith(
                        color: isDarkMode ? AppColors.white : AppColors.black,
                      ),
                    ),
                    ?chip,
                  ],
                ),
                SizedBox(height: AppSpacing.vertical8),
                Text(
                  hint,
                  style: AppTextStyles.tag_12.copyWith(
                    color: isDarkMode ? AppColors.black400 : AppColors.black600,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: AppSpacing.horizontal8),
          AppStepper(
            inCard: true,
            isDarkMode: isDarkMode,
            value: text,
            decreaseLabel: l10n.wantedSettingDecrease(label),
            increaseLabel: l10n.wantedSettingIncrease(label),
            onDecrease: onMinus,
            onIncrease: onPlus,
            onTapValue: () => _pick(context),
          ),
        ],
      ),
    );
  }
}

/// 세부 설정 화면 본문 — 조절 카드, 예상 시간, 저장
///
/// 고친 값은 여기에만 두고 저장을 눌러야 [onSave]로 나간다. 방 생성 흐름과
/// 대기방 설정 수정이 같이 쓴다.
class WantedSettingsForm extends StatefulWidget {
  const WantedSettingsForm({
    super.key,
    required this.participants,
    required this.settings,
    required this.onSave,
    this.isSaving = false,
    this.isDarkMode = false,
  });

  final int participants;
  final WantedSettings settings;
  final void Function(int participants, WantedSettings settings) onSave;
  final bool isSaving;
  final bool isDarkMode;

  @override
  State<WantedSettingsForm> createState() => _WantedSettingsFormState();
}

class _WantedSettingsFormState extends State<WantedSettingsForm> {
  late int _participants = widget.participants;
  late WantedSettings _settings = widget.settings;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isDark = widget.isDarkMode;
    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            padding: AppPadding.all20,
            child: WantedSettingsEditor(
              participants: _participants,
              settings: _settings,
              isDarkMode: isDark,
              onChanged: (participants, settings) => setState(() {
                _participants = participants;
                _settings = settings;
              }),
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: AppSpacing.horizontal24),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                l10n.wantedSettingTotal,
                style: AppTextStyles.paragraph_14_100.copyWith(
                  color: isDark ? AppColors.black200 : AppColors.black800,
                ),
              ),
              Text(
                l10n.wantedAboutMinutes(_settings.estimatedMinutes),
                style: AppTextStyles.heading_20.copyWith(
                  color: isDark ? AppColors.green : AppColors.blue,
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: AppPadding.all20,
          child: AppButton(
            text: widget.isSaving ? l10n.buttonSaving : l10n.buttonSave,
            onPressed: widget.isSaving
                ? null
                : () => widget.onSave(_participants, _settings),
            backgroundColor: isDark ? AppColors.green : null,
            foregroundColor: isDark ? AppColors.black : null,
            disabledBackgroundColor: isDark ? AppColors.black800 : null,
            disabledForegroundColor: isDark ? AppColors.green : null,
          ),
        ),
      ],
    );
  }
}
