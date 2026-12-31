// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ad_ticket_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// 대기방에서 광고를 보고 티켓을 받는 흐름 (#816)
///
/// 티켓은 구글의 시청 알림을 받은 서버가 넣는다. 앱은 늘어났는지 확인만 한다.

@ProviderFor(AdTicket)
final adTicketProvider = AdTicketFamily._();

/// 대기방에서 광고를 보고 티켓을 받는 흐름 (#816)
///
/// 티켓은 구글의 시청 알림을 받은 서버가 넣는다. 앱은 늘어났는지 확인만 한다.
final class AdTicketProvider
    extends $NotifierProvider<AdTicket, AdTicketPhase> {
  /// 대기방에서 광고를 보고 티켓을 받는 흐름 (#816)
  ///
  /// 티켓은 구글의 시청 알림을 받은 서버가 넣는다. 앱은 늘어났는지 확인만 한다.
  AdTicketProvider._({
    required AdTicketFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'adTicketProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$adTicketHash();

  @override
  String toString() {
    return r'adTicketProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  AdTicket create() => AdTicket();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AdTicketPhase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AdTicketPhase>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is AdTicketProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$adTicketHash() => r'e40f5dada0e9e39c227f6f7713f63831d97c174e';

/// 대기방에서 광고를 보고 티켓을 받는 흐름 (#816)
///
/// 티켓은 구글의 시청 알림을 받은 서버가 넣는다. 앱은 늘어났는지 확인만 한다.

final class AdTicketFamily extends $Family
    with
        $ClassFamilyOverride<
          AdTicket,
          AdTicketPhase,
          AdTicketPhase,
          AdTicketPhase,
          int
        > {
  AdTicketFamily._()
    : super(
        retry: null,
        name: r'adTicketProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// 대기방에서 광고를 보고 티켓을 받는 흐름 (#816)
  ///
  /// 티켓은 구글의 시청 알림을 받은 서버가 넣는다. 앱은 늘어났는지 확인만 한다.

  AdTicketProvider call(int gameId) =>
      AdTicketProvider._(argument: gameId, from: this);

  @override
  String toString() => r'adTicketProvider';
}

/// 대기방에서 광고를 보고 티켓을 받는 흐름 (#816)
///
/// 티켓은 구글의 시청 알림을 받은 서버가 넣는다. 앱은 늘어났는지 확인만 한다.

abstract class _$AdTicket extends $Notifier<AdTicketPhase> {
  late final _$args = ref.$arg as int;
  int get gameId => _$args;

  AdTicketPhase build(int gameId);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AdTicketPhase, AdTicketPhase>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AdTicketPhase, AdTicketPhase>,
              AdTicketPhase,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
