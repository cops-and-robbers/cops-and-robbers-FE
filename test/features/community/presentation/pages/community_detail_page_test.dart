import 'package:cops_and_robbers/core/errors/app_exception.dart';
import 'package:cops_and_robbers/features/auth/presentation/providers/auth_provider.dart';
import 'package:cops_and_robbers/features/community/domain/entities/community_comment_entity.dart';
import 'package:cops_and_robbers/features/community/domain/entities/community_post_entity.dart';
import 'package:cops_and_robbers/features/community/domain/repositories/community_comment_repository.dart';
import 'package:cops_and_robbers/features/community/domain/repositories/community_reaction_repository.dart';
import 'package:cops_and_robbers/features/community/domain/entities/community_post_status.dart';
import 'package:cops_and_robbers/features/community/presentation/pages/community_detail_page.dart';
import 'package:cops_and_robbers/features/community/presentation/widgets/community_comment_list.dart';
import 'package:cops_and_robbers/features/community/presentation/widgets/community_menu_button.dart';
import 'package:cops_and_robbers/features/community/presentation/widgets/community_post_menu.dart';
import 'package:cops_and_robbers/features/community/presentation/providers/community_provider.dart';
import 'package:cops_and_robbers/core/widgets/buttons/app_button.dart';
import 'package:cops_and_robbers/features/report/data/datasources/report_remote_datasource.dart';
import 'package:cops_and_robbers/features/report/data/models/report_request_model.dart';
import 'package:cops_and_robbers/features/report/data/repositories/report_repository_impl.dart';
import 'package:cops_and_robbers/features/report/domain/report_target.dart';
import 'package:cops_and_robbers/features/report/presentation/pages/report_category_page.dart';
import 'package:cops_and_robbers/features/report/presentation/providers/report_provider.dart';
import 'package:cops_and_robbers/router/route_paths.dart';
import 'package:cops_and_robbers/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

import '../../community_fakes.dart';

const _postId = 7;

const _region = '서울특별시 광진구 화양동';
const _placeName = '어린이대공원 정문';

/// 화면에 보이는 라벨 — `region · placeName`.
const _label = '$_region · $_placeName';

/// 복사돼야 하는 값 — 번지까지 붙은 지번 주소.
const _lotAddress = '서울특별시 광진구 화양동 164-2';

CommunityPostEntity _post({
  String? address,
  String? region = _region,
  CommunityPostStatus status = CommunityPostStatus.recruiting,
  int likeCount = 0,
  bool isLiked = false,
  int writerId = 1,
  CommunityPostNotificationSetting? notificationSetting,
}) => CommunityPostEntity(
  id: _postId,
  writerId: writerId,
  title: '같이 하실 분',
  content: '본문',
  meetingAt: DateTime(2026, 9, 10, 18),
  latitude: 37.5502,
  longitude: 127.0736,
  maxParticipants: 10,
  status: status,
  createdAt: DateTime(2026, 8, 20),
  region: region,
  placeName: _placeName,
  address: address,
  likeCount: likeCount,
  isLiked: isLiked,
  scrapCount: 0,
  isScrapped: false,
  notificationSetting: notificationSetting,
);

/// 본문 조회와 작성자 동작(마감·삭제)에 응답하는 Repository.
///
/// [getFailure]·[writeFailure]로 서버 거절을 주입한다 — 다른 사용자가 먼저 글을
/// 지운 상황(404 `POST_NOT_FOUND`)을 재현하는 통로다.
class _DetailRepository
    with CommunityRepositoryListStubs, CommunityRepositoryDetailStubs {
  _DetailRepository(
    this.post, {
    this.getFailure,
    this.writeFailure,
    this.notificationError,
  });

  final CommunityPostEntity post;
  final AppException? getFailure;
  final AppException? writeFailure;

  /// 알림 설정 저장을 거절하고 싶을 때. 롤백 테스트의 통로.
  final AppException? notificationError;
  ({bool comment, bool reply})? lastNotificationSetting;

  @override
  Future<CommunityPostEntity> getPost(int postId) async {
    if (getFailure != null) throw getFailure!;
    return post;
  }

  @override
  Future<CommunityPostEntity> updateStatus({
    required int postId,
    required CommunityPostStatus status,
  }) async {
    if (writeFailure != null) throw writeFailure!;
    return post.copyWith(status: status);
  }

  @override
  Future<void> deletePost(int postId) async {
    if (writeFailure != null) throw writeFailure!;
  }

  @override
  Future<void> updateNotificationSetting({
    required int postId,
    required bool commentNotificationsEnabled,
    required bool replyNotificationsEnabled,
  }) async {
    lastNotificationSetting = (
      comment: commentNotificationsEnabled,
      reply: replyNotificationsEnabled,
    );
    if (notificationError == null) return;
    // 실패만 한 틱 늦춘다 — `_FakeReactionRepository._respond`와 같은 이유.
    await Future<void>.delayed(const Duration(milliseconds: 1));
    throw notificationError!;
  }
}

