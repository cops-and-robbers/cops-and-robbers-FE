// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notice_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// `NoticeRemoteDataSource` Provider (Retrofit)

@ProviderFor(noticeRemoteDataSource)
final noticeRemoteDataSourceProvider = NoticeRemoteDataSourceProvider._();

/// `NoticeRemoteDataSource` Provider (Retrofit)

final class NoticeRemoteDataSourceProvider
    extends
        $FunctionalProvider<
          NoticeRemoteDataSource,
          NoticeRemoteDataSource,
          NoticeRemoteDataSource
        >
    with $Provider<NoticeRemoteDataSource> {
  /// `NoticeRemoteDataSource` Provider (Retrofit)
  NoticeRemoteDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticeRemoteDataSourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticeRemoteDataSourceHash();

  @$internal
  @override
  $ProviderElement<NoticeRemoteDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  NoticeRemoteDataSource create(Ref ref) {
    return noticeRemoteDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NoticeRemoteDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NoticeRemoteDataSource>(value),
    );
  }
}

String _$noticeRemoteDataSourceHash() =>
    r'e042c7ab2dedefb61a1f06c1b07ac9e074dd3989';

/// `NoticeRepository` Provider

@ProviderFor(noticeRepository)
final noticeRepositoryProvider = NoticeRepositoryProvider._();

/// `NoticeRepository` Provider

final class NoticeRepositoryProvider
    extends
        $FunctionalProvider<
          NoticeRepository,
          NoticeRepository,
          NoticeRepository
        >
    with $Provider<NoticeRepository> {
  /// `NoticeRepository` Provider
  NoticeRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticeRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticeRepositoryHash();

  @$internal
  @override
  $ProviderElement<NoticeRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  NoticeRepository create(Ref ref) {
    return noticeRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NoticeRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NoticeRepository>(value),
    );
  }
}

String _$noticeRepositoryHash() => r'b8e881aab7fde51dece5f7c05cf60fe46b0261b3';

/// 현재 선택된 카테고리 필터
///
/// `NoticesNotifier.build()`가 이 값을 watch 하므로, 값이 바뀌면 build가
/// 재실행되며 자동으로 0페이지부터 다시 조회된다 — 페이지 리셋 로직이 따로 없다.
/// 칩 UI는 이 provider를 직접 watch 해서 네트워크 응답을 기다리지 않고
/// 탭 즉시 선택 표시를 바꾼다.

@ProviderFor(SelectedNoticeCategory)
final selectedNoticeCategoryProvider = SelectedNoticeCategoryProvider._();

/// 현재 선택된 카테고리 필터
///
/// `NoticesNotifier.build()`가 이 값을 watch 하므로, 값이 바뀌면 build가
/// 재실행되며 자동으로 0페이지부터 다시 조회된다 — 페이지 리셋 로직이 따로 없다.
/// 칩 UI는 이 provider를 직접 watch 해서 네트워크 응답을 기다리지 않고
/// 탭 즉시 선택 표시를 바꾼다.
final class SelectedNoticeCategoryProvider
    extends $NotifierProvider<SelectedNoticeCategory, NoticeCategory> {
  /// 현재 선택된 카테고리 필터
  ///
  /// `NoticesNotifier.build()`가 이 값을 watch 하므로, 값이 바뀌면 build가
  /// 재실행되며 자동으로 0페이지부터 다시 조회된다 — 페이지 리셋 로직이 따로 없다.
  /// 칩 UI는 이 provider를 직접 watch 해서 네트워크 응답을 기다리지 않고
  /// 탭 즉시 선택 표시를 바꾼다.
  SelectedNoticeCategoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'selectedNoticeCategoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$selectedNoticeCategoryHash();

  @$internal
  @override
  SelectedNoticeCategory create() => SelectedNoticeCategory();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NoticeCategory value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NoticeCategory>(value),
    );
  }
}

String _$selectedNoticeCategoryHash() =>
    r'6b749d9d3f2fadacf45391e181dae73bbf197f8f';

/// 현재 선택된 카테고리 필터
///
/// `NoticesNotifier.build()`가 이 값을 watch 하므로, 값이 바뀌면 build가
/// 재실행되며 자동으로 0페이지부터 다시 조회된다 — 페이지 리셋 로직이 따로 없다.
/// 칩 UI는 이 provider를 직접 watch 해서 네트워크 응답을 기다리지 않고
/// 탭 즉시 선택 표시를 바꾼다.

