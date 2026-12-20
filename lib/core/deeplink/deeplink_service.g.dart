// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'deeplink_service.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// 콜드 스타트로 앱을 실행시킨 초기 딥링크를 1회 평가한다.
///
/// `getInitialLink()` 를 단 한 번 읽고 dedup(직전 처리 URI 비교, 초대에만)까지 적용해,
/// "이번 콜드 스타트에서 실제로 처리할 [DeeplinkEvent]"(없으면 null)를 반환한다.
///
/// ## 왜 별도 단일 소스인가 (cold-start 네비게이션 경합 방지)
/// [deeplinkEvents] 의 콜드 스타트 emit 과 SplashPage 의 "네비게이션 양보" 판단이
/// 이 프로바이더 하나를 공유한다. 두 곳이 "처리함/안 함"에 대해 **같은 결론**을 갖게
/// 만들어, splash 가 양보(home 이동 생략)했는데 딥링크 흐름은 dedup 으로 스킵해서
/// 화면이 splash 에 갇히는 불일치를 원천 차단한다.
///
/// keepAlive 라 1회만 계산·캐시되므로 getInitialLink/dedup 도 정확히 1회만 수행된다.
///
/// ## cold-start 중복 처리 방지 (idempotency)
/// Android `singleTop` 액티비티는 앱을 실행시킨 VIEW intent(딥링크 URI)를 보관한다.
/// recents 에서 재실행하면 OS 가 그 intent 를 다시 전달하고 `getInitialLink()` 가
/// 매번 같은 URI 를 반환하므로, 직전 처리 URI 와 같으면 스킵한다. 이 스킵은 초대에만
/// 적용한다 — 모집글은 URI 가 글마다 고정이라 같은 링크 재탭이 정상 사용이다 (#560).
/// 콜드 스타트를 일으킨 initial link URI (없으면 null). 1회만 읽어 캐시한다.
///
/// [coldStartDeeplink] 의 재료이면서, [deeplinkEvents] 가 initial link 의 스트림
/// 재전달(echo)을 걸러낼 때 비교 기준으로도 쓴다.

@ProviderFor(coldStartDeeplinkUri)
final coldStartDeeplinkUriProvider = ColdStartDeeplinkUriProvider._();

/// 콜드 스타트로 앱을 실행시킨 초기 딥링크를 1회 평가한다.
///
/// `getInitialLink()` 를 단 한 번 읽고 dedup(직전 처리 URI 비교, 초대에만)까지 적용해,
/// "이번 콜드 스타트에서 실제로 처리할 [DeeplinkEvent]"(없으면 null)를 반환한다.
///
/// ## 왜 별도 단일 소스인가 (cold-start 네비게이션 경합 방지)
/// [deeplinkEvents] 의 콜드 스타트 emit 과 SplashPage 의 "네비게이션 양보" 판단이
/// 이 프로바이더 하나를 공유한다. 두 곳이 "처리함/안 함"에 대해 **같은 결론**을 갖게
/// 만들어, splash 가 양보(home 이동 생략)했는데 딥링크 흐름은 dedup 으로 스킵해서
/// 화면이 splash 에 갇히는 불일치를 원천 차단한다.
///
/// keepAlive 라 1회만 계산·캐시되므로 getInitialLink/dedup 도 정확히 1회만 수행된다.
///
/// ## cold-start 중복 처리 방지 (idempotency)
/// Android `singleTop` 액티비티는 앱을 실행시킨 VIEW intent(딥링크 URI)를 보관한다.
/// recents 에서 재실행하면 OS 가 그 intent 를 다시 전달하고 `getInitialLink()` 가
/// 매번 같은 URI 를 반환하므로, 직전 처리 URI 와 같으면 스킵한다. 이 스킵은 초대에만
/// 적용한다 — 모집글은 URI 가 글마다 고정이라 같은 링크 재탭이 정상 사용이다 (#560).
/// 콜드 스타트를 일으킨 initial link URI (없으면 null). 1회만 읽어 캐시한다.
///
/// [coldStartDeeplink] 의 재료이면서, [deeplinkEvents] 가 initial link 의 스트림
/// 재전달(echo)을 걸러낼 때 비교 기준으로도 쓴다.

