import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/spacing_and_radius.dart';
import '../../../../core/constants/text_styles.dart';
import '../../../../core/widgets/buttons/app_button.dart';
import '../../../../core/widgets/cards/info_card.dart';
import '../../../../core/constants/character_assets.dart';
import '../../../../core/widgets/navigation/app_top_bar.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../game/domain/zone_warning_accumulator.dart';
import '../../domain/entities/wanted_settings.dart';
import '../widgets/wanted_settings_editor.dart';

/// 방 설정을 아직 모를 때 보여 주는 처음 인원
const _defaultParticipants = 10;

/// 현상수배의 게임 규칙 화면 — 규칙 정본은 노션 "게임 모드 정리"
///
/// 경찰과 도둑의 시작 장면·튜토리얼은 이 모드의 규칙이 아니라 대기방·게임 화면의
/// ⓘ가 모두 이 화면을 연다.
class WantedRulesPage extends StatelessWidget {
  const WantedRulesPage({
    super.key,
    this.settings,
    this.maxParticipants,
    this.radioEnabled = false,
    this.shrinkEnabled = false,
    this.isDarkMode = false,
  });

  /// 방 설정. 아직 못 읽었으면 null — 처음 값을 보여 준다
  final WantedSettings? settings;
  final int? maxParticipants;
  final bool radioEnabled;
  final bool shrinkEnabled;
  final bool isDarkMode;

  Color get _text => isDarkMode ? AppColors.white : AppColors.black;
  Color get _sub => isDarkMode ? AppColors.black400 : AppColors.black600;
  Color get _line => isDarkMode ? AppColors.black800 : AppColors.black100;
  Color get _accent => isDarkMode ? AppColors.green : AppColors.blueVer2Basic;

