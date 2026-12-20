// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lock_screen_status_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// 게임 상태를 잠금 화면 현황으로 바꿔 BackgroundService에 보낸다.
///
/// 게임 화면이 watch해 게임 화면 수명 동안만 산다. 값이 바뀔 때만 보내고,
/// 다음 위치 공개 시각에만 깨어난다(매초 타이머 없음 — 초는 OS가 그린다).
///
/// 네트워크를 쓰지 않는다. 도둑 명단은 게임 화면의 참가자 동기화(소켓 연결·재연결 때)가
/// 상태에 남긴 것을 쓰고, 그 위에 체포·탈옥·퇴장 집합을 얹어 센다.
/// 따로 조회하면 백그라운드에서 토큰 만료 시 강제 로그아웃될 수 있고(ISS-0096),
/// 같은 조회 provider를 동기화와 함께 새로고침해 서로 간섭한다.

@ProviderFor(LockScreenStatusController)
final lockScreenStatusControllerProvider =
    LockScreenStatusControllerProvider._();

/// 게임 상태를 잠금 화면 현황으로 바꿔 BackgroundService에 보낸다.
///
/// 게임 화면이 watch해 게임 화면 수명 동안만 산다. 값이 바뀔 때만 보내고,
/// 다음 위치 공개 시각에만 깨어난다(매초 타이머 없음 — 초는 OS가 그린다).
///
/// 네트워크를 쓰지 않는다. 도둑 명단은 게임 화면의 참가자 동기화(소켓 연결·재연결 때)가
/// 상태에 남긴 것을 쓰고, 그 위에 체포·탈옥·퇴장 집합을 얹어 센다.
/// 따로 조회하면 백그라운드에서 토큰 만료 시 강제 로그아웃될 수 있고(ISS-0096),
/// 같은 조회 provider를 동기화와 함께 새로고침해 서로 간섭한다.
final class LockScreenStatusControllerProvider
    extends $NotifierProvider<LockScreenStatusController, void> {
  /// 게임 상태를 잠금 화면 현황으로 바꿔 BackgroundService에 보낸다.
  ///
  /// 게임 화면이 watch해 게임 화면 수명 동안만 산다. 값이 바뀔 때만 보내고,
  /// 다음 위치 공개 시각에만 깨어난다(매초 타이머 없음 — 초는 OS가 그린다).
  ///
  /// 네트워크를 쓰지 않는다. 도둑 명단은 게임 화면의 참가자 동기화(소켓 연결·재연결 때)가
  /// 상태에 남긴 것을 쓰고, 그 위에 체포·탈옥·퇴장 집합을 얹어 센다.
  /// 따로 조회하면 백그라운드에서 토큰 만료 시 강제 로그아웃될 수 있고(ISS-0096),
  /// 같은 조회 provider를 동기화와 함께 새로고침해 서로 간섭한다.
  LockScreenStatusControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'lockScreenStatusControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$lockScreenStatusControllerHash();

  @$internal
  @override
  LockScreenStatusController create() => LockScreenStatusController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(void value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<void>(value),
    );
  }
}

String _$lockScreenStatusControllerHash() =>
    r'1bdfadc87672823be4e15f4f0044fcdbdf8485bc';

/// 게임 상태를 잠금 화면 현황으로 바꿔 BackgroundService에 보낸다.
///
/// 게임 화면이 watch해 게임 화면 수명 동안만 산다. 값이 바뀔 때만 보내고,
/// 다음 위치 공개 시각에만 깨어난다(매초 타이머 없음 — 초는 OS가 그린다).
///
/// 네트워크를 쓰지 않는다. 도둑 명단은 게임 화면의 참가자 동기화(소켓 연결·재연결 때)가
/// 상태에 남긴 것을 쓰고, 그 위에 체포·탈옥·퇴장 집합을 얹어 센다.
/// 따로 조회하면 백그라운드에서 토큰 만료 시 강제 로그아웃될 수 있고(ISS-0096),
/// 같은 조회 provider를 동기화와 함께 새로고침해 서로 간섭한다.

abstract class _$LockScreenStatusController extends $Notifier<void> {
  void build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<void, void>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<void, void>,
              void,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
