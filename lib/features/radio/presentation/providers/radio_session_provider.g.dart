// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'radio_session_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(radioApi)
final radioApiProvider = RadioApiProvider._();

final class RadioApiProvider
    extends $FunctionalProvider<RadioApi, RadioApi, RadioApi>
    with $Provider<RadioApi> {
  RadioApiProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'radioApiProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$radioApiHash();

  @$internal
  @override
  $ProviderElement<RadioApi> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  RadioApi create(Ref ref) {
    return radioApi(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(RadioApi value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<RadioApi>(value),
    );
  }
}

String _$radioApiHash() => r'8b406b54977d1b1787c5b61c4acdf11567f5bbd3';

/// 연결이 끊기면 방 객체를 새로 만든다 — LiveKit Room은 끊긴 뒤 다시 쓰지 않는다

@ProviderFor(radioRoomFactory)
final radioRoomFactoryProvider = RadioRoomFactoryProvider._();

/// 연결이 끊기면 방 객체를 새로 만든다 — LiveKit Room은 끊긴 뒤 다시 쓰지 않는다

final class RadioRoomFactoryProvider
    extends
        $FunctionalProvider<
          RadioRoomPort Function(),
          RadioRoomPort Function(),
          RadioRoomPort Function()
        >
    with $Provider<RadioRoomPort Function()> {
  /// 연결이 끊기면 방 객체를 새로 만든다 — LiveKit Room은 끊긴 뒤 다시 쓰지 않는다
  RadioRoomFactoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'radioRoomFactoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$radioRoomFactoryHash();

  @$internal
  @override
  $ProviderElement<RadioRoomPort Function()> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  RadioRoomPort Function() create(Ref ref) {
    return radioRoomFactory(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(RadioRoomPort Function() value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<RadioRoomPort Function()>(value),
    );
  }
}

String _$radioRoomFactoryHash() => r'99f8caeffa231f346263e8410ce86db4ed3e2196';

@ProviderFor(radioRandom)
final radioRandomProvider = RadioRandomProvider._();

final class RadioRandomProvider
    extends $FunctionalProvider<Random, Random, Random>
    with $Provider<Random> {
  RadioRandomProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'radioRandomProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$radioRandomHash();

  @$internal
  @override
  $ProviderElement<Random> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Random create(Ref ref) {
    return radioRandom(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Random value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Random>(value),
    );
  }
}

String _$radioRandomHash() => r'fe55088f9cf6ef99a50ddd7dc8c7c2bbe5a28842';

/// 다른 경찰이 말을 시작·끝낼 때 울리는 삑 소리

@ProviderFor(radioBeep)
final radioBeepProvider = RadioBeepProvider._();

/// 다른 경찰이 말을 시작·끝낼 때 울리는 삑 소리

final class RadioBeepProvider
    extends
        $FunctionalProvider<void Function(), void Function(), void Function()>
    with $Provider<void Function()> {
  /// 다른 경찰이 말을 시작·끝낼 때 울리는 삑 소리
  RadioBeepProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'radioBeepProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$radioBeepHash();

  @$internal
  @override
  $ProviderElement<void Function()> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  void Function() create(Ref ref) {
    return radioBeep(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(void Function() value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<void Function()>(value),
    );
  }
}

String _$radioBeepHash() => r'cf080b406970a5a59d14f56d93628475115ee7e4';

/// 앱이 화면에 떠 있는지 — 백그라운드에서는 마이크와 microphone 서비스를 열 수 없다(Android 14+)

@ProviderFor(radioAppInForeground)
final radioAppInForegroundProvider = RadioAppInForegroundProvider._();

/// 앱이 화면에 떠 있는지 — 백그라운드에서는 마이크와 microphone 서비스를 열 수 없다(Android 14+)

final class RadioAppInForegroundProvider
    extends
        $FunctionalProvider<bool Function(), bool Function(), bool Function()>
    with $Provider<bool Function()> {
  /// 앱이 화면에 떠 있는지 — 백그라운드에서는 마이크와 microphone 서비스를 열 수 없다(Android 14+)
  RadioAppInForegroundProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'radioAppInForegroundProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$radioAppInForegroundHash();

  @$internal
  @override
  $ProviderElement<bool Function()> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  bool Function() create(Ref ref) {
    return radioAppInForeground(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool Function() value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool Function()>(value),
    );
  }
}

String _$radioAppInForegroundHash() =>
    r'c475f316e132d0969807d572c03768631c0c7b18';

@ProviderFor(radioMicMemory)
final radioMicMemoryProvider = RadioMicMemoryProvider._();

final class RadioMicMemoryProvider
    extends $FunctionalProvider<RadioMicMemory, RadioMicMemory, RadioMicMemory>
    with $Provider<RadioMicMemory> {
  RadioMicMemoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'radioMicMemoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$radioMicMemoryHash();

  @$internal
  @override
  $ProviderElement<RadioMicMemory> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  RadioMicMemory create(Ref ref) {
    return radioMicMemory(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(RadioMicMemory value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<RadioMicMemory>(value),
    );
  }
}

String _$radioMicMemoryHash() => r'fdd0cdb6156d64406d96b3ae30044bbe55ac5558';

/// 경찰 팀 무전 연결 수명 (#697)
///
/// 출동 시각에 토큰을 받아 방에 들어가 마이크를 mute 상태로 올려 두고, 누르는 동안만 mute를 푼다.
/// 토큰은 수명의 70~90% 지점에서 다시 받는다 — 서버는 이 요청으로 자격을 다시 보고 사용 시간을 센다.

@ProviderFor(RadioSession)
final radioSessionProvider = RadioSessionFamily._();

/// 경찰 팀 무전 연결 수명 (#697)
///
/// 출동 시각에 토큰을 받아 방에 들어가 마이크를 mute 상태로 올려 두고, 누르는 동안만 mute를 푼다.
/// 토큰은 수명의 70~90% 지점에서 다시 받는다 — 서버는 이 요청으로 자격을 다시 보고 사용 시간을 센다.
final class RadioSessionProvider
    extends $NotifierProvider<RadioSession, RadioSessionState> {
  /// 경찰 팀 무전 연결 수명 (#697)
  ///
  /// 출동 시각에 토큰을 받아 방에 들어가 마이크를 mute 상태로 올려 두고, 누르는 동안만 mute를 푼다.
  /// 토큰은 수명의 70~90% 지점에서 다시 받는다 — 서버는 이 요청으로 자격을 다시 보고 사용 시간을 센다.
  RadioSessionProvider._({
    required RadioSessionFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'radioSessionProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$radioSessionHash();

  @override
  String toString() {
    return r'radioSessionProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  RadioSession create() => RadioSession();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(RadioSessionState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<RadioSessionState>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is RadioSessionProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$radioSessionHash() => r'6ad1abe424b3ba82a1be09e7833ad11cdcb94c95';

/// 경찰 팀 무전 연결 수명 (#697)
///
/// 출동 시각에 토큰을 받아 방에 들어가 마이크를 mute 상태로 올려 두고, 누르는 동안만 mute를 푼다.
/// 토큰은 수명의 70~90% 지점에서 다시 받는다 — 서버는 이 요청으로 자격을 다시 보고 사용 시간을 센다.

final class RadioSessionFamily extends $Family
    with
        $ClassFamilyOverride<
          RadioSession,
          RadioSessionState,
          RadioSessionState,
          RadioSessionState,
          int
        > {
  RadioSessionFamily._()
    : super(
        retry: null,
        name: r'radioSessionProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// 경찰 팀 무전 연결 수명 (#697)
  ///
  /// 출동 시각에 토큰을 받아 방에 들어가 마이크를 mute 상태로 올려 두고, 누르는 동안만 mute를 푼다.
  /// 토큰은 수명의 70~90% 지점에서 다시 받는다 — 서버는 이 요청으로 자격을 다시 보고 사용 시간을 센다.

  RadioSessionProvider call(int gameId) =>
      RadioSessionProvider._(argument: gameId, from: this);

  @override
  String toString() => r'radioSessionProvider';
}

/// 경찰 팀 무전 연결 수명 (#697)
///
/// 출동 시각에 토큰을 받아 방에 들어가 마이크를 mute 상태로 올려 두고, 누르는 동안만 mute를 푼다.
/// 토큰은 수명의 70~90% 지점에서 다시 받는다 — 서버는 이 요청으로 자격을 다시 보고 사용 시간을 센다.

abstract class _$RadioSession extends $Notifier<RadioSessionState> {
  late final _$args = ref.$arg as int;
  int get gameId => _$args;

  RadioSessionState build(int gameId);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<RadioSessionState, RadioSessionState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<RadioSessionState, RadioSessionState>,
              RadioSessionState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
