// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_participant_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// 게임 참가 정보 관리 Notifier
///
/// 대기실에서 팀 선택 시 [setTeam] 호출,
/// 게임 시작 시 [setGameInfo] 호출하여 정보를 설정합니다.

@ProviderFor(GameParticipantNotifier)
final gameParticipantProvider = GameParticipantNotifierProvider._();

/// 게임 참가 정보 관리 Notifier
///
/// 대기실에서 팀 선택 시 [setTeam] 호출,
/// 게임 시작 시 [setGameInfo] 호출하여 정보를 설정합니다.
final class GameParticipantNotifierProvider
    extends $NotifierProvider<GameParticipantNotifier, GameParticipantInfo?> {
  /// 게임 참가 정보 관리 Notifier
  ///
  /// 대기실에서 팀 선택 시 [setTeam] 호출,
  /// 게임 시작 시 [setGameInfo] 호출하여 정보를 설정합니다.
  GameParticipantNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'gameParticipantProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$gameParticipantNotifierHash();

  @$internal
  @override
  GameParticipantNotifier create() => GameParticipantNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GameParticipantInfo? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GameParticipantInfo?>(value),
    );
  }
}

String _$gameParticipantNotifierHash() =>
    r'0d22170e59b5be2c68cbd40eb3cd354d255b8cd6';

/// 게임 참가 정보 관리 Notifier
///
/// 대기실에서 팀 선택 시 [setTeam] 호출,
/// 게임 시작 시 [setGameInfo] 호출하여 정보를 설정합니다.

abstract class _$GameParticipantNotifier
    extends $Notifier<GameParticipantInfo?> {
  GameParticipantInfo? build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<GameParticipantInfo?, GameParticipantInfo?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<GameParticipantInfo?, GameParticipantInfo?>,
              GameParticipantInfo?,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
