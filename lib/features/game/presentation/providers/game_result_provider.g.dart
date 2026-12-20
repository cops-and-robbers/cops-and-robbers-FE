// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_result_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// GameResultApi Retrofit 인스턴스 Provider

@ProviderFor(gameResultApi)
final gameResultApiProvider = GameResultApiProvider._();

/// GameResultApi Retrofit 인스턴스 Provider

final class GameResultApiProvider
    extends $FunctionalProvider<GameResultApi, GameResultApi, GameResultApi>
    with $Provider<GameResultApi> {
  /// GameResultApi Retrofit 인스턴스 Provider
  GameResultApiProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'gameResultApiProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$gameResultApiHash();

  @$internal
  @override
  $ProviderElement<GameResultApi> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  GameResultApi create(Ref ref) {
    return gameResultApi(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GameResultApi value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GameResultApi>(value),
    );
  }
}

String _$gameResultApiHash() => r'c4da19a6ab7db474966d1672034ab0540403f995';

/// 게임 결과 조회 FutureProvider (family by gameResultId)
///
/// `GET /api/game-results/{gameResultId}` 응답을 캐시합니다.
/// GAME_OVER 이벤트 수신 직후 `ref.read(gameResultProvider(id).future)`로
/// 사전 트리거하여, 결과 다이얼로그가 뜰 때는 이미 데이터가 준비되도록 합니다.
///
/// DTO → Entity 변환은 모델의 `toEntity()`가 수행합니다 ([myGameRecord]와 같은 방식,
/// Entity는 Data Layer에 의존하지 않음).
///
/// 실패 시 `DioExceptionHandler.handle`로 AppException 변환 후 던져,
/// UI 쪽에서 AsyncValue.error로 분기됩니다.
/// (로깅은 `DioExceptionHandler` 내부에서 수행하므로 여기서는 별도 출력 없음)
///
/// `keepAlive: true` — GAME_OVER 직후 pre-trigger 후 1단계 AppPopup(3초)이 떠있는 동안
/// provider 구독자가 없어 autoDispose가 발동하면 다이얼로그 열릴 때 재요청이 발생한다.
/// 세션당 gameResultId는 소수라 메모리 영향 미미.

@ProviderFor(gameResult)
final gameResultProvider = GameResultFamily._();

/// 게임 결과 조회 FutureProvider (family by gameResultId)
///
/// `GET /api/game-results/{gameResultId}` 응답을 캐시합니다.
/// GAME_OVER 이벤트 수신 직후 `ref.read(gameResultProvider(id).future)`로
/// 사전 트리거하여, 결과 다이얼로그가 뜰 때는 이미 데이터가 준비되도록 합니다.
///
/// DTO → Entity 변환은 모델의 `toEntity()`가 수행합니다 ([myGameRecord]와 같은 방식,
/// Entity는 Data Layer에 의존하지 않음).
///
/// 실패 시 `DioExceptionHandler.handle`로 AppException 변환 후 던져,
/// UI 쪽에서 AsyncValue.error로 분기됩니다.
/// (로깅은 `DioExceptionHandler` 내부에서 수행하므로 여기서는 별도 출력 없음)
///
/// `keepAlive: true` — GAME_OVER 직후 pre-trigger 후 1단계 AppPopup(3초)이 떠있는 동안
/// provider 구독자가 없어 autoDispose가 발동하면 다이얼로그 열릴 때 재요청이 발생한다.
/// 세션당 gameResultId는 소수라 메모리 영향 미미.

