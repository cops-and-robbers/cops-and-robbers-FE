// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_area_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// 게임 맵 영역 FutureProvider
///
/// `GET /api/games/{gameId}/area` 응답을 도메인 엔티티로 변환해 캐시합니다.
/// GamePage 진입 시 트리거하여 플레이그라운드·감옥 구역을 지도에 표시합니다.

@ProviderFor(gameArea)
final gameAreaProvider = GameAreaFamily._();

/// 게임 맵 영역 FutureProvider
///
/// `GET /api/games/{gameId}/area` 응답을 도메인 엔티티로 변환해 캐시합니다.
/// GamePage 진입 시 트리거하여 플레이그라운드·감옥 구역을 지도에 표시합니다.

final class GameAreaProvider
    extends
        $FunctionalProvider<
          AsyncValue<GameAreaEntity>,
          GameAreaEntity,
          FutureOr<GameAreaEntity>
        >
    with $FutureModifier<GameAreaEntity>, $FutureProvider<GameAreaEntity> {
  /// 게임 맵 영역 FutureProvider
  ///
  /// `GET /api/games/{gameId}/area` 응답을 도메인 엔티티로 변환해 캐시합니다.
  /// GamePage 진입 시 트리거하여 플레이그라운드·감옥 구역을 지도에 표시합니다.
  GameAreaProvider._({
    required GameAreaFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'gameAreaProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$gameAreaHash();

  @override
  String toString() {
    return r'gameAreaProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<GameAreaEntity> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<GameAreaEntity> create(Ref ref) {
    final argument = this.argument as int;
    return gameArea(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is GameAreaProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$gameAreaHash() => r'e6207baa34e5c46aed34f27effb82e95bd9dd890';

/// 게임 맵 영역 FutureProvider
///
/// `GET /api/games/{gameId}/area` 응답을 도메인 엔티티로 변환해 캐시합니다.
/// GamePage 진입 시 트리거하여 플레이그라운드·감옥 구역을 지도에 표시합니다.

final class GameAreaFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<GameAreaEntity>, int> {
  GameAreaFamily._()
    : super(
        retry: null,
        name: r'gameAreaProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// 게임 맵 영역 FutureProvider
  ///
  /// `GET /api/games/{gameId}/area` 응답을 도메인 엔티티로 변환해 캐시합니다.
  /// GamePage 진입 시 트리거하여 플레이그라운드·감옥 구역을 지도에 표시합니다.

  GameAreaProvider call(int gameId) =>
      GameAreaProvider._(argument: gameId, from: this);

  @override
  String toString() => r'gameAreaProvider';
}
