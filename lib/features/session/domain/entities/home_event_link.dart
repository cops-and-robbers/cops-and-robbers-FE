import 'package:freezed_annotation/freezed_annotation.dart';

part 'home_event_link.freezed.dart';

/// 홈 행사 모달 버튼이 여는 곳 (#730).
///
/// 앱 안 화면은 허용 목록에 있는 경로만, 밖은 https 주소만 연다.
/// 어드민에 잘못 적은 경로로 빈 화면(404)이 뜨거나, 게임·대기방처럼
/// 참가 상태가 있어야 열리는 화면에 들어가지 않게 하기 위해서다.
@freezed
sealed class HomeEventLink with _$HomeEventLink {
  const HomeEventLink._();

  /// 앱 안 화면 경로 (예: `/community`, `/community/42`)
  const factory HomeEventLink.inApp(String path) = HomeEventInAppLink;

  /// 외부 브라우저로 여는 https 주소
  const factory HomeEventLink.external(Uri uri) = HomeEventExternalLink;

  /// 행사 모달에서 보낼 수 있는 앱 안 화면. 어드민의 고르기 목록과 같아야 한다.
  static const inAppPaths = {
    '/home',
    '/home/notices',
    '/home/create-session',
    '/community',
    '/community/create',
    '/mypage',
    '/mypage/credits',
  };

  static const _tabRoots = {'/home', '/community', '/mypage'};

  /// 적힌 값을 읽는다. 허용하지 않는 값이면 null(버튼을 숨긴다).
  static HomeEventLink? tryParse(String? raw) {
    final link = raw?.trim() ?? '';
    if (link.isEmpty) return null;
    final uri = Uri.tryParse(link);
    if (uri == null) return null;
    if (uri.hasScheme) {
      return uri.scheme == 'https' && uri.host.isNotEmpty
          ? HomeEventLink.external(uri)
          : null;
    }
    if (!link.startsWith('/')) return null;

    final segments = uri.pathSegments.where((s) => s.isNotEmpty).toList();
    final path = '/${segments.join('/')}';
    if (inAppPaths.contains(path)) return HomeEventLink.inApp(path);

    // 모집글 상세: /community/{번호}
    if (segments.length == 2 && segments.first == 'community') {
      final postId = int.tryParse(segments[1]);
      if (postId != null && postId > 0) {
        return HomeEventLink.inApp('/community/$postId');
      }
    }
    return null;
  }

  /// 탭의 첫 화면이면 탭을 바꾸고(go), 그 아래 화면이면 위에 쌓는다(push).
  /// 탭 첫 화면을 push하면 같은 탭이 두 겹으로 쌓여 뒤로가기가 어색해진다.
  bool get isTabRoot => switch (this) {
    HomeEventInAppLink(:final path) => _tabRoots.contains(path),
    HomeEventExternalLink() => false,
  };
}
