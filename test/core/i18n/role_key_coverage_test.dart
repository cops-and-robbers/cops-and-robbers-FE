import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// 술래잡기에서 경찰·도둑·체포·수감 단어가 나오는 판 안 문구 키.
/// 서버 FCM(GameFcmWording TAG)이 "술래·도망자·잡힘"으로 보내므로 앱 문구도 같은 말이어야 한다.
/// 팀·역할 이름(gameTeam*/gameRole*Label)은 role_names.dart가 맡고,
/// 탈옥 전용 키(startRuleJailbreakReplay 등)는 술래잡기에서 안 나와 목록에서 뺀다.
const inGameRoleWordKeys = <String>[
  // 대기방·설정 (14)
  'dialogStartGamePoliceCount',
  'dialogStartGameRobberCount',
  'gameRulesCopGoalPrefix',
  'gameRulesRobberGoalPrefix',
  'gameRulesLocationShareLine1',
  'gameRulesLocationShareLine2',
  'gameRulesLocationShareLine3',
  'fieldLocationShareInterval',
  'fieldPoliceDispatchTime',
  'gameSettingPoliceStartDelay',
  'gameSettingPoliceStartPrefix',
  'gameSettingNoLocationShareWarning',
  'warnPoliceWaitMin',
  'shareInviteMessage',
  // 시작 연출 (14)
  'startTitlePolice',
  'startTitleRobber',
  'startWaitCountdownLabel',
  'startWaitPoliceTitle',
  'startWaitRobberTitle',
  'startMissionPoliceLabel',
  'startMissionRobberLabel',
  'startMissionPolice',
  'startRuleQrArrest',
  'startRuleRobberReveal',
  'startRuleQrCaught',
  'startRuleMyReveal',
  'startRuleWin',
  'startRuleTeamReveal',
  // 인게임 (13)
  'errorCannotArrestDuringWait',
  'qrScannerWantedRobberTitle',
  'errorAlreadyArrested',
  'gameLocationRevealCountdown',
  'gamePoliceStartCountdown',
  'gameQrDisplayMessage',
  'gameChatAllHint',
  'gameEventPoliceMove',
  'gameEventLocationReveal',
  'pingChatFoundRobber',
  'pingChatSuspectRobber',
  'pingChatFoundCops',
  'pingChatSuspectCops',
  // 잠금화면 (2)
  'lockScreenRemainingRobbers',
  'fieldRemainingRobbers',
  // 결과 (7)
  'gameOverReasonAllArrested',
  'gameOverReasonPoliceForfeited',
  'gameOverReasonRobberForfeited',
  'labelPoliceTeamMvp',
  'labelRobberTeamMvp',
  'mvpRevealPoliceSubtitle',
  'mvpRevealRobberSubtitle',
  // 서버 에러 (8)
  'errorCodeInvalidPoliceWaitTime',
  'errorCodeInvalidTeamComposition',
  'errorCodeNotRobberTeam',
  'errorCodeParticipantGameMismatch',
  'errorCodeOnlyPoliceCanArrest',
  'errorCodeOnlyRobberCanBeArrested',
  'errorCodeAlreadyArrested',
  'errorCodePoliceWaitingTime',
  // 무전 (3, main #697 병합분)
  'errorCodeOnlyPoliceCanUseRadio',
  'errorCodeRadioPoliceWaitingTime',
  'radioSpeakerFallback',
  // 체포·수감 문구 (12)
  'gameEventArrestNotice',
  'gameRulesCopGoalSuffix',
  'startTitlePoliceAccent',
  'labelArrestCount',
  'labelMyArrestCount',
  'labelTeamArrestShare',
  'statusJailed',
  'dialogArrestConfirmTitle',
  'errorEventArrestRequestFailed',
  'gameMenuArrest',
  'tutorialScanTitle',
  'tutorialCalloutArrest',
  // 이미 있는 키(Task 6): 잡힌 도망자 관전 오버레이 제목
  'gameArrestOverlayTitle',
];

/// 좀비 모드 화면에 뜨지 않아 좀비 문구가 없는 키.
const _notShownInZombie = {
  'gameChatAllHint',
  'pingChatFoundRobber',
  'pingChatSuspectRobber',
  'pingChatFoundCops',
  'pingChatSuspectCops',
  'statusJailed',
  'gameArrestOverlayTitle',
  'errorAlreadyArrested',
  'errorCodeAlreadyArrested',
  'errorCodeNotRobberTeam',
  'errorEventArrestRequestFailed',
};

/// `text`의 [open] 위치 괄호와 짝인 닫는 괄호까지의 인자들을 최상위 쉼표로 나눈다(주석·문자열 안은 건너뛴다).
List<String> _topLevelArgs(String text, int open) {
  final args = <String>[];
  final buf = StringBuffer();
  var depth = 0;
  String? quote;
  for (var i = open; i < text.length; i++) {
    final c = text[i];
    if (quote != null) {
      buf.write(c);
      if (c == '\\') {
        buf.write(text[++i]);
      } else if (c == quote) {
        quote = null;
      }
      continue;
    }
    if (c == '/' && i + 1 < text.length && text[i + 1] == '/') {
      while (i < text.length && text[i] != '\n') {
        i++;
      }
      continue;
    }
    if (c == "'" || c == '"') quote = c;
    if ('([{'.contains(c)) {
      depth++;
      if (depth == 1) continue;
    }
    if (')]}'.contains(c)) {
      depth--;
      if (depth == 0) break;
    }
    if (c == ',' && depth == 1) {
      args.add(buf.toString().trim());
      buf.clear();
      continue;
    }
    buf.write(c);
  }
  final last = buf.toString().trim();
  if (last.isNotEmpty) args.add(last);
  return args;
}

