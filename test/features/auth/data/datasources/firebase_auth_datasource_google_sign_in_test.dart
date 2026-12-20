import 'package:cops_and_robbers/features/auth/data/datasources/firebase_auth_datasource.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:mocktail/mocktail.dart';

// 구글·Firebase SDK 경계만 가짜로 둔다 (google_sign_in 7 기준 동작).

class _MockFirebaseAuth extends Mock implements FirebaseAuth {}

class _MockGoogleSignIn extends Mock implements GoogleSignIn {}

/// 사용자가 구글 계정 선택 창을 그냥 닫았을 때 SDK가 내는 예외.
const _pickerClosed = GoogleSignInException(
  code: GoogleSignInExceptionCode.canceled,
);

void main() {
  late _MockGoogleSignIn google;
  late FirebaseAuthDataSource dataSource;

  setUp(() {
    google = _MockGoogleSignIn();
    when(() => google.initialize()).thenAnswer((_) async {});
    when(() => google.authenticate()).thenThrow(_pickerClosed);
    dataSource = FirebaseAuthDataSource(
      firebaseAuth: _MockFirebaseAuth(),
      googleSignIn: google,
    );
  });

  /// 저장소 계층이 이 코드를 보고 "취소"로 처리해 오류 안내를 띄우지 않는다.
  Matcher isUserCancel() => isA<FirebaseAuthException>().having(
    (e) => e.code,
    'code',
    'ERROR_ABORTED_BY_USER',
  );

  // 로그인 화면에서 "Google로 계속하기"를 눌렀다가 계정 선택 창을 닫은 사용자.
  // 7부터 취소가 null이 아니라 예외로 오는데, 이게 그대로 올라가면 취소한 사람에게
  // "로그인 중 오류가 발생했습니다"가 뜬다.
  test('reports_a_cancel_when_the_user_closes_the_account_picker', () async {
    await expectLater(dataSource.signInWithGoogle(), throwsA(isUserCancel()));
  });

  // 계정 선택 창을 닫았다가 마음을 바꿔 다시 누른 사용자. SDK 초기화는 앱에서 한 번만
  // 해야 하고, 두 번째 시도에 또 부르면 SDK가 거절한다 — 그래도 선택 창까지 가야 한다.
  test('opens_the_account_picker_again_when_the_user_retries', () async {
    var initialized = false;
    when(() => google.initialize()).thenAnswer((_) async {
      if (initialized) throw StateError('initialize() was already called');
      initialized = true;
    });

    await expectLater(dataSource.signInWithGoogle(), throwsA(isUserCancel()));
    await expectLater(dataSource.signInWithGoogle(), throwsA(isUserCancel()));
  });

  // 첫 시도 때 Play 서비스가 잠깐 응답하지 않아 초기화가 실패한 사용자. 실패한 초기화를
  // 붙잡고 있으면 앱을 껐다 켜기 전까지 구글 로그인이 계속 같은 오류로 막힌다.
  test(
    'recovers_on_the_next_attempt_when_the_first_initialization_fails',
    () async {
      var attempts = 0;
      when(() => google.initialize()).thenAnswer((_) async {
        attempts++;
        if (attempts == 1) throw Exception('Play services unavailable');
      });

      await expectLater(
        dataSource.signInWithGoogle(),
        throwsA(
          isA<Exception>().having((e) => '$e', 'message', contains('Play')),
        ),
      );
      // 두 번째 시도는 계정 선택 창까지 간다 (여기서는 닫아서 취소로 끝난다).
      await expectLater(dataSource.signInWithGoogle(), throwsA(isUserCancel()));
    },
  );
}
