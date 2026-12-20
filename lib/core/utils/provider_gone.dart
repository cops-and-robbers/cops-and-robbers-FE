import 'package:flutter_riverpod/misc.dart' show ProviderDisposedException;
// riverpod이 이 타입을 공개하지 않아 내부 경로에서 가져온다. 타입이 바뀌면
// test/core/utils/provider_gone_test.dart가 깨져서 알려 준다.
// ignore: implementation_imports, invalid_use_of_internal_member
import 'package:flutter_riverpod/src/internals.dart' show UnmountedRefException;

/// 화면을 떠나 provider가 폐기된 뒤, 늦게 끝난 작업이 그 provider를 건드려서 난 예외인지.
///
/// riverpod 3은 폐기된 provider의 `state`·`ref`를 만지면 던진다(2.x는 조용히 넘어갔다).
/// 응답을 반영할 화면이 이미 없다는 뜻이라 사용자에게 보일 오류도, 크래시도 아니다.
/// 메서드마다 `ref.mounted`를 확인하는 대신, 이 예외를 한 종류의 정상 종료로 다룬다.
bool isProviderGoneError(Object error) =>
    // ignore: invalid_use_of_internal_member
    error is UnmountedRefException || error is ProviderDisposedException;
