// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'waiting_room_participants_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// 대기실 참가자 목록 관리 Notifier
///
/// 흐름: WaitingRoomPage에서 fetchLobbyInfoProvider로 초기 목록 조회 →
/// [initFromApi]로 상태 초기화 → 이후 STOMP 로비 이벤트로 증분 업데이트.

@ProviderFor(WaitingRoomParticipants)
final waitingRoomParticipantsProvider = WaitingRoomParticipantsProvider._();

/// 대기실 참가자 목록 관리 Notifier
///
/// 흐름: WaitingRoomPage에서 fetchLobbyInfoProvider로 초기 목록 조회 →
/// [initFromApi]로 상태 초기화 → 이후 STOMP 로비 이벤트로 증분 업데이트.
final class WaitingRoomParticipantsProvider
    extends
        $NotifierProvider<
          WaitingRoomParticipants,
          WaitingRoomParticipantsState
        > {
  /// 대기실 참가자 목록 관리 Notifier
  ///
  /// 흐름: WaitingRoomPage에서 fetchLobbyInfoProvider로 초기 목록 조회 →
  /// [initFromApi]로 상태 초기화 → 이후 STOMP 로비 이벤트로 증분 업데이트.
  WaitingRoomParticipantsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'waitingRoomParticipantsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$waitingRoomParticipantsHash();

  @$internal
  @override
  WaitingRoomParticipants create() => WaitingRoomParticipants();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(WaitingRoomParticipantsState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<WaitingRoomParticipantsState>(value),
    );
  }
}

String _$waitingRoomParticipantsHash() =>
    r'2d7ae02049ea19dca94b1e722b3ee2566b5a22bf';

/// 대기실 참가자 목록 관리 Notifier
///
/// 흐름: WaitingRoomPage에서 fetchLobbyInfoProvider로 초기 목록 조회 →
/// [initFromApi]로 상태 초기화 → 이후 STOMP 로비 이벤트로 증분 업데이트.

abstract class _$WaitingRoomParticipants
    extends $Notifier<WaitingRoomParticipantsState> {
  WaitingRoomParticipantsState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<WaitingRoomParticipantsState, WaitingRoomParticipantsState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                WaitingRoomParticipantsState,
                WaitingRoomParticipantsState
              >,
              WaitingRoomParticipantsState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