/// `lib/`의 `byMode(` 호출 중 `zombie:`에 `tag:`와 같은 식을 넘긴 곳(좀비 문구 대신 술래잡기 값을 쓴 곳)의 키.
List<String> _zombieFallsBackToTagKeys() {
  final keys = <String>[];
  final files = Directory('lib')
      .listSync(recursive: true)
      .whereType<File>()
      .where((f) => f.path.endsWith('.dart') && !f.path.contains('lib/l10n/'));
  for (final file in files) {
    final text = file.readAsStringSync();
    for (final m in RegExp(r'\bbyMode\(').allMatches(text)) {
      final named = <String, String>{};
      for (final arg in _topLevelArgs(text, m.end - 1)) {
        final colon = RegExp(r'^(\w+):\s*').firstMatch(arg);
        if (colon != null) {
          // 공백과 줄바꿈이 붙인 끝 쉼표(`of(\n context,\n)`)는 식의 차이가 아니다
          named[colon.group(1)!] = arg
              .substring(colon.end)
              .replaceAll(RegExp(r'\s'), '')
              .replaceAll(',)', ')');
        }
      }
      final tag = named['tag'];
      if (tag != null && tag == named['zombie']) {
        keys.add(
          '${file.path}: ${RegExp(r'(\w+)Tag\b').firstMatch(tag)?.group(1) ?? tag}',
        );
      }
    }
  }
  return keys;
}

Map<String, dynamic> _arb(String locale) =>
    jsonDecode(File('lib/l10n/app_$locale.arb').readAsStringSync())
        as Map<String, dynamic>;

void main() {
  test('every_in_game_role_key_has_tag_variant_in_all_locales', () {
    expect(inGameRoleWordKeys.length, 74);
    for (final locale in ['ko', 'en', 'ja', 'es']) {
      final arb = _arb(locale);
      final missing = [
        for (final key in inGameRoleWordKeys)
          if (!arb.containsKey('${key}Tag')) '${key}Tag',
      ];
      expect(missing, isEmpty, reason: '$locale ARB에 술래잡기 문구가 없다');
    }
  });

  test(
    'tag_wording_avoids_classic_role_words_when_server_pushes_tag_words',
    () {
      final ko = _arb('ko');
      final leaked = [
        for (final key in inGameRoleWordKeys)
          if (RegExp('경찰|도둑|체포|수감').hasMatch(ko['${key}Tag'] as String? ?? ''))
            key,
      ];
      expect(leaked, isEmpty);
    },
  );

  test(
    'tag_wording_avoids_classic_role_words_in_other_languages_when_seeker_hider_mode',
    () {
      final leaks = <String>[];
      for (final locale in ['en', 'ja', 'es']) {
        final arb = _arb(locale);
        final classicWords = switch (locale) {
          'en' => RegExp('cop|robber|police|arrest|jail', caseSensitive: false),
          'es' => RegExp('polic|ladr|cárcel|arrest', caseSensitive: false),
          _ => RegExp('警察|泥棒|逮捕|収監|逃げる人'),
        };
        for (final entry in arb.entries) {
          final value = entry.value;
          if (entry.key.endsWith('Tag') && value is String) {
            // 아이콘 표식(@icon_police)과 {policeNickname} 같은 자리표시자는 화면에 보이는 말이 아니라 뺀다
            final visible = value.replaceAll(RegExp(r'@icon_\w+|\{\w+\}'), '');
            if (classicWords.hasMatch(visible)) {
              leaks.add('$locale ${entry.key}');
            }
          }
        }
      }
      expect(leaks, isEmpty);
    },
  );

  test(
    'every_role_key_has_zombie_variant_in_all_locales_when_zombie_room_shows_it',
    () {
      final keys = inGameRoleWordKeys
          .where((k) => !_notShownInZombie.contains(k))
          .toList();
      expect(keys.length, 63);
      for (final locale in ['ko', 'en', 'ja', 'es']) {
        final arb = _arb(locale);
        expect(
          [
            for (final k in keys)
              if (!arb.containsKey('${k}Zombie')) '${k}Zombie',
          ],
          isEmpty,
          reason: '$locale ARB에 좀비 문구가 없다',
        );
      }
    },
  );

  // 좀비 방에도 뜨는 화면에 술래잡기 문구("술래가 움직이기 시작한 뒤…")를 넘기면 안 된다.
  // 술래잡기 값 대체는 좀비 모드에 없는 화면(관전·체포 실패·핑 채팅 등)만 허용한다.
  test(
    'zombie_tag_fallback_only_for_keys_not_shown_in_zombie_when_byMode_reuses_tag_value',
    () {
      final fallbacks = _zombieFallsBackToTagKeys();
      final notAllowed = [
        for (final f in fallbacks)
          if (!_notShownInZombie.contains(f.split(': ').last)) f,
      ];
      expect(notAllowed, isEmpty);
      // 양성 대조: 허용된 대체(핑 채팅 4·관전 2·체포 실패 3·서버 에러 2·채팅 1)를 실제로 다 찾는다
      expect(fallbacks.length, 12, reason: fallbacks.join('\n'));
    },
  );

  test('zombie_wording_avoids_other_modes_role_words_when_shown_in_korean', () {
    final ko = _arb('ko');
    final leaked = [
      for (final e in ko.entries)
        if (e.key.endsWith('Zombie') &&
            e.value is String &&
            RegExp('경찰|도둑|체포|수감|술래|도망자').hasMatch(e.value as String))
          e.key,
    ];
    expect(leaked, isEmpty);
  });
}