/// 남이 이미 지운 글을 만졌을 때 서버가 주는 응답 (404 `POST_NOT_FOUND`).
const _gone = ServerException(
  message: 'not found',
  messageKey: 'errorTemporaryRetry',
  code: 'POST_NOT_FOUND',
);

Widget _wrap(_DetailRepository repo) =>
    _app(repo, const CommunityDetailPage(postId: _postId));

/// 상세를 push로 열어, 사라진 글을 만났을 때 실제로 닫히는지 볼 수 있게
/// 아래에 목록 자리를 하나 깔아 둔다.
Widget _wrapPushedDetail(_DetailRepository repo) => _app(
  repo,
  Builder(
    builder: (context) => Scaffold(
      body: Center(
        child: GestureDetector(
          onTap: () => Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => const CommunityDetailPage(postId: _postId),
            ),
          ),
          child: const Text('상세 열기'),
        ),
      ),
    ),
  ),
);

/// 댓글은 실서버로 옮겨 갔다. 덮지 않으면 Retrofit이 실제 Dio를 타므로,
/// 이 화면과 무관한 이유로 깨진다. 기본 목록은 예전 메모리 목이 심던 것과 같은
/// 모양(원댓글 + 답글 한 겹)이라 답글 모드 테스트가 그대로 성립한다.
class _FakeCommentRepository implements CommunityCommentRepository {
  _FakeCommentRepository({
    List<CommunityCommentEntity>? comments,
    this.replyError,
  }) : comments = comments ?? _defaultComments();

  List<CommunityCommentEntity> comments;

  /// 대댓글 알림 저장을 거절하고 싶을 때. 롤백 테스트의 통로.
  final AppException? replyError;
  ({int commentId, bool enabled})? lastReplySetting;

  static List<CommunityCommentEntity> _defaultComments() => [
    CommunityCommentEntity(
      id: 1,
      writerId: 101,
      writerNickname: '날쌘도둑',
      writerProfileIconId: 2,
      content: '저 참여하고 싶어요! 초보도 괜찮나요?',
      createdAt: DateTime.now().subtract(const Duration(hours: 3)),
      replies: [
        CommunityCommentEntity(
          id: 2,
          parentId: 1,
          writerId: 7,
          writerNickname: '무서운경찰관',
          writerProfileIconId: 1,
          content: '그럼요, 규칙은 현장에서 알려드려요',
          createdAt: DateTime.now().subtract(const Duration(hours: 2)),
        ),
      ],
    ),
  ];

  @override
  Future<List<CommunityCommentEntity>> getComments(int postId) async =>
      comments;

  @override
  Future<CommunityCommentEntity> addComment({
    required int postId,
    required String content,
    int? parentId,
  }) async => CommunityCommentEntity(
    id: 999,
    parentId: parentId,
    writerId: 1,
    writerNickname: '나',
    writerProfileIconId: 1,
    content: content,
    createdAt: DateTime.now(),
  );

  @override
  Future<void> deleteComment(int commentId) async {
    comments = const [];
  }

  @override
  Future<void> updateReplyNotification({
    required int commentId,
    required bool enabled,
  }) async {
    lastReplySetting = (commentId: commentId, enabled: enabled);
    if (replyError == null) return;
    // 실패만 한 틱 늦춘다 — `_FakeReactionRepository._respond`와 같은 이유.
    await Future<void>.delayed(const Duration(milliseconds: 1));
    throw replyError!;
  }
}