  // 역할 색 — 어두운 화면은 앱의 강조색(초록) 안에서 두 역할을 나눈다
  Color get _fugitive =>
      isDarkMode ? AppColors.green : AppColors.blueVer2Strong;
  Color get _sheriff =>
      isDarkMode ? AppColors.green800 : AppColors.blueVer2Basic;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      backgroundColor: isDarkMode ? AppColors.black : AppColors.white,
      appBar: AppTopBar(
        title: l10n.titleGameRules,
        isDarkMode: isDarkMode,
        onBack: () => Navigator.of(context).pop(),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: AppPadding.all20,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ..._roles(l10n),
              ..._flow(l10n),
              ..._score(l10n),
              ..._pick(l10n),
              ..._contact(l10n),
              ..._leave(l10n),
              ..._hostSettings(l10n),
              SizedBox(height: AppSpacing.vertical32),
              AppButton(
                text: l10n.wantedRulesConfirm,
                onPressed: () => Navigator.of(context).pop(),
                backgroundColor: isDarkMode ? AppColors.green : null,
                foregroundColor: isDarkMode ? AppColors.black : null,
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> _roles(AppLocalizations l10n) {
    Widget role({
      required String art,
      required String name,
      required String count,
      required String summary,
      required Color color,
    }) => Expanded(
      child: _card(
        // 카드 폭을 채워야 그림과 글이 가운데에 온다
        SizedBox(
          width: double.infinity,
          child: Column(
            children: [
              SvgPicture.asset(art, height: 80.w),
              SizedBox(height: AppSpacing.vertical12),
              Text(
                name,
                textAlign: TextAlign.center,
                style: AppTextStyles.subHeading_18.copyWith(color: _text),
              ),
              SizedBox(height: AppSpacing.vertical8),
              Text(
                count,
                textAlign: TextAlign.center,
                style: AppTextStyles.paragraph14Semibold.copyWith(color: color),
              ),
              SizedBox(height: AppSpacing.vertical16),
              Text(
                summary,
                textAlign: TextAlign.center,
                style: AppTextStyles.paragraph_14.copyWith(color: _sub),
              ),
            ],
          ),
        ),
      ),
    );

    return [
      _title(l10n.wantedRulesRolesTitle, first: true),
      IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            role(
              art: wantedFugitiveAssetPath,
              name: l10n.gameRoleWantedLabel,
              count: l10n.wantedRulesOne,
              summary: l10n.wantedRulesFugitiveSummary,
              color: _fugitive,
            ),
            SizedBox(width: AppSpacing.horizontal12),
            role(
              art: wantedSheriffAssetPath,
              name: l10n.gameRoleSheriffLabel,
              count: l10n.wantedRulesEveryoneElse,
              summary: l10n.wantedRulesSheriffSummary,
              color: _sheriff,
            ),
          ],
        ),
      ),
    ];
  }

  List<Widget> _flow(AppLocalizations l10n) {
    final steps = [
      (l10n.wantedRulesStep1Title, l10n.wantedRulesStep1Body),
      (l10n.wantedRulesStep2Title, l10n.wantedRulesStep2Body),
      (l10n.wantedRulesStep3Title, l10n.wantedRulesStep3Body),
      (l10n.wantedRulesStep4Title, l10n.wantedRulesStep4Body),
    ];
    return [
      _title(l10n.wantedRulesFlowTitle),
      _card(
        Column(
          children: [
            for (final (index, (title, body)) in steps.indexed) ...[
              if (index > 0) SizedBox(height: AppSpacing.vertical24),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: 12.r,
                    backgroundColor: isDarkMode
                        ? AppColors.black800
                        : AppColors.blueVer2_50,
                    child: Text(
                      '${index + 1}',
                      style: AppTextStyles.tag12Semibold.copyWith(
                        color: _accent,
                      ),
                    ),
                  ),
                  SizedBox(width: AppSpacing.horizontal12),
                  Expanded(child: _item(title, body)),
                ],
              ),
            ],
          ],
        ),
      ),
    ];
  }

  List<Widget> _score(AppLocalizations l10n) => [
    _title(l10n.wantedLobbyHowToWin, subtitle: l10n.wantedRulesScoreSubtitle),
    _card(
      _pairs([
        (l10n.wantedRulesBountyLabel, l10n.wantedRulesBountyValue, false),
        (l10n.wantedRulesTieLabel, l10n.wantedRulesTieValue, false),
        if (shrinkEnabled)
          (l10n.wantedRulesZoneLabel, l10n.wantedRulesZoneValue, false),
      ]),
    ),
    if (shrinkEnabled) _note(l10n.wantedRulesZoneNote),
  ];

  List<Widget> _pick(AppLocalizations l10n) => [
    _title(l10n.wantedRulesPickTitle, subtitle: l10n.wantedRulesPickSubtitle),
    _card(
      _pairs([
        (l10n.wantedRulesFirstLabel, l10n.wantedRulesFirstValue, false),
        (l10n.wantedRulesNextLabel, l10n.wantedRulesNextValue, true),
        (l10n.wantedRulesSkipLabel, l10n.wantedRulesSkipValue, false),
      ]),
    ),
    _note(l10n.wantedRulesPickNote),
  ];

  List<Widget> _contact(AppLocalizations l10n) {
    final head = AppTextStyles.paragraph14Semibold.copyWith(color: _sub);
    final label = AppTextStyles.paragraph_14.copyWith(color: _sub);
    Widget cell(String text, TextStyle style, {bool isLabel = false}) =>
        Padding(
          padding: EdgeInsets.symmetric(vertical: AppSpacing.vertical8),
          child: Text(
            text,
            textAlign: isLabel ? TextAlign.start : TextAlign.center,
            style: style,
          ),
        );
    TableRow row(String name, String fugitive, String sheriff) {
      TextStyle value(String text) => AppTextStyles.paragraph14Semibold
          .copyWith(color: text == l10n.wantedRulesAlways ? _accent : _text);
      return TableRow(
        children: [
          cell(name, label, isLabel: true),
          cell(fugitive, value(fugitive)),
          cell(sheriff, value(sheriff)),
        ],
      );
    }

    return [
      _title(
        l10n.wantedRulesContactTitle,
        subtitle: l10n.wantedRulesContactSubtitle,
      ),
      _card(
        Table(
          columnWidths: const {0: FlexColumnWidth(1.3)},
          defaultVerticalAlignment: TableCellVerticalAlignment.middle,
          children: [
            TableRow(
              decoration: BoxDecoration(
                border: Border(bottom: BorderSide(color: _line)),
              ),
              children: [
                cell('', head),
                cell(l10n.gameRoleWantedLabel, head),
                cell(l10n.gameRoleSheriffLabel, head),
              ],
            ),
            row(
              l10n.wantedRulesOpponent,
              l10n.wantedRulesOnReveal,
              l10n.wantedRulesOnReveal,
            ),
            row(l10n.wantedRulesSheriffLocations, '–', l10n.wantedRulesAlways),
            row(
              l10n.wantedRulesChat,
              l10n.wantedRulesNotAllowed,
              l10n.wantedRulesAlways,
            ),
            row(
              l10n.radioPttLabel,
              l10n.wantedRulesNotAllowed,
              radioEnabled ? l10n.wantedRulesAlways : l10n.wantedRulesOff,
            ),
          ],
        ),
      ),
    ];
  }

  List<Widget> _leave(AppLocalizations l10n) {
    Widget group(String who, Color color, List<(String, String)> items) =>
        _card(
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: AppSpacing.horizontal12,
                  vertical: AppSpacing.vertical8,
                ),
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: AppRadius.xxlarge,
                ),
                child: Text(
                  who,
                  style: AppTextStyles.tag12Semibold.copyWith(
                    // 밝은 초록 위의 흰 글씨는 안 읽힌다
                    color: isDarkMode && color != AppColors.black600
                        ? AppColors.black
                        : AppColors.white,
                  ),
                ),
              ),
              SizedBox(height: AppSpacing.vertical16),
              for (final (index, (title, body)) in items.indexed) ...[
                if (index > 0)
                  Divider(color: _line, height: AppSpacing.vertical32),
                _item(title, body),
              ],
            ],
          ),
        );

    return [
      _title(l10n.wantedRulesLeaveTitle),
      group(l10n.gameRoleWantedLabel, _fugitive, [
        (l10n.wantedRulesLeaveGame, l10n.wantedRulesFugitiveLeaveBody),
        (l10n.wantedRulesDisconnect, l10n.wantedRulesFugitiveDisconnectBody),
        (
          l10n.wantedRulesOutOfZone,
          l10n.wantedRulesFugitiveZoneBody(
            wantedDurationText(l10n, kZoneWarnSeconds),
            wantedDurationText(l10n, kZoneWarnSeconds * kZoneWarnMax),
          ),
        ),
        (l10n.wantedRulesMissReveal, l10n.wantedRulesMissRevealBody),
        (l10n.wantedRulesLastRound, l10n.wantedRulesLastRoundBody),
      ]),
      SizedBox(height: AppSpacing.vertical16),
      group(l10n.gameRoleSheriffLabel, _sheriff, [
        (l10n.wantedRulesLeaveGame, l10n.wantedRulesSheriffLeaveBody),
        (l10n.wantedRulesDisconnect, l10n.wantedRulesSheriffDisconnectBody),
      ]),
      SizedBox(height: AppSpacing.vertical16),
      group(l10n.wantedRulesEveryone, AppColors.black600, [
        (l10n.wantedRulesHostLeaveTitle, l10n.wantedRulesHostLeaveBody),
        (l10n.wantedRulesTwoLeftTitle, l10n.wantedRulesTwoLeftBody),
      ]),
    ];
  }

  List<Widget> _hostSettings(AppLocalizations l10n) {
    final room = settings;
    final people = maxParticipants ?? _defaultParticipants;
    final values =
        room ?? WantedSettings.recommended(participants: _defaultParticipants);
    String onOff(bool on) => on ? l10n.wantedRulesOn : l10n.wantedRulesOff;

    final rows = [
      (
        l10n.labelParticipantCount,
        l10n.wantedRulesRangePeople,
        l10n.communityHeadcountValue(people),
      ),
      (
        l10n.wantedSettingRounds,
        l10n.wantedRulesRangeRounds,
        l10n.wantedSettingRoundsValue(values.rounds),
      ),
      (
        l10n.wantedSettingRoundTime,
        l10n.wantedRulesRangeRoundTime,
        wantedDurationText(l10n, values.roundSeconds),
      ),
      (
        l10n.wantedSettingHeadStart,
        l10n.wantedRulesRangeHeadStart,
        wantedDurationText(l10n, values.headStartSeconds),
      ),
      (
        l10n.wantedSettingRevealInterval,
        l10n.wantedRulesRangeReveal,
        l10n.wantedRevealEvery(
          wantedDurationText(l10n, values.revealIntervalSeconds),
        ),
      ),
      // 방의 구역은 지도에서 보인다 — 처음 값을 설명할 때만 싣는다
      if (room == null)
        (
          l10n.wantedRulesRadiusLabel,
          l10n.wantedRulesRangeRadius,
          '${WantedSettings.defaultRadiusInMeters.round()}m',
        ),
      (l10n.radioPttLabel, null, onOff(radioEnabled)),
      (l10n.shrinkTitle, l10n.wantedRulesRangeShrink, onOff(shrinkEnabled)),
    ];

    return [
      _title(
        l10n.wantedRulesHostTitle,
        subtitle: room == null
            ? l10n.wantedRulesHostSubtitleDefault
            : l10n.wantedRulesHostSubtitleRoom,
      ),
      _card(
        Column(
          children: [
            for (final (index, (label, range, value)) in rows.indexed) ...[
              if (index > 0) SizedBox(height: AppSpacing.vertical16),
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          label,
                          style: AppTextStyles.paragraph_14.copyWith(
                            color: _text,
                          ),
                        ),
                        if (range != null)
                          Text(
                            range,
                            style: AppTextStyles.tag_12.copyWith(
                              color: _sub,
                              height: 1.6,
                            ),
                          ),
                      ],
                    ),
                  ),
                  SizedBox(width: AppSpacing.horizontal12),
                  Text(
                    value,
                    style: AppTextStyles.label_16.copyWith(color: _text),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
      _note(l10n.wantedRulesNoteFirstHeadStart),
      _note(l10n.wantedRulesNoteRounds),
      _note(l10n.wantedRulesNoteTotal),
    ];
  }

  Widget _title(String title, {String? subtitle, bool first = false}) =>
      Padding(
        padding: EdgeInsets.only(
          top: first ? 0 : AppSpacing.vertical32,
          bottom: AppSpacing.vertical16,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: AppTextStyles.heading_20.copyWith(
                color: _text,
                height: 1.3,
              ),
            ),
            if (subtitle != null) ...[
              SizedBox(height: AppSpacing.vertical8),
              Text(
                subtitle,
                style: AppTextStyles.paragraph_14.copyWith(color: _sub),
              ),
            ],
          ],
        ),
      );

  Widget _card(Widget child) => InfoCard(
    backgroundColor: isDarkMode ? AppColors.black900 : null,
    borderColor: _line,
    borderRadius: AppRadius.xlarge,
    padding: AppPadding.all20,
    child: child,
  );

  Widget _note(String text) => Padding(
    padding: EdgeInsets.only(top: AppSpacing.vertical12),
    child: Text(text, style: AppTextStyles.paragraph_14.copyWith(color: _sub)),
  );

  /// 왼쪽 이름, 오른쪽 값. 셋째 값이 참이면 값을 강조색으로 쓴다
  Widget _pairs(List<(String, String, bool)> rows) => Column(
    children: [
      for (final (index, (label, value, highlight)) in rows.indexed) ...[
        if (index > 0) SizedBox(height: AppSpacing.vertical16),
        Row(
          children: [
            Expanded(
              flex: 2,
              child: Text(
                label,
                style: AppTextStyles.paragraph_14.copyWith(color: _sub),
              ),
            ),
            SizedBox(width: AppSpacing.horizontal12),
            Expanded(
              flex: 3,
              child: Text(
                value,
                textAlign: TextAlign.end,
                style: AppTextStyles.paragraph14Semibold.copyWith(
                  color: highlight ? _accent : _text,
                ),
              ),
            ),
          ],
        ),
      ],
    ],
  );

  /// 제목 한 줄과 설명. 설명에서 `*`로 감싼 부분은 강조색이다
  Widget _item(String title, String body) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(title, style: AppTextStyles.label_16.copyWith(color: _text)),
      SizedBox(height: AppSpacing.vertical8),
      Text.rich(
        TextSpan(
          children: [
            for (final (index, part) in body.split('*').indexed)
              TextSpan(
                text: part,
                style: index.isOdd ? TextStyle(color: _accent) : null,
              ),
          ],
        ),
        style: AppTextStyles.paragraph_14.copyWith(color: _sub),
      ),
    ],
  );
}
