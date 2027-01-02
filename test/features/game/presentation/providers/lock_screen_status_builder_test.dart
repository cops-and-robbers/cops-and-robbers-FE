import 'dart:ui';

import 'package:cops_and_robbers/core/constants/game_mode.dart';
import 'package:cops_and_robbers/core/services/background/lock_screen_status.dart';
import 'package:cops_and_robbers/features/game/presentation/providers/lock_screen_status_builder.dart';
import 'package:cops_and_robbers/l10n/app_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';

void main() {
  setUpAll(() => initializeDateFormatting());

  final l10n = lookupAppLocalizations(const Locale('ko'));
  final start = DateTime(2026, 9, 30, 10);

  LockScreenStatus build({
    int? interval = 3,
    int? alive = 3,
    int? total = 5,
    bool isEventGame = false,
    bool isRobberTeam = false,
    GameMode gameMode = GameMode.copsAndRobbers,
  }) => buildLockScreenStatus(
    start: start,
    roundLength: const Duration(minutes: 30),
    chaserWait: const Duration(minutes: 5),
    interval: interval == null ? null : Duration(minutes: interval),
    now: DateTime(2026, 9, 30, 10, 12),
    aliveRobbers: alive,
    totalRobbers: total,
    isEventGame: isEventGame,
    isRobberTeam: isRobberTeam,
    gameMode: gameMode,
    l10n: l10n,
  );

  LockScreenStatus expected({
    DateTime? nextRevealAt,
    int? alive,
    int? total,
    String? robbersText,
    String? revealText,
    bool isRobberTeam = false,
    String teamLabel = '경찰',
    String characterKey = 'police',
    bool isDark = false,
    int accentArgb = 0xFF0088FF,
  }) => LockScreenStatus(
    startAt: DateTime(2026, 9, 30, 10),
    endAt: DateTime(2026, 9, 30, 10, 30),
    nextRevealAt: nextRevealAt,
    aliveRobbers: alive,
    totalRobbers: total,
    title: l10n.appTitle,
    robbersText: robbersText,
    revealText: revealText,
    remainingTimeLabel: '남은 시간',
    remainingRobbersLabel: '남은 도둑',
    locationRevealLabel: '위치 공개',
    gameOverLabel: '게임 종료',
    isRobberTeam: isRobberTeam,
    teamLabel: teamLabel,
    localeCode: 'ko',
    characterKey: characterKey,
    isDark: isDark,
    accentArgb: accentArgb,
  );

  test('status_shows_robbers_and_reveal_when_normal_game_midway', () {
    expect(
      build(),
      expected(
        nextRevealAt: DateTime(2026, 9, 30, 10, 14),
        alive: 3,
        total: 5,
        robbersText: '남은 도둑 3/5',
        revealText: '10:14 위치 공개',
      ),
    );
  });

  test('status_hides_robbers_when_event_game', () {
    // 이벤트 모드는 체포돼도 도둑이 ALIVE로 남아 수가 의미 없다.
    expect(
      build(isEventGame: true),
      expected(
        nextRevealAt: DateTime(2026, 9, 30, 10, 14),
        revealText: '10:14 위치 공개',
      ),
    );
  });

  test('status_hides_robbers_when_count_unknown', () {
    expect(
      build(alive: null, total: null),
      expected(
        nextRevealAt: DateTime(2026, 9, 30, 10, 14),
        revealText: '10:14 위치 공개',
      ),
    );
  });

  test('status_hides_reveal_when_interval_is_zero', () {
    expect(
      build(interval: 0),
      expected(alive: 3, total: 5, robbersText: '남은 도둑 3/5'),
    );
  });

  test('status_uses_robber_theme_when_my_team_is_robber', () {
    // 잠금 화면 카드가 팀 테마(도둑=어두운 테마·도둑 캐릭터)로 그려지도록 팀을 넘긴다.
    expect(
      build(isRobberTeam: true),
      expected(
        nextRevealAt: DateTime(2026, 9, 30, 10, 14),
        alive: 3,
        total: 5,
        robbersText: '남은 도둑 3/5',
        revealText: '10:14 위치 공개',
        isRobberTeam: true,
        teamLabel: '도둑',
        characterKey: 'robber',
        isDark: true,
        accentArgb: 0xFF38F55B,
      ),
    );
  });

  test('status_counts_the_fugitive_when_room_is_wanted', () {
    final status = build(alive: 1, total: 1, gameMode: GameMode.wanted);
    expect(status.robbersText, '남은 수배범 1/1');
    expect(status.remainingRobbersLabel, '남은 수배범');
  });

  group('구역 축소 (#668)', () {
    test('shrink_on_game_shows_next_shrink_time_on_lock_screen', () {
      final status = buildLockScreenStatus(
        start: start,
        roundLength: const Duration(minutes: 30),
        chaserWait: const Duration(minutes: 5),
        interval: const Duration(minutes: 3),
        now: DateTime(2026, 9, 30, 10, 12),
        aliveRobbers: 3,
        totalRobbers: 5,
        isEventGame: false,
        isRobberTeam: false,
        gameMode: GameMode.copsAndRobbers,
        nextShrinkAt: DateTime(2026, 9, 30, 10, 15),
        l10n: l10n,
      );
      expect(status.nextShrinkAt, DateTime(2026, 9, 30, 10, 15));
      expect(status.shrinkLabel, l10n.lockScreenShrink);
      expect(status.shrinkText, l10n.lockScreenShrinkAt('10:15'));
      expect(
        status.toMap()['nextShrinkAtMs'],
        DateTime(2026, 9, 30, 10, 15).millisecondsSinceEpoch,
      );
    });

    test('shrink_off_game_sends_no_shrink_fields', () {
      final status = build();
      expect(status.nextShrinkAt, isNull);
      expect(status.shrinkText, isNull);
    });
  });

  // 10명 방(시작 좀비 2명)에서 생존자 8명 중 1명이 감염됐다.
  // 감염자는 생존자 명단에서 빠지므로 컨트롤러가 넘기는 값은 늘 alive == total이다.
  test(
    'lock_screen_shows_survivors_left_without_total_when_room_is_zombie_mode',
    () {
      final status = build(gameMode: GameMode.zombie, alive: 7, total: 7);
      expect(
        (status.robbersText, status.aliveRobbers, status.totalRobbers),
        ('남은 생존자 7명', 7, null),
      );
    },
  );

  // 영어로 설정한 사용자의 잠금 화면에서 "Remaining Ro...", "Locatio..." 로 잘리던 상황.
  // 카드는 캐릭터 옆 좁은 한 줄이라 게임 화면보다 짧은 라벨을 쓴다.
  test('lock_screen_uses_short_row_labels_when_app_language_is_english_or_japanese', () {
    String labels(String language, GameMode mode) {
      final status = buildLockScreenStatus(
        start: start,
        roundLength: const Duration(minutes: 30),
        chaserWait: const Duration(minutes: 5),
        interval: const Duration(minutes: 3),
        now: DateTime(2026, 9, 30, 10, 12),
        aliveRobbers: 10,
        totalRobbers: 12,
        isEventGame: false,
        isRobberTeam: false,
        gameMode: mode,
        l10n: lookupAppLocalizations(Locale(language)),
      );
      return '${status.remainingRobbersLabel} / ${status.locationRevealLabel}';
    }

    const modes = [
      GameMode.copsAndRobbers,
      GameMode.hideAndSeek,
      GameMode.zombie,
    ];
    expect(
      [for (final mode in modes) labels('en', mode)],
      ['Robbers / Reveal', 'Hiders / Reveal', 'Survivors / Reveal'],
    );
    expect(
      [for (final mode in modes) labels('ja', mode)],
      ['泥棒 / 位置公開', '隠れる人 / 位置公開', '生存者 / 位置公開'],
    );
  });

  group('모드별 카드 테마 (#757)', () {
    ({String label, String character, bool dark, int accent}) theme(
      GameMode mode, {
      required bool isRobberTeam,
    }) {
      final s = build(gameMode: mode, isRobberTeam: isRobberTeam);
      return (
        label: s.teamLabel,
        character: s.characterKey,
        dark: s.isDark,
        accent: s.accentArgb,
      );
    }

    // 좀비 방에서 시작 좀비로 뽑힌 사람: 앱 게임 화면처럼 어두운 판에 좀비 색.
    test(
      'zombie_player_gets_dark_card_with_zombie_art_when_room_is_zombie_mode',
      () {
        expect(theme(GameMode.zombie, isRobberTeam: false), (
          label: '좀비',
          character: 'zombie',
          dark: true,
          accent: 0xFF73C9A6,
        ));
      },
    );

    // 같은 방의 생존자: 밝은 판에 파랑. 감염되면 팀이 바뀌어 위 카드로 넘어간다.
    test(
      'survivor_gets_light_card_with_survivor_art_when_room_is_zombie_mode',
      () {
        expect(theme(GameMode.zombie, isRobberTeam: true), (
          label: '생존자',
          character: 'survivor',
          dark: false,
          accent: 0xFF0088FF,
        ));
      },
    );

    // 술래잡기는 앱에서도 경찰·도둑 그림과 테마를 쓴다.
    test('hider_keeps_robber_art_and_dark_card_when_room_is_hide_and_seek', () {
      expect(theme(GameMode.hideAndSeek, isRobberTeam: true), (
        label: '도망자',
        character: 'robber',
        dark: true,
        accent: 0xFF38F55B,
      ));
    });

    test('theme_values_reach_native_channel_when_survivor_gets_infected', () {
      final map = build(gameMode: GameMode.zombie, isRobberTeam: false).toMap();
      expect(
        (map['characterKey'], map['isDark'], map['accentArgb']),
        ('zombie', true, 0xFF73C9A6),
      );
    });
  });
}