/// 좋아요·스크랩 반응 Repository. [error]가 있으면 매번 그 예외를 던진다 —
/// 롤백 테스트가 서버 거절을 재현하는 통로다.
class _FakeReactionRepository implements CommunityReactionRepository {
  _FakeReactionRepository({this.error});

  final AppException? error;

  @override
  Future<void> like(int postId) => _respond();

  @override
  Future<void> unlike(int postId) => _respond();

  @override
  Future<void> scrap(int postId) => _respond();

  @override
  Future<void> unscrap(int postId) => _respond();

  Future<void> _respond() async {
    if (error == null) return;
    // 실패만 한 틱 늦춘다. 지연 없이 즉시 던지면 낙관적 갱신과 롤백이 같은
    // 마이크로태스크 틱에 몰려 처리돼, 첫 pump()에서 이미 롤백까지 끝난 상태가
    // 그려진다 — "뒤집혔다 돌아옴"과 "애초에 안 뒤집힘"을 테스트가 구분할 수
    // 없게 된다. 성공 경로까지 늦추면 되돌릴 상태가 없어 의미도 없을뿐더러,
    // pump() 한 번으로 끝나고 settle하지 않는 성공 테스트에 이 타이머가 그대로
    // 남아 "A Timer is still pending"으로 깨진다.
    await Future<void>.delayed(const Duration(milliseconds: 1));
    throw error!;
  }
}

/// 신고 API는 HTTP 경계만 대역으로 세운다 — Repository와 신고 화면은 진짜 코드가 돈다.
class _FakeReportDataSource implements ReportRemoteDataSource {
  CommunityCommentReportRequestModel? lastRequest;

  @override
  Future<void> reportCommunityComment(
    CommunityCommentReportRequestModel request,
  ) async => lastRequest = request;

  @override
  dynamic noSuchMethod(Invocation invocation) => throw UnimplementedError();
}

Widget _app(
  _DetailRepository repo,
  Widget home, {
  AppException? reactionError,
  int? currentUserId = 1,
  _FakeCommentRepository? commentRepository,
  Locale locale = const Locale('ko'),
  ReportRemoteDataSource? reportDataSource,
}) => ProviderScope(
  overrides: [
    if (reportDataSource != null)
      reportRepositoryProvider.overrideWithValue(
        ReportRepositoryImpl(reportDataSource),
      ),
    communityRepositoryProvider.overrideWithValue(repo),
    communityCommentRepositoryProvider.overrideWithValue(
      commentRepository ?? _FakeCommentRepository(),
    ),
    communityReactionRepositoryProvider.overrideWithValue(
      _FakeReactionRepository(error: reactionError),
    ),
    // 더보기 메뉴가 로그인 사용자 id를 watch 한다. 덮지 않으면 실제 AuthNotifier가
    // Firebase까지 끌고 들어와, 이 화면과 무관한 이유로 깨진다.
    currentUserIdProvider.overrideWithValue(currentUserId),
  ],
  child: ScreenUtilInit(
    designSize: const Size(393, 852),
    builder: (_, _) => MaterialApp(
      locale: locale,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      home: home,
    ),
  ),
);

/// 복사 스낵바가 스스로 사라질 때까지 기다린다.
///
/// 3초 타이머를 남긴 채 테스트가 끝나면 "A Timer is still pending"으로 깨진다 —
/// 스낵바는 Overlay라 화면 dispose로는 정리되지 않는다.
Future<void> _letSnackbarExpire(WidgetTester tester) async {
  await tester.pump(const Duration(seconds: 3));
  await tester.pumpAndSettle();
}

/// 상세를 띄우고 초기 로딩이 끝날 때까지 기다린다. 응답한 Repository를 돌려준다 —
/// 서버로 무엇을 보냈는지 확인하는 테스트가 쓴다.
Future<_DetailRepository> _pumpDetail(
  WidgetTester tester, {
  required CommunityPostEntity post,
  AppException? reactionError,
  AppException? notificationError,
  int? currentUserId = 1,
  _FakeCommentRepository? commentRepository,
}) async {
  final repo = _DetailRepository(post, notificationError: notificationError);
  await tester.pumpWidget(
    _app(
      repo,
      const CommunityDetailPage(postId: _postId),
      reactionError: reactionError,
      currentUserId: currentUserId,
      commentRepository: commentRepository,
    ),
  );
  await tester.pumpAndSettle();
  return repo;
}