final class ColdStartDeeplinkUriProvider
    extends $FunctionalProvider<AsyncValue<Uri?>, Uri?, FutureOr<Uri?>>
    with $FutureModifier<Uri?>, $FutureProvider<Uri?> {
  /// 콜드 스타트로 앱을 실행시킨 초기 딥링크를 1회 평가한다.
  ///
  /// `getInitialLink()` 를 단 한 번 읽고 dedup(직전 처리 URI 비교, 초대에만)까지 적용해,
  /// "이번 콜드 스타트에서 실제로 처리할 [DeeplinkEvent]"(없으면 null)를 반환한다.
  ///
  /// ## 왜 별도 단일 소스인가 (cold-start 네비게이션 경합 방지)
  /// [deeplinkEvents] 의 콜드 스타트 emit 과 SplashPage 의 "네비게이션 양보" 판단이
  /// 이 프로바이더 하나를 공유한다. 두 곳이 "처리함/안 함"에 대해 **같은 결론**을 갖게
  /// 만들어, splash 가 양보(home 이동 생략)했는데 딥링크 흐름은 dedup 으로 스킵해서
  /// 화면이 splash 에 갇히는 불일치를 원천 차단한다.
  ///
  /// keepAlive 라 1회만 계산·캐시되므로 getInitialLink/dedup 도 정확히 1회만 수행된다.
  ///
  /// ## cold-start 중복 처리 방지 (idempotency)
  /// Android `singleTop` 액티비티는 앱을 실행시킨 VIEW intent(딥링크 URI)를 보관한다.
  /// recents 에서 재실행하면 OS 가 그 intent 를 다시 전달하고 `getInitialLink()` 가
  /// 매번 같은 URI 를 반환하므로, 직전 처리 URI 와 같으면 스킵한다. 이 스킵은 초대에만
  /// 적용한다 — 모집글은 URI 가 글마다 고정이라 같은 링크 재탭이 정상 사용이다 (#560).
  /// 콜드 스타트를 일으킨 initial link URI (없으면 null). 1회만 읽어 캐시한다.
  ///
  /// [coldStartDeeplink] 의 재료이면서, [deeplinkEvents] 가 initial link 의 스트림
  /// 재전달(echo)을 걸러낼 때 비교 기준으로도 쓴다.
  ColdStartDeeplinkUriProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'coldStartDeeplinkUriProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$coldStartDeeplinkUriHash();

  @$internal
  @override
  $FutureProviderElement<Uri?> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Uri?> create(Ref ref) {
    return coldStartDeeplinkUri(ref);
  }
}

String _$coldStartDeeplinkUriHash() =>
    r'9e8390614cbe7f68fd0801c440032399205fccad';

@ProviderFor(coldStartDeeplink)
final coldStartDeeplinkProvider = ColdStartDeeplinkProvider._();

final class ColdStartDeeplinkProvider
    extends
        $FunctionalProvider<
          AsyncValue<DeeplinkEvent?>,
          DeeplinkEvent?,
          FutureOr<DeeplinkEvent?>
        >
    with $FutureModifier<DeeplinkEvent?>, $FutureProvider<DeeplinkEvent?> {
  ColdStartDeeplinkProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'coldStartDeeplinkProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$coldStartDeeplinkHash();

  @$internal
  @override
  $FutureProviderElement<DeeplinkEvent?> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<DeeplinkEvent?> create(Ref ref) {
    return coldStartDeeplink(ref);
  }
}

String _$coldStartDeeplinkHash() => r'13e4405a68c0486fc8dc5c7515d8a78ab768cf13';

/// `app_links` 를 래핑하여 cold start + warm 양쪽의 URI 를 Broadcast Stream 으로 노출.
///
/// 앱 전역 단일 인스턴스 (keepAlive). 여러 listener 가능.
/// 콜드 스타트는 [coldStartDeeplink] 의 결과(초대 dedup 적용 완료)를 emit 하고,
/// warm(앱 실행 중 클릭)은 항상 처리하되 last-handled 를 갱신한다.

@ProviderFor(deeplinkEvents)
final deeplinkEventsProvider = DeeplinkEventsProvider._();

/// `app_links` 를 래핑하여 cold start + warm 양쪽의 URI 를 Broadcast Stream 으로 노출.
///
/// 앱 전역 단일 인스턴스 (keepAlive). 여러 listener 가능.
/// 콜드 스타트는 [coldStartDeeplink] 의 결과(초대 dedup 적용 완료)를 emit 하고,
/// warm(앱 실행 중 클릭)은 항상 처리하되 last-handled 를 갱신한다.

final class DeeplinkEventsProvider
    extends
        $FunctionalProvider<
          AsyncValue<DeeplinkEvent>,
          DeeplinkEvent,
          Stream<DeeplinkEvent>
        >
    with $FutureModifier<DeeplinkEvent>, $StreamProvider<DeeplinkEvent> {
  /// `app_links` 를 래핑하여 cold start + warm 양쪽의 URI 를 Broadcast Stream 으로 노출.
  ///
  /// 앱 전역 단일 인스턴스 (keepAlive). 여러 listener 가능.
  /// 콜드 스타트는 [coldStartDeeplink] 의 결과(초대 dedup 적용 완료)를 emit 하고,
  /// warm(앱 실행 중 클릭)은 항상 처리하되 last-handled 를 갱신한다.
  DeeplinkEventsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'deeplinkEventsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$deeplinkEventsHash();

  @$internal
  @override
  $StreamProviderElement<DeeplinkEvent> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<DeeplinkEvent> create(Ref ref) {
    return deeplinkEvents(ref);
  }
}

String _$deeplinkEventsHash() => r'7b6e0e9171e40d51e02e665dc507e1b24c2b7217';
