// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// ChatStompDatasource Provider (싱글톤)

@ProviderFor(chatStompDatasource)
final chatStompDatasourceProvider = ChatStompDatasourceProvider._();

/// ChatStompDatasource Provider (싱글톤)

final class ChatStompDatasourceProvider
    extends
        $FunctionalProvider<
          ChatStompDatasource,
          ChatStompDatasource,
          ChatStompDatasource
        >
    with $Provider<ChatStompDatasource> {
  /// ChatStompDatasource Provider (싱글톤)
  ChatStompDatasourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'chatStompDatasourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$chatStompDatasourceHash();

  @$internal
  @override
  $ProviderElement<ChatStompDatasource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ChatStompDatasource create(Ref ref) {
    return chatStompDatasource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ChatStompDatasource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ChatStompDatasource>(value),
    );
  }
}

String _$chatStompDatasourceHash() =>
    r'86264d738ae93310d0d14f3470deb7e113e83ae3';

/// 채팅 상태 관리 Notifier
///
/// STOMP 연결/구독/발행/에러 처리를 관리합니다.
/// GamePage 진입 시 [connectAndSubscribe]를 호출하고,
/// 이탈 시 [disconnectChat]을 호출합니다.

@ProviderFor(ChatNotifier)
final chatProvider = ChatNotifierProvider._();

/// 채팅 상태 관리 Notifier
///
/// STOMP 연결/구독/발행/에러 처리를 관리합니다.
/// GamePage 진입 시 [connectAndSubscribe]를 호출하고,
/// 이탈 시 [disconnectChat]을 호출합니다.
final class ChatNotifierProvider
    extends $NotifierProvider<ChatNotifier, ChatState> {
  /// 채팅 상태 관리 Notifier
  ///
  /// STOMP 연결/구독/발행/에러 처리를 관리합니다.
  /// GamePage 진입 시 [connectAndSubscribe]를 호출하고,
  /// 이탈 시 [disconnectChat]을 호출합니다.
  ChatNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'chatProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$chatNotifierHash();

  @$internal
  @override
  ChatNotifier create() => ChatNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ChatState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ChatState>(value),
    );
  }
}

String _$chatNotifierHash() => r'876d08698d631bfccead015ebcac1da33adddc93';

/// 채팅 상태 관리 Notifier
///
/// STOMP 연결/구독/발행/에러 처리를 관리합니다.
/// GamePage 진입 시 [connectAndSubscribe]를 호출하고,
/// 이탈 시 [disconnectChat]을 호출합니다.

abstract class _$ChatNotifier extends $Notifier<ChatState> {
  ChatState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<ChatState, ChatState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ChatState, ChatState>,
              ChatState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