/// 앱바의 더보기(⋯) 메뉴를 연다.
Future<void> _openPostMenu(WidgetTester tester) async {
  await tester.tap(find.byType(CommunityPostMenu));
  await tester.pumpAndSettle();
}

/// 본문이 [content]인 댓글 타일의 더보기(⋯) 버튼. 타일은 본문 Text의 가장 가까운
/// Container다 — 답글 타일의 ↳ 아이콘 Padding은 형제라 걸리지 않는다.
Finder _commentMenu(String content) => find.descendant(
  of: find
      .ancestor(of: find.text(content), matching: find.byType(Container))
      .first,
  matching: find.byType(CommunityMenuButton),
);

CommunityCommentEntity _myComment({
  int id = 5,
  int? parentId,
  String content = '내 댓글',
  bool replyNotificationsEnabled = true,
  List<CommunityCommentEntity> replies = const [],
}) => CommunityCommentEntity(
  id: id,
  parentId: parentId,
  writerId: 1,
  writerNickname: '나',
  writerProfileIconId: 1,
  content: content,
  createdAt: DateTime(2026, 8, 27),
  replyNotificationsEnabled: replyNotificationsEnabled,
  replies: replies,
);

/// 열린 더보기 메뉴를 배리어 탭으로 닫는다 — 항목을 눌러 닫으면 그 동작이 또 실행된다.
Future<void> _closeMenu(WidgetTester tester) async {
  await tester.tapAt(const Offset(20, 700));
  await tester.pumpAndSettle();
}

/// 상세를 띄우고 [label]이 적힌 장소 행을 탭한다.
Future<void> _tapLocation(
  WidgetTester tester,
  _DetailRepository repo, {
  String label = _label,
}) async {
  await tester.pumpWidget(_wrap(repo));
  await tester.pumpAndSettle();

  await tester.tap(find.text(label));
  await tester.pumpAndSettle();
  await _letSnackbarExpire(tester);
}

