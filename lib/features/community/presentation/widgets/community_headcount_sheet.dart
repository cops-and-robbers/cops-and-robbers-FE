import 'package:flutter/widgets.dart';

import '../../../../l10n/app_localizations.dart';
import 'community_sheet_scaffold.dart';
import 'community_wheel_sheet.dart';

/// 모집 인원 선택 바텀시트 (휠 + 빠른 증가 칩)
///
/// 범위는 백엔드 `CommunityPostCreateRequest`의 제약을 그대로 따른다
/// (`maxParticipants`: min 2 / max 50). 시안은 1부터 그려져 있지만 1은
/// 서버가 거부하므로 휠에 올리지 않는다.
///
/// 선택 결과는 [Navigator.pop]으로 돌려준다 — 확정 전 값은 시트 안에만
/// 머무르고, 바깥을 탭해 닫으면 null이라 호출부 상태가 변하지 않는다
/// (`CommunitySortSheet`와 같은 계약).
class CommunityHeadcountSheet extends StatelessWidget {
  const CommunityHeadcountSheet({super.key, required this.selected});

  final int selected;

  /// 모집 인원 하한 — 혼자 하는 모임은 없다 (백엔드 제약과 동일).
  static const int min = 2;

  /// 모집 인원 상한 (백엔드 제약과 동일).
  static const int max = 50;

  /// 한 번에 더할 수 있는 인원 — 칩 3개의 단일 기준.
  static const List<int> _quickAdds = [5, 10, 20];

  /// 시트를 띄우고 확정된 인원을 돌려준다. 바깥을 탭해 닫으면 null.
  static Future<int?> show(BuildContext context, {required int selected}) {
    return CommunitySheetScaffold.show<int>(
      context,
      builder: (_) => CommunityHeadcountSheet(selected: selected),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    // 휠은 시안대로 단위 없는 숫자만 굴린다 — 단위("명")는 시트를 닫은 뒤
    // 작성 화면의 인원 표시가 붙인다.
    return CommunityWheelSheet(
      title: l10n.communityCreateLabelHeadcount,
      values: [for (int count = min; count <= max; count++) count],
      selected: selected,
      label: (count) => '$count',
      quickAdds: _quickAdds,
      quickAddLabel: l10n.communityHeadcountQuickAdd,
    );
  }
}
