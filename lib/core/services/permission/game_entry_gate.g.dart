// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_entry_gate.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// 게임 진입 게이트 provider. 테스트에서 override 가능.

@ProviderFor(gameEntryGate)
final gameEntryGateProvider = GameEntryGateProvider._();

/// 게임 진입 게이트 provider. 테스트에서 override 가능.

final class GameEntryGateProvider
    extends $FunctionalProvider<GameEntryGate, GameEntryGate, GameEntryGate>
    with $Provider<GameEntryGate> {
  /// 게임 진입 게이트 provider. 테스트에서 override 가능.
  GameEntryGateProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'gameEntryGateProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$gameEntryGateHash();

  @$internal
  @override
  $ProviderElement<GameEntryGate> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  GameEntryGate create(Ref ref) {
    return gameEntryGate(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GameEntryGate value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GameEntryGate>(value),
    );
  }
}

String _$gameEntryGateHash() => r'7efc64354de19d1781a28e9de17d93920c4ac271';