void main() {
  /// 클립보드는 플랫폼 채널이라 테스트에서 실물이 없다. 담긴 값을 보려면
  /// 채널을 가로채는 수밖에 없다.
  late List<String> copied;

  setUp(() {
    copied = [];
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(SystemChannels.platform, (call) async {
          if (call.method == 'Clipboard.setData') {
            copied.add((call.arguments as Map)['text'] as String);
          }
          return null;
        });
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(SystemChannels.platform, null);
  });

  group('CommunityDetailPage 댓글 신고', () {
    // 남이 단 답글을 신고하면 원댓글이 아니라 그 답글의 id가 나가야 한다.
    testWidgets('sends_the_tapped_reply_id_when_a_category_is_submitted', (
      tester,
    ) async {
      // 기본 800x600에서는 답글이 화면 아래에 있어 탭이 닿지 않는다.
      tester.view.physicalSize = const Size(393, 852);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final dataSource = _FakeReportDataSource();
      final router = GoRouter(
        routes: [
          GoRoute(
            path: '/',
            builder: (_, _) => const CommunityDetailPage(postId: _postId),
          ),
          GoRoute(
            path: RoutePaths.report,
            builder: (_, state) => ReportCategoryPage(
              target: (state.extra! as ReportArgs).target,
            ),
          ),
        ],
      );
      await tester.pumpWidget(
        _app(
          _DetailRepository(_post(writerId: 101)),
          Router.withConfig(config: router),
          reportDataSource: dataSource,
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(_commentMenu('그럼요, 규칙은 현장에서 알려드려요'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('신고하기'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('욕설/비하'));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(AppButton, '신고하기'));
      await tester.pumpAndSettle();

      expect(
        dataSource.lastRequest,
        const CommunityCommentReportRequestModel(
          commentId: 2,
          reportType: 'VERBAL_ABUSE',
        ),
      );
      expect(find.text('신고가 접수되었어요'), findsOneWidget);
      await _letSnackbarExpire(tester);
    });
  });

  group('CommunityDetailPage 장소 복사', () {
    testWidgets('copies_lot_address_not_the_displayed_label_when_tapped', (
      tester,
    ) async {
      final repo = _DetailRepository(_post(address: _lotAddress));

      await _tapLocation(tester, repo);

      // 화면에 보이는 건 동 단위 라벨, 담기는 건 번지까지 붙은 주소다.
      expect(find.text(_label), findsOneWidget);
      expect(copied, [_lotAddress]);
    });

    testWidgets('copies_region_only_when_server_omits_the_lot_address', (
      tester,
    ) async {
      // 백엔드가 아직 address를 안 싣는 동안의 동작. 장소명은 빼고 지역만 담는다 —
      // "화양동 · 어린이대공원 정문"을 지도 앱에 붙여넣으면 검색이 깨진다.
      final repo = _DetailRepository(_post());

      await _tapLocation(tester, repo);

      expect(copied, [_region]);
    });

    testWidgets('copies_place_name_when_reverse_geocoding_left_no_region', (
      tester,
    ) async {
      final repo = _DetailRepository(_post(region: null));

      await _tapLocation(tester, repo, label: _placeName);

      expect(copied, [_placeName]);
    });
  });

  group('CommunityDetailPage 사라진 글', () {
    testWidgets('shows_deleted_notice_without_retry_when_the_post_is_gone', (
      tester,
    ) async {
      // 남이 먼저 지운 글의 링크로 들어온 경우. "다시 시도"는 몇 번을 눌러도
      // 404라 사용자를 화면에 가둔다 — 나가는 길을 줘야 한다.
      await tester.pumpWidget(
        _wrap(_DetailRepository(_post(), getFailure: _gone)),
      );
      await tester.pumpAndSettle();

      expect(find.text('이미 삭제된 모집글이에요'), findsOneWidget);
      expect(find.text('다시 시도'), findsNothing);
      expect(find.text('목록으로 돌아가기'), findsOneWidget);
      // 사라진 글에는 손댈 메뉴가 없다.
      expect(find.byType(CommunityPostMenu), findsNothing);
    });

    testWidgets('leaves_the_detail_when_marking_completed_finds_it_gone', (
      tester,
    ) async {
      // 상세를 보고 있는 사이 작성자가 글을 지운 경우. 알리기만 하고 화면에
      // 남겨 두면 무엇을 눌러도 실패하는 유령 화면이 된다.
      await tester.pumpWidget(
        _wrapPushedDetail(_DetailRepository(_post(), writeFailure: _gone)),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('상세 열기'));
      await tester.pumpAndSettle();

      await tester.tap(find.byType(CommunityPostMenu));
      await tester.pumpAndSettle();
      await tester.tap(find.text('마감하기'));
      await tester.pumpAndSettle();

      expect(find.byType(CommunityDetailPage), findsNothing);
      expect(find.text('이미 삭제된 모집글이에요'), findsOneWidget);

      await _letSnackbarExpire(tester);
    });
  });

  group('CommunityDetailPage 종료 상태', () {
    testWidgets('hides_status_toggle_in_detail_menu_when_post_is_ended', (
      tester,
    ) async {
      // 종료 글은 상태를 바꿔도 서버가 조회 시 다시 ENDED로 판정한다 — 메뉴
      // 자체에서 상태 변경 항목을 감춰야 눌러도 아무 일 없는 버그처럼 보이지 않는다.
      await tester.pumpWidget(
        _wrapPushedDetail(
          _DetailRepository(_post(status: CommunityPostStatus.ended)),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('상세 열기'));
      await tester.pumpAndSettle();

      await tester.tap(find.byType(CommunityPostMenu));
      await tester.pumpAndSettle();

      // 수정·삭제는 그대로, 상태 변경(마감하기/다시 모집하기)만 사라진다.
      expect(find.text('수정하기'), findsOneWidget);
      expect(find.text('삭제하기'), findsOneWidget);
      expect(find.text('마감하기'), findsNothing);
      expect(find.text('다시 모집하기'), findsNothing);
    });
  });

  group('CommunityDetailPage 답글 모드', () {
    /// 첫 댓글의 답글(말풍선) 버튼을 누른다.
    ///
    /// 댓글은 화면 한참 아래라 그냥 tap하면 좌표가 뷰포트 밖이라 빗나간다.
    Future<void> tapReply(WidgetTester tester) async {
      final button = find.byKey(CommunityCommentList.replyButtonKey).first;
      await tester.ensureVisible(button);
      await tester.pumpAndSettle();
      await tester.tap(button);
      await tester.pumpAndSettle();
    }

    testWidgets('marks_reply_mode_without_a_banner_when_reply_is_tapped', (
      tester,
    ) async {
      await tester.pumpWidget(_wrap(_DetailRepository(_post())));
      await tester.pumpAndSettle();

      await tapReply(tester);

      // 안내 배너 없이 힌트 문구와 대상 댓글 하이라이트로만 알린다 — 배너는
      // 입력창 위 한 줄을 늘 차지해 정작 댓글을 밀어냈다.
      expect(find.text('대댓글을 남겨보세요'), findsOneWidget);
      expect(find.textContaining('답글 남기는 중'), findsNothing);
    });

    testWidgets('clears_the_reply_target_when_the_body_is_tapped', (
      tester,
    ) async {
      // 배너의 ×를 없앴으니 빠져나갈 길이 있어야 한다 — 본문 빈 곳을 누르면
      // 풀린다.
      await tester.pumpWidget(_wrap(_DetailRepository(_post())));
      await tester.pumpAndSettle();

      await tapReply(tester);
      expect(find.text('대댓글을 남겨보세요'), findsOneWidget);

      // 글 본문 — 아무 동작도 걸려 있지 않은 영역이다. 답글 버튼을 누르느라
      // 아래로 스크롤한 상태라 다시 올려야 좌표가 뷰포트 안에 든다.
      await tester.ensureVisible(find.text('본문'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('본문'));
      await tester.pumpAndSettle();

      expect(find.text('댓글을 남겨보세요'), findsOneWidget);
      expect(find.text('대댓글을 남겨보세요'), findsNothing);
    });

    testWidgets('drops_the_keyboard_when_the_body_is_tapped', (tester) async {
      // 대댓글 달기는 입력창에 포커스를 준다. 본문을 눌러 빠져나올 때 키보드가
      // 남아 있으면 화면 절반이 가려진 채로 글을 읽게 된다.
      await tester.pumpWidget(_wrap(_DetailRepository(_post())));
      await tester.pumpAndSettle();

      await tapReply(tester);
      expect(_commentFieldHasFocus(tester), isTrue);

      await tester.ensureVisible(find.text('본문'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('본문'));
      await tester.pumpAndSettle();

      expect(_commentFieldHasFocus(tester), isFalse);
    });
  });

  group('CommunityDetailPage 좋아요', () {
    testWidgets('flips_the_heart_before_the_server_answers', (tester) async {
      // 낙관적 갱신 — 응답을 기다리지 않고 먼저 뒤집는다.
      await _pumpDetail(tester, post: _post(likeCount: 6, isLiked: false));

      await tester.tap(find.byKey(const Key('community_detail_like')));
      await tester.pump();

      expect(find.text('7'), findsOneWidget);
    });

    testWidgets('rolls_the_heart_back_when_the_server_rejects', (tester) async {
      await _pumpDetail(
        tester,
        post: _post(likeCount: 6, isLiked: false),
        reactionError: ServerException(message: 'x', messageKey: 'y'),
      );

      await tester.tap(find.byKey(const Key('community_detail_like')));
      await tester.pump();

      // 뒤집혔다가 돌아오는지 확인하려면 뒤집힌 중간 상태부터 잡아야 한다 —
      // 안 그러면 "애초에 안 뒤집힘"과 구분이 안 된다.
      expect(find.text('7'), findsOneWidget);

      await tester.pumpAndSettle();

      expect(find.text('6'), findsOneWidget);

      // 실패는 스낵바로도 알린다 — 3초 타이머가 남은 채 테스트가 끝나면
      // "A Timer is still pending"으로 깨진다 (위 _letSnackbarExpire 참고).
      await _letSnackbarExpire(tester);
    });
  });

  group('CommunityDetailPage 이 글 알림', () {
    const on = CommunityPostNotificationSetting(
      commentNotificationsEnabled: true,
      replyNotificationsEnabled: false,
    );
    const off = CommunityPostNotificationSetting(
      commentNotificationsEnabled: false,
      replyNotificationsEnabled: false,
    );

    testWidgets('offers_turn_off_when_notifications_are_on', (tester) async {
      await _pumpDetail(tester, post: _post(notificationSetting: on));

      await _openPostMenu(tester);

      expect(find.text('알림 끄기'), findsOneWidget);
      expect(find.text('알림 켜기'), findsNothing);
    });

    // 남의 글도 켤 수 있다 — 명시적으로 켠 제3자도 수신자다. 신고와 나란히 보인다.
    testWidgets('offers_the_toggle_on_someone_elses_post_too', (tester) async {
      await _pumpDetail(
        tester,
        post: _post(writerId: 2, notificationSetting: off),
      );

      await _openPostMenu(tester);

      expect(find.text('알림 켜기'), findsOneWidget);
      expect(find.text('신고하기'), findsOneWidget);
    });

    // 목록 경유 카드·비로그인 단건은 서버가 설정을 안 준다 — 그릴 상태가 없다.
    testWidgets('hides_the_toggle_when_the_server_gave_no_setting', (
      tester,
    ) async {
      await _pumpDetail(tester, post: _post(notificationSetting: null));

      await _openPostMenu(tester);

      expect(find.text('알림 켜기'), findsNothing);
      expect(find.text('알림 끄기'), findsNothing);
    });

    testWidgets('hides_the_toggle_for_anonymous_viewers', (tester) async {
      await _pumpDetail(
        tester,
        post: _post(notificationSetting: null),
        currentUserId: null,
      );

      await _openPostMenu(tester);

      expect(find.text('로그인하고 이용하기'), findsOneWidget);
      expect(find.text('알림 켜기'), findsNothing);
    });

    testWidgets('sends_both_flags_off_and_relabels_after_a_tap', (
      tester,
    ) async {
      final repo = await _pumpDetail(
        tester,
        post: _post(notificationSetting: on),
      );

      await _openPostMenu(tester);
      await tester.tap(find.text('알림 끄기'));
      await tester.pumpAndSettle();

      expect(repo.lastNotificationSetting, (comment: false, reply: false));

      await _openPostMenu(tester);
      expect(find.text('알림 켜기'), findsOneWidget);
    });

    testWidgets('restores_the_label_when_the_server_rejects', (tester) async {
      await _pumpDetail(
        tester,
        post: _post(notificationSetting: on),
        notificationError: const ServerException(message: 'x', messageKey: 'y'),
      );

      await _openPostMenu(tester);
      await tester.tap(find.text('알림 끄기'));
      await tester.pumpAndSettle();

      await _openPostMenu(tester);
      expect(find.text('알림 끄기'), findsOneWidget);

      // 메뉴 바깥(배리어)을 눌러 닫는다 — 항목을 다시 누르면 두 번째 실패와
      // 스낵바가 큐에 남아 타이머가 pending으로 잡힌다. 그 뒤 첫 스낵바의
      // 3초 타이머를 비운다.
      await _closeMenu(tester);
      await _letSnackbarExpire(tester);
    });
  });

  group('CommunityDetailPage 대댓글 알림', () {
    testWidgets('offers_the_toggle_on_my_top_level_comment', (tester) async {
      await _pumpDetail(
        tester,
        post: _post(),
        commentRepository: _FakeCommentRepository(comments: [_myComment()]),
      );

      await tester.ensureVisible(_commentMenu('내 댓글'));
      await tester.pumpAndSettle();
      await tester.tap(_commentMenu('내 댓글'));
      await tester.pumpAndSettle();

      expect(find.text('대댓글 알림 끄기'), findsOneWidget);
      expect(find.text('삭제하기'), findsOneWidget);
    });

    // 답글의 답글은 없다 — 내 답글에 토글을 그리면 눌러도 아무 일도 안 생긴다.
    testWidgets('hides_the_toggle_on_my_reply', (tester) async {
      await _pumpDetail(
        tester,
        post: _post(),
        commentRepository: _FakeCommentRepository(
          comments: [
            CommunityCommentEntity(
              id: 1,
              writerId: 101,
              writerNickname: '날쌘도둑',
              writerProfileIconId: 2,
              content: '남의 댓글',
              createdAt: DateTime(2026, 8, 27),
              replies: [_myComment(id: 6, parentId: 1, content: '내 답글')],
            ),
          ],
        ),
      );

      await tester.ensureVisible(_commentMenu('내 답글'));
      await tester.pumpAndSettle();
      await tester.tap(_commentMenu('내 답글'));
      await tester.pumpAndSettle();

      expect(find.text('대댓글 알림 끄기'), findsNothing);
      expect(find.text('대댓글 알림 켜기'), findsNothing);
      expect(find.text('삭제하기'), findsOneWidget);
    });

    testWidgets('hides_the_toggle_on_someone_elses_comment', (tester) async {
      await _pumpDetail(tester, post: _post());

      await tester.ensureVisible(_commentMenu('저 참여하고 싶어요! 초보도 괜찮나요?'));
      await tester.pumpAndSettle();
      await tester.tap(_commentMenu('저 참여하고 싶어요! 초보도 괜찮나요?'));
      await tester.pumpAndSettle();

      expect(find.text('대댓글 알림 끄기'), findsNothing);
      expect(find.text('신고하기'), findsOneWidget);
    });

    testWidgets('sends_the_new_value_and_relabels_after_a_tap', (tester) async {
      final comments = _FakeCommentRepository(comments: [_myComment()]);
      await _pumpDetail(tester, post: _post(), commentRepository: comments);

      await tester.ensureVisible(_commentMenu('내 댓글'));
      await tester.pumpAndSettle();
      await tester.tap(_commentMenu('내 댓글'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('대댓글 알림 끄기'));
      await tester.pumpAndSettle();

      expect(comments.lastReplySetting, (commentId: 5, enabled: false));

      await tester.tap(_commentMenu('내 댓글'));
      await tester.pumpAndSettle();
      expect(find.text('대댓글 알림 켜기'), findsOneWidget);
    });

    testWidgets('restores_the_label_when_the_server_rejects', (tester) async {
      await _pumpDetail(
        tester,
        post: _post(),
        commentRepository: _FakeCommentRepository(
          comments: [_myComment()],
          replyError: const ServerException(message: 'x', messageKey: 'y'),
        ),
      );

      await tester.ensureVisible(_commentMenu('내 댓글'));
      await tester.pumpAndSettle();
      await tester.tap(_commentMenu('내 댓글'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('대댓글 알림 끄기'));
      await tester.pumpAndSettle();

      await tester.tap(_commentMenu('내 댓글'));
      await tester.pumpAndSettle();
      expect(find.text('대댓글 알림 끄기'), findsOneWidget);

      // 배리어 탭으로 닫고(항목을 다시 누르면 두 번째 실패 스낵바가 큐에 남는다)
      // 첫 스낵바의 타이머를 비운다.
      await _closeMenu(tester);
      await _letSnackbarExpire(tester);
    });
  });

  testWidgets('translates_the_writer_name_when_a_commenter_withdrew', (
    tester,
  ) async {
    // 모집글에 댓글을 달았던 사람이 탈퇴한 뒤, 일본어 사용자가 글을 여는 상황
    await tester.pumpWidget(
      _app(
        _DetailRepository(_post()),
        const CommunityDetailPage(postId: _postId),
        locale: const Locale('ja'),
        commentRepository: _FakeCommentRepository(
          comments: [
            CommunityCommentEntity(
              id: 1,
              writerId: 101,
              writerNickname: '알수없음',
              writerProfileIconId: 1,
              content: '저도 갈게요',
              createdAt: DateTime.now().subtract(const Duration(days: 2)),
            ),
          ],
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('저도 갈게요'),
      300,
      scrollable: find.byType(Scrollable).first,
    );

    expect(find.text('不明なユーザー'), findsOneWidget);
    expect(find.text('알수없음'), findsNothing);
  });
}

/// 댓글 입력창이 포커스를 쥐고 있는지 — 키보드가 떠 있는지를 이걸로 읽는다.
bool _commentFieldHasFocus(WidgetTester tester) =>
    tester.widget<TextField>(find.byType(TextField)).focusNode!.hasFocus;