abstract class _$SelectedNoticeCategory extends $Notifier<NoticeCategory> {
  NoticeCategory build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<NoticeCategory, NoticeCategory>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<NoticeCategory, NoticeCategory>,
              NoticeCategory,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// 공지사항 목록 페이지 상태 관리 Notifier
///
/// 페이지 사이즈는 10으로 고정. 페이지 변경 시 `copyWithPrevious`로 이전
/// 데이터를 보존해 화면 깜빡임을 방지한다.

@ProviderFor(NoticesNotifier)
final noticesProvider = NoticesNotifierProvider._();

/// 공지사항 목록 페이지 상태 관리 Notifier
///
/// 페이지 사이즈는 10으로 고정. 페이지 변경 시 `copyWithPrevious`로 이전
/// 데이터를 보존해 화면 깜빡임을 방지한다.
final class NoticesNotifierProvider
    extends $AsyncNotifierProvider<NoticesNotifier, NoticePageEntity> {
  /// 공지사항 목록 페이지 상태 관리 Notifier
  ///
  /// 페이지 사이즈는 10으로 고정. 페이지 변경 시 `copyWithPrevious`로 이전
  /// 데이터를 보존해 화면 깜빡임을 방지한다.
  NoticesNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticesNotifierHash();

  @$internal
  @override
  NoticesNotifier create() => NoticesNotifier();
}

String _$noticesNotifierHash() => r'e42d1d2ab4705cc5c5a37ce106507b139a12c15a';

/// 공지사항 목록 페이지 상태 관리 Notifier
///
/// 페이지 사이즈는 10으로 고정. 페이지 변경 시 `copyWithPrevious`로 이전
/// 데이터를 보존해 화면 깜빡임을 방지한다.

abstract class _$NoticesNotifier extends $AsyncNotifier<NoticePageEntity> {
  FutureOr<NoticePageEntity> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<NoticePageEntity>, NoticePageEntity>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<NoticePageEntity>, NoticePageEntity>,
              AsyncValue<NoticePageEntity>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// 홈 공지 아이콘의 "새 공지" 배지
///
/// 서버는 읽음 상태를 들지 않는다 — 공지는 전원에게 같은 내용이라 앱이 마지막으로
/// 본 공지 id만 기기에 저장해 비교한다(브레인 DEC-0038). 재설치하면 저장값이 사라져
/// 옛 공지에 배지가 한 번 뜨는 것은 감수한다.
///
/// 홈이 셸에서 계속 watch하므로 `keepAlive`를 쓰지 않는다. 다시 받는 시점은 홈이
/// 정한다(탭 복귀·앱 복귀).

@ProviderFor(HasNewNotice)
final hasNewNoticeProvider = HasNewNoticeProvider._();

/// 홈 공지 아이콘의 "새 공지" 배지
///
/// 서버는 읽음 상태를 들지 않는다 — 공지는 전원에게 같은 내용이라 앱이 마지막으로
/// 본 공지 id만 기기에 저장해 비교한다(브레인 DEC-0038). 재설치하면 저장값이 사라져
/// 옛 공지에 배지가 한 번 뜨는 것은 감수한다.
///
/// 홈이 셸에서 계속 watch하므로 `keepAlive`를 쓰지 않는다. 다시 받는 시점은 홈이
/// 정한다(탭 복귀·앱 복귀).
final class HasNewNoticeProvider
    extends $AsyncNotifierProvider<HasNewNotice, bool> {
  /// 홈 공지 아이콘의 "새 공지" 배지
  ///
  /// 서버는 읽음 상태를 들지 않는다 — 공지는 전원에게 같은 내용이라 앱이 마지막으로
  /// 본 공지 id만 기기에 저장해 비교한다(브레인 DEC-0038). 재설치하면 저장값이 사라져
  /// 옛 공지에 배지가 한 번 뜨는 것은 감수한다.
  ///
  /// 홈이 셸에서 계속 watch하므로 `keepAlive`를 쓰지 않는다. 다시 받는 시점은 홈이
  /// 정한다(탭 복귀·앱 복귀).
  HasNewNoticeProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'hasNewNoticeProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$hasNewNoticeHash();

  @$internal
  @override
  HasNewNotice create() => HasNewNotice();
}

String _$hasNewNoticeHash() => r'977b8a799690162e735fe8f1d1d86d3e34098b33';

/// 홈 공지 아이콘의 "새 공지" 배지
///
/// 서버는 읽음 상태를 들지 않는다 — 공지는 전원에게 같은 내용이라 앱이 마지막으로
/// 본 공지 id만 기기에 저장해 비교한다(브레인 DEC-0038). 재설치하면 저장값이 사라져
/// 옛 공지에 배지가 한 번 뜨는 것은 감수한다.
///
/// 홈이 셸에서 계속 watch하므로 `keepAlive`를 쓰지 않는다. 다시 받는 시점은 홈이
/// 정한다(탭 복귀·앱 복귀).

abstract class _$HasNewNotice extends $AsyncNotifier<bool> {
  FutureOr<bool> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<bool>, bool>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<bool>, bool>,
              AsyncValue<bool>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
