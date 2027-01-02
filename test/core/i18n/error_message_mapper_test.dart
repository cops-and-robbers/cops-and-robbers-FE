import 'dart:convert';
import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:cops_and_robbers/core/constants/game_mode.dart';
import 'package:cops_and_robbers/l10n/app_localizations.dart';
import 'package:cops_and_robbers/core/errors/app_exception.dart';
import 'package:cops_and_robbers/core/i18n/error_message_mapper.dart';

void main() {
  // lookupAppLocalizations은 WidgetsFlutterBinding 없이도 동기적으로 동작한다.
  final l10n = lookupAppLocalizations(const Locale('ko'));

  group('errorByCode', () {
    // 서버 #294의 현상수배 설정·시작 거절 — 일반 오류 문구로 떨어지면 무엇을 고칠지 모른다
    test('explains_wanted_setting_errors_when_server_rejects_room', () {
      final l10n = lookupAppLocalizations(const Locale('ko'));

      expect(
        [
          'INVALID_WANTED_TIME_UNIT',
          'INVALID_WANTED_HEAD_START_TIME',
          'INVALID_WANTED_REVEAL_INTERVAL',
          'WANTED_PLAY_TIME_EXCEEDED',
          'WANTED_MAX_PARTICIPANTS_TOO_SMALL',
          'NOT_ENOUGH_WANTED_PARTICIPANTS',
        ].map(l10n.errorByCode),
        [
          l10n.errorCodeInvalidWantedTimeUnit,
          l10n.errorCodeInvalidWantedHeadStartTime,
          l10n.errorCodeInvalidWantedRevealInterval,
          l10n.errorCodeWantedPlayTimeExceeded,
          l10n.errorCodeWantedMaxParticipantsTooSmall,
          l10n.errorCodeNotEnoughWantedParticipants,
        ],
      );
    });

    test('returns_invite_code_message_when_code_is_invalid_invite_code', () {
      expect(
        l10n.errorByCode('INVALID_INVITE_CODE'),
        l10n.errorCodeInvalidInviteCode,
      );
    });

    // 무전 토큰 발급 거절 (BE PR #239) — 공통 "잠시 후 다시 시도"로 떨어지면 안 된다.
    // 대기 시간 중에는 다시 눌러도 안 되고, 출동한 뒤에 된다는 걸 알려야 한다.
    test(
      'tells_police_to_wait_for_dispatch_when_radio_requested_during_wait',
      () {
        expect(
          l10n.errorByCode('RADIO_POLICE_WAITING_TIME'),
          l10n.errorCodeRadioPoliceWaitingTime,
        );
      },
    );

    test('says_radio_is_police_only_when_robber_requests_token', () {
      expect(
        l10n.errorByCode('ONLY_POLICE_CAN_USE_RADIO'),
        l10n.errorCodeOnlyPoliceCanUseRadio,
      );
    });

    test('says_no_radio_in_event_game_when_event_police_requests_token', () {
      expect(
        l10n.errorByCode('RADIO_NOT_ALLOWED_IN_EVENT_GAME'),
        l10n.errorCodeRadioNotAllowedInEventGame,
      );
    });

    // 방장이 무전을 끈 방에서 토큰을 요청했다 (BE PR #261)
    test(
      'says_radio_is_off_in_this_room_when_token_refused_for_radio_off_room',
      () {
        expect(
          l10n.errorByCode('RADIO_DISABLED_IN_GAME'),
          l10n.errorCodeRadioDisabledInGame,
        );
      },
    );

    // 무전 서버 과부하로 새 입장이 거절됐다 (BE PR #253) — "잠시 후 다시 시도"가 아니라
    // 사람이 몰렸고 풀리면 저절로 붙는다는 걸 알려야 한다.
    test('says_radio_is_crowded_and_will_connect_by_itself_when_radio_server_is_busy', () {
      expect(
        l10n.errorByCode('RADIO_SERVER_BUSY'),
        l10n.errorCodeRadioServerBusy,
      );
      expect(
        l10n.errorCodeRadioServerBusy,
        '지금 무전 사용자가 많아요\n혼잡이 풀리면 자동으로 연결돼요',
      );
    });

    test('returns_pick_another_spot_when_code_is_address_not_found', () {
      // 그 좌표에 주소·국가가 없어 서버가 글 생성을 거절한 경우다. 공통 폴백
      // "잠시 후 다시 시도"는 틀린 안내다 — 같은 핀으로는 몇 번을 해도 실패한다.
      expect(
        l10n.errorByCode('ADDRESS_NOT_FOUND'),
        l10n.errorCodeAddressNotFound,
      );
    });

    test('returns_common_retry_when_code_is_unmapped', () {
      expect(
        l10n.errorByCode('SOME_FUTURE_UNKNOWN_CODE'),
        l10n.errorTemporaryRetry,
      );
    });
  });

  group('errorByKey', () {
    test('returns_common_retry_message_for_errorTemporaryRetry_key', () {
      expect(l10n.errorByKey('errorTemporaryRetry'), l10n.errorTemporaryRetry);
    });

    test('resolves_every_message_key_the_community_repository_sets', () {
      // `CommunityRepositoryImpl`이 세우는 messageKey들. switch에서 빠지면
      // errorByException이 조용히 fallback(하드코딩 한국어 message)으로 떨어져,
      // en/ja 사용자에게 한국어가 그대로 노출된다 — 이 파일 스스로 경고하는
      // 실패 방식이라 폴백이 나오면 곧 결함이다.
      const keys = [
        'errorCommunityPostsLoadGeneric',
        'errorCommunityAddressLoadGeneric',
        'errorCommunityPostCreateGeneric',
        'errorCommunityPostUpdateGeneric',
        'errorCommunityPostDeleteGeneric',
        'errorCommunityPostStatusGeneric',
        'errorCommunityCommentsLoadGeneric',
        'errorCommunityCommentCreateGeneric',
        'errorCommunityCommentDeleteGeneric',
        'errorCommunityReactionGeneric',
        'errorCommunityScrapsLoadGeneric',
      ];

      for (final key in keys) {
        expect(
          l10n.errorByKey(key, fallback: '<폴백>'),
          isNot('<폴백>'),
          reason: '$key가 error_message_mapper의 switch에 없다',
        );
      }
    });
  });

  group('shouldUseBackendErrorCode', () {
    test('true_for_server_errorcode_with_common_messageKey', () {
      const e = ValidationException(
        message: 'bad request',
        messageKey: 'errorTemporaryRetry',
        code: 'GAME_FULL',
      );
      expect(l10n.shouldUseBackendErrorCode(e), isTrue);
    });

    test('false_for_firebase_provider_code', () {
      // Firebase provider code는 소문자+하이픈 포맷 — 정규식 불일치로 제외됨
      const e = AuthException(
        message: 'invalid credential',
        messageKey: 'errorAuthInvalidCredential',
        code: 'invalid-credential',
      );
      expect(l10n.shouldUseBackendErrorCode(e), isFalse);
    });

    test('false_for_lowercase_code', () {
      const e = NetworkException(
        message: 'timeout',
        messageKey: 'errorNetworkTimeout',
        code: 'timeout',
      );
      // 'timeout'은 소문자이므로 백엔드 errorCode 포맷 정규식 불일치
      expect(l10n.shouldUseBackendErrorCode(e), isFalse);
    });

    test('false_when_code_is_null', () {
      // code 미지정 → null. 정규식 평가 이전 null/empty 가드(54행)에서 false
      const e = NetworkException(
        message: 'timeout',
        messageKey: 'errorNetworkTimeout',
      );
      expect(l10n.shouldUseBackendErrorCode(e), isFalse);
    });
  });

  group('errorByException', () {
    test('uses_errorByCode_when_backend_errorcode', () {
      const e = ValidationException(
        message: 'bad request',
        messageKey: 'errorTemporaryRetry',
        code: 'GAME_FULL',
      );
      expect(l10n.errorByException(e), l10n.errorCodeGameFull);
    });

    test('preserves_messageKey_path_for_firebase_code', () {
      const e = AuthException(
        message: 'invalid credential',
        messageKey: 'errorAuthInvalidCredential',
        code: 'invalid-credential',
      );
      expect(l10n.errorByException(e), l10n.errorAuthInvalidCredential);
    });

    test('uses_messageKey_for_lowercase_code', () {
      const e = NetworkException(
        message: 'timeout',
        messageKey: 'errorNetworkTimeout',
        code: 'timeout',
      );
      expect(l10n.errorByException(e), l10n.errorNetworkTimeout);
    });

    test('uses_messageKey_when_code_is_null', () {
      // code 미지정 → null. backend errorCode 경로 제외, messageKey 경로 사용
      const e = NetworkException(
        message: 'timeout',
        messageKey: 'errorNetworkTimeout',
      );
      expect(l10n.errorByException(e), l10n.errorNetworkTimeout);
    });
  });

  // docs/api-docs.json이 정본이다(CLAUDE.md). 백엔드가 새 errorCode를 내면
  // 매핑 누락은 조용히 "일시적인 오류" 폴백으로 떨어져 사용자에게 틀린 안내를
  // 준다 — INVALID_MEETING_DATE가 그랬다. 그 재발을 여기서 막는다.
  group('api-docs errorCode coverage', () {
    test('every_documented_error_code_has_a_specific_message', () {
      final spec = jsonDecode(
        File('docs/api-docs.json').readAsStringSync(),
      ) as Map<String, dynamic>;

      final codes = <String>{};
      for (final path in (spec['paths'] as Map).values) {
        for (final op in (path as Map).values) {
          if (op is! Map) continue;
          for (final res in ((op['responses'] as Map?) ?? {}).values) {
            for (final content
                in (((res as Map)['content'] as Map?) ?? {}).values) {
              for (final ex
                  in (((content as Map)['examples'] as Map?) ?? {}).values) {
                final code = ((ex as Map)['value'] as Map?)?['errorCode'];
                if (code is String) codes.add(code);
              }
            }
          }
        }
      }

      expect(codes, isNotEmpty, reason: 'api-docs.json 파싱 실패');

      final unmapped =
          codes
              .where((c) => l10n.errorByCode(c) == l10n.errorTemporaryRetry)
              .toList()
            ..sort();

      expect(
        unmapped,
        isEmpty,
        reason: 'error_message_mapper에 매핑이 없어 공통 폴백으로 떨어지는 코드',
      );
    });
  });

  group('구역 축소 (#668)', () {
    test('returns_circle_only_message_when_saving_shrink_on_pin_area', () {
      expect(
        l10n.errorByCode('SHRINK_REQUIRES_CIRCLE_AREA'),
        l10n.errorCodeShrinkRequiresCircleArea,
      );
    });

    test('returns_radius_mismatch_message_when_final_radius_is_invalid', () {
      expect(
        l10n.errorByCode('INVALID_SHRINK_FINAL_RADIUS'),
        l10n.errorCodeInvalidShrinkFinalRadius,
      );
    });

    test('returns_event_game_message_when_force_arrest_is_rejected', () {
      expect(
        l10n.errorByCode('FORCE_ARREST_NOT_ALLOWED_IN_EVENT_GAME'),
        l10n.errorCodeForceArrestNotAllowedInEventGame,
      );
    });

    test('start_error_tells_host_to_wait_for_more_players_when_zombies_outnumber_the_room', () {
      expect(
        l10n.errorByCode('TOO_MANY_START_CHASERS', mode: GameMode.zombie),
        '참가자가 좀비 수보다 많아야 시작할 수 있어요',
      );
    });

    test('zombie_room_errors_have_their_own_message_when_server_rejects_the_request', () {
      for (final code in [
        'INVALID_START_CHASER_COUNT',
        'TEAM_CHANGE_NOT_ALLOWED_IN_MODE',
        'CHAT_NOT_ALLOWED_IN_MODE',
      ]) {
        expect(
          l10n.errorByCode(code, mode: GameMode.zombie),
          isNot(l10n.errorTemporaryRetry),
        );
      }
    });

    test('scan_errors_say_infect_when_room_is_zombie_mode', () {
      expect(
        l10n.errorByCode('ONLY_POLICE_CAN_ARREST', mode: GameMode.zombie),
        '좀비만 생존자를 감염시킬 수 있어요',
      );
      expect(
        l10n.errorByCode('ONLY_ROBBER_CAN_BE_ARRESTED', mode: GameMode.zombie),
        '생존자의 QR만 스캔할 수 있어요',
      );
      // 기존 두 모드는 그대로
      expect(
        l10n.errorByCode('ONLY_POLICE_CAN_ARREST', mode: GameMode.hideAndSeek),
        l10n.errorCodeOnlyPoliceCanArrestTag,
      );
    });

    test('errors_name_sheriffs_and_fugitive_when_room_is_wanted', () {
      const expected = {
        'ONLY_POLICE_CAN_USE_RADIO': '무전은 보안관만 쓸 수 있어요',
        'RADIO_POLICE_WAITING_TIME': '보안관이 출동한 뒤에 쓸 수 있어요',
        'INVALID_TEAM_COMPOSITION': '게임을 시작하려면 참가자가 4명 이상 필요해요',
        'PARTICIPANT_GAME_MISMATCH': '보안관과 수배범이 서로 다른 게임에 참여하고 있어요',
        'ONLY_POLICE_CAN_ARREST': '보안관만 검거할 수 있어요',
        'ONLY_ROBBER_CAN_BE_ARRESTED': '수배범만 검거될 수 있어요',
        'ALREADY_ARRESTED': '이미 검거된 수배범이에요',
        'POLICE_WAITING_TIME': '도망 시간에는 검거할 수 없어요',
      };
      for (final MapEntry(key: code, value: message) in expected.entries) {
        expect(
          l10n.errorByCode(code, mode: GameMode.wanted),
          message,
          reason: code,
        );
      }
    });
  });
}