final class GameResultProvider
    extends
        $FunctionalProvider<
          AsyncValue<GameResultEntity>,
          GameResultEntity,
          FutureOr<GameResultEntity>
        >
    with $FutureModifier<GameResultEntity>, $FutureProvider<GameResultEntity> {
  /// 게임 결과 조회 FutureProvider (family by gameResultId)
  ///
  /// `GET /api/game-results/{gameResultId}` 응답을 캐시합니다.
  /// GAME_OVER 이벤트 수신 직후 `ref.read(gameResultProvider(id).future)`로
  /// 사전 트리거하여, 결과 다이얼로그가 뜰 때는 이미 데이터가 준비되도록 합니다.
  ///
  /// DTO → Entity 변환은 모델의 `toEntity()`가 수행합니다 ([myGameRecord]와 같은 방식,
  /// Entity는 Data Layer에 의존하지 않음).
  ///
  /// 실패 시 `DioExceptionHandler.handle`로 AppException 변환 후 던져,
  /// UI 쪽에서 AsyncValue.error로 분기됩니다.
  /// (로깅은 `DioExceptionHandler` 내부에서 수행하므로 여기서는 별도 출력 없음)
  ///
  /// `keepAlive: true` — GAME_OVER 직후 pre-trigger 후 1단계 AppPopup(3초)이 떠있는 동안
  /// provider 구독자가 없어 autoDispose가 발동하면 다이얼로그 열릴 때 재요청이 발생한다.
  /// 세션당 gameResultId는 소수라 메모리 영향 미미.
  GameResultProvider._({
    required GameResultFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'gameResultProvider',
         isAutoDispose: false,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$gameResultHash();

  @override
  String toString() {
    return r'gameResultProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<GameResultEntity> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<GameResultEntity> create(Ref ref) {
    final argument = this.argument as int;
    return gameResult(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is GameResultProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$gameResultHash() => r'ad0a407a406973fd16b101fb7c4b5a94266da7a8';

/// 게임 결과 조회 FutureProvider (family by gameResultId)
///
/// `GET /api/game-results/{gameResultId}` 응답을 캐시합니다.
/// GAME_OVER 이벤트 수신 직후 `ref.read(gameResultProvider(id).future)`로
/// 사전 트리거하여, 결과 다이얼로그가 뜰 때는 이미 데이터가 준비되도록 합니다.
///
/// DTO → Entity 변환은 모델의 `toEntity()`가 수행합니다 ([myGameRecord]와 같은 방식,
/// Entity는 Data Layer에 의존하지 않음).
///
/// 실패 시 `DioExceptionHandler.handle`로 AppException 변환 후 던져,
/// UI 쪽에서 AsyncValue.error로 분기됩니다.
/// (로깅은 `DioExceptionHandler` 내부에서 수행하므로 여기서는 별도 출력 없음)
///
/// `keepAlive: true` — GAME_OVER 직후 pre-trigger 후 1단계 AppPopup(3초)이 떠있는 동안
/// provider 구독자가 없어 autoDispose가 발동하면 다이얼로그 열릴 때 재요청이 발생한다.
/// 세션당 gameResultId는 소수라 메모리 영향 미미.

final class GameResultFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<GameResultEntity>, int> {
  GameResultFamily._()
    : super(
        retry: null,
        name: r'gameResultProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: false,
      );

  /// 게임 결과 조회 FutureProvider (family by gameResultId)
  ///
  /// `GET /api/game-results/{gameResultId}` 응답을 캐시합니다.
  /// GAME_OVER 이벤트 수신 직후 `ref.read(gameResultProvider(id).future)`로
  /// 사전 트리거하여, 결과 다이얼로그가 뜰 때는 이미 데이터가 준비되도록 합니다.
  ///
  /// DTO → Entity 변환은 모델의 `toEntity()`가 수행합니다 ([myGameRecord]와 같은 방식,
  /// Entity는 Data Layer에 의존하지 않음).
  ///
  /// 실패 시 `DioExceptionHandler.handle`로 AppException 변환 후 던져,
  /// UI 쪽에서 AsyncValue.error로 분기됩니다.
  /// (로깅은 `DioExceptionHandler` 내부에서 수행하므로 여기서는 별도 출력 없음)
  ///
  /// `keepAlive: true` — GAME_OVER 직후 pre-trigger 후 1단계 AppPopup(3초)이 떠있는 동안
  /// provider 구독자가 없어 autoDispose가 발동하면 다이얼로그 열릴 때 재요청이 발생한다.
  /// 세션당 gameResultId는 소수라 메모리 영향 미미.

  GameResultProvider call(int gameResultId) =>
      GameResultProvider._(argument: gameResultId, from: this);

  @override
  String toString() => r'gameResultProvider';
}

/// 내 개인 기록 조회 FutureProvider (family by gameResultId)
///
/// `GET /api/game-results/{gameResultId}/me` 응답을 캐시합니다.
/// [gameResult]와 같은 이유로 `keepAlive: true`이며, GAME_OVER 직후 같이 사전 트리거해
/// 결과 다이얼로그의 「개인」 탭이 열릴 때 재요청이 없게 합니다.
///
/// 실패는 [gameResult]와 독립이다 — 이 provider가 error여도 「전체」 탭은 그대로 뜬다.

@ProviderFor(myGameRecord)
final myGameRecordProvider = MyGameRecordFamily._();

/// 내 개인 기록 조회 FutureProvider (family by gameResultId)
///
/// `GET /api/game-results/{gameResultId}/me` 응답을 캐시합니다.
/// [gameResult]와 같은 이유로 `keepAlive: true`이며, GAME_OVER 직후 같이 사전 트리거해
/// 결과 다이얼로그의 「개인」 탭이 열릴 때 재요청이 없게 합니다.
///
/// 실패는 [gameResult]와 독립이다 — 이 provider가 error여도 「전체」 탭은 그대로 뜬다.

final class MyGameRecordProvider
    extends
        $FunctionalProvider<
          AsyncValue<MyGameRecordEntity>,
          MyGameRecordEntity,
          FutureOr<MyGameRecordEntity>
        >
    with
        $FutureModifier<MyGameRecordEntity>,
        $FutureProvider<MyGameRecordEntity> {
  /// 내 개인 기록 조회 FutureProvider (family by gameResultId)
  ///
  /// `GET /api/game-results/{gameResultId}/me` 응답을 캐시합니다.
  /// [gameResult]와 같은 이유로 `keepAlive: true`이며, GAME_OVER 직후 같이 사전 트리거해
  /// 결과 다이얼로그의 「개인」 탭이 열릴 때 재요청이 없게 합니다.
  ///
  /// 실패는 [gameResult]와 독립이다 — 이 provider가 error여도 「전체」 탭은 그대로 뜬다.
  MyGameRecordProvider._({
    required MyGameRecordFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'myGameRecordProvider',
         isAutoDispose: false,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$myGameRecordHash();

  @override
  String toString() {
    return r'myGameRecordProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<MyGameRecordEntity> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<MyGameRecordEntity> create(Ref ref) {
    final argument = this.argument as int;
    return myGameRecord(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is MyGameRecordProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$myGameRecordHash() => r'0cdec9274762f344063f3189fa6f99885a8a89db';

/// 내 개인 기록 조회 FutureProvider (family by gameResultId)
///
/// `GET /api/game-results/{gameResultId}/me` 응답을 캐시합니다.
/// [gameResult]와 같은 이유로 `keepAlive: true`이며, GAME_OVER 직후 같이 사전 트리거해
/// 결과 다이얼로그의 「개인」 탭이 열릴 때 재요청이 없게 합니다.
///
/// 실패는 [gameResult]와 독립이다 — 이 provider가 error여도 「전체」 탭은 그대로 뜬다.

final class MyGameRecordFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<MyGameRecordEntity>, int> {
  MyGameRecordFamily._()
    : super(
        retry: null,
        name: r'myGameRecordProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: false,
      );

  /// 내 개인 기록 조회 FutureProvider (family by gameResultId)
  ///
  /// `GET /api/game-results/{gameResultId}/me` 응답을 캐시합니다.
  /// [gameResult]와 같은 이유로 `keepAlive: true`이며, GAME_OVER 직후 같이 사전 트리거해
  /// 결과 다이얼로그의 「개인」 탭이 열릴 때 재요청이 없게 합니다.
  ///
  /// 실패는 [gameResult]와 독립이다 — 이 provider가 error여도 「전체」 탭은 그대로 뜬다.

  MyGameRecordProvider call(int gameResultId) =>
      MyGameRecordProvider._(argument: gameResultId, from: this);

  @override
  String toString() => r'myGameRecordProvider';
}
