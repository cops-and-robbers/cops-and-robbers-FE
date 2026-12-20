// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'player_game_record_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// 진행 중 게임 기록 파일을 두는 디렉터리 (테스트에서 임시 디렉터리로 교체).

@ProviderFor(gameRecordDir)
final gameRecordDirProvider = GameRecordDirProvider._();

/// 진행 중 게임 기록 파일을 두는 디렉터리 (테스트에서 임시 디렉터리로 교체).

final class GameRecordDirProvider
    extends
        $FunctionalProvider<
          AsyncValue<Directory>,
          Directory,
          FutureOr<Directory>
        >
    with $FutureModifier<Directory>, $FutureProvider<Directory> {
  /// 진행 중 게임 기록 파일을 두는 디렉터리 (테스트에서 임시 디렉터리로 교체).
  GameRecordDirProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'gameRecordDirProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$gameRecordDirHash();

  @$internal
  @override
  $FutureProviderElement<Directory> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Directory> create(Ref ref) {
    return gameRecordDir(ref);
  }
}

String _$gameRecordDirHash() => r'35a7e9c924ad1bc7111a532a17b23d61691e6ed5';

/// 게임 중 내 활동(경로·거리)을 누적하는 Notifier.
///
/// `keepAlive: true` — 게임 종료 정리 시 위치 스트림이 결과 다이얼로그보다 먼저
/// 종료되므로(game_page `_prepareGameOverPresentation`), 누적값을 이 provider에
/// 담아 다이얼로그가 읽을 수 있게 한다.
///
/// 누적과 동시에 기기 파일에도 남겨, 앱이 죽었다가 같은 게임에 재진입하면 [begin]이 복원한다.

@ProviderFor(PlayerGameRecordNotifier)
final playerGameRecordProvider = PlayerGameRecordNotifierProvider._();

/// 게임 중 내 활동(경로·거리)을 누적하는 Notifier.
///
/// `keepAlive: true` — 게임 종료 정리 시 위치 스트림이 결과 다이얼로그보다 먼저
/// 종료되므로(game_page `_prepareGameOverPresentation`), 누적값을 이 provider에
/// 담아 다이얼로그가 읽을 수 있게 한다.
///
/// 누적과 동시에 기기 파일에도 남겨, 앱이 죽었다가 같은 게임에 재진입하면 [begin]이 복원한다.
final class PlayerGameRecordNotifierProvider
    extends $NotifierProvider<PlayerGameRecordNotifier, PlayerGameRecord> {
  /// 게임 중 내 활동(경로·거리)을 누적하는 Notifier.
  ///
  /// `keepAlive: true` — 게임 종료 정리 시 위치 스트림이 결과 다이얼로그보다 먼저
  /// 종료되므로(game_page `_prepareGameOverPresentation`), 누적값을 이 provider에
  /// 담아 다이얼로그가 읽을 수 있게 한다.
  ///
  /// 누적과 동시에 기기 파일에도 남겨, 앱이 죽었다가 같은 게임에 재진입하면 [begin]이 복원한다.
  PlayerGameRecordNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'playerGameRecordProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$playerGameRecordNotifierHash();

  @$internal
  @override
  PlayerGameRecordNotifier create() => PlayerGameRecordNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PlayerGameRecord value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PlayerGameRecord>(value),
    );
  }
}

String _$playerGameRecordNotifierHash() =>
    r'3fd909676f1808a2d71c25709e429074c32fe098';

/// 게임 중 내 활동(경로·거리)을 누적하는 Notifier.
///
/// `keepAlive: true` — 게임 종료 정리 시 위치 스트림이 결과 다이얼로그보다 먼저
/// 종료되므로(game_page `_prepareGameOverPresentation`), 누적값을 이 provider에
/// 담아 다이얼로그가 읽을 수 있게 한다.
///
/// 누적과 동시에 기기 파일에도 남겨, 앱이 죽었다가 같은 게임에 재진입하면 [begin]이 복원한다.

abstract class _$PlayerGameRecordNotifier extends $Notifier<PlayerGameRecord> {
  PlayerGameRecord build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<PlayerGameRecord, PlayerGameRecord>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<PlayerGameRecord, PlayerGameRecord>,
              PlayerGameRecord,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
