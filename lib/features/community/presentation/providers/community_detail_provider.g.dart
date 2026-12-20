// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'community_detail_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// 모집글 상세 상태 관리 Notifier

@ProviderFor(CommunityDetailNotifier)
final communityDetailProvider = CommunityDetailNotifierFamily._();

/// 모집글 상세 상태 관리 Notifier
final class CommunityDetailNotifierProvider
    extends
        $AsyncNotifierProvider<CommunityDetailNotifier, CommunityDetailState> {
  /// 모집글 상세 상태 관리 Notifier
  CommunityDetailNotifierProvider._({
    required CommunityDetailNotifierFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'communityDetailProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$communityDetailNotifierHash();

  @override
  String toString() {
    return r'communityDetailProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  CommunityDetailNotifier create() => CommunityDetailNotifier();

  @override
  bool operator ==(Object other) {
    return other is CommunityDetailNotifierProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$communityDetailNotifierHash() =>
    r'55c91b32ffc5a91428e3bd80edbaef251666c764';

/// 모집글 상세 상태 관리 Notifier

final class CommunityDetailNotifierFamily extends $Family
    with
        $ClassFamilyOverride<
          CommunityDetailNotifier,
          AsyncValue<CommunityDetailState>,
          CommunityDetailState,
          FutureOr<CommunityDetailState>,
          int
        > {
  CommunityDetailNotifierFamily._()
    : super(
        retry: null,
        name: r'communityDetailProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// 모집글 상세 상태 관리 Notifier

  CommunityDetailNotifierProvider call(int postId) =>
      CommunityDetailNotifierProvider._(argument: postId, from: this);

  @override
  String toString() => r'communityDetailProvider';
}

/// 모집글 상세 상태 관리 Notifier

abstract class _$CommunityDetailNotifier
    extends $AsyncNotifier<CommunityDetailState> {
  late final _$args = ref.$arg as int;
  int get postId => _$args;

  FutureOr<CommunityDetailState> build(int postId);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<AsyncValue<CommunityDetailState>, CommunityDetailState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<CommunityDetailState>,
                CommunityDetailState
              >,
              AsyncValue<CommunityDetailState>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
