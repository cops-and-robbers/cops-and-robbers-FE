import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/spacing_and_radius.dart';
import '../../../../core/constants/text_styles.dart';
import '../../../../core/services/vibration_service.dart';
import 'community_sheet_scaffold.dart';

/// 숫자 하나를 휠로 고르는 바텀시트 — 모집 인원과 현상수배 세부 설정이 같이 쓴다.
///
/// 고를 수 있는 값은 [values]가 전부다. 선택 결과는 [Navigator.pop]으로 돌려준다 —
/// 완료를 누르기 전 값은 시트 안에만 머무르고, 바깥을 탭해 닫으면 null이다.
class CommunityWheelSheet extends StatefulWidget {
  const CommunityWheelSheet({
    super.key,
    required this.title,
    required this.values,
    required this.selected,
    required this.label,
    this.quickAdds = const [],
    this.quickAddLabel,
    this.isDarkMode = false,
  });

  final String title;

  /// 오름차순
  final List<int> values;
  final int selected;

  /// 휠 한 칸에 보이는 글
  final String Function(int value) label;

  /// 한 번에 더하는 칩. 비우면 칩 줄이 없다.
  final List<int> quickAdds;
  final String Function(int amount)? quickAddLabel;

  final bool isDarkMode;

  static Future<int?> show(
    BuildContext context, {
    required String title,
    required List<int> values,
    required int selected,
    required String Function(int value) label,
    bool isDarkMode = false,
  }) {
    return CommunitySheetScaffold.show<int>(
      context,
      isDarkMode: isDarkMode,
      builder: (_) => CommunityWheelSheet(
        title: title,
        values: values,
        selected: selected,
        label: label,
        isDarkMode: isDarkMode,
      ),
    );
  }

  @override
  State<CommunityWheelSheet> createState() => _CommunityWheelSheetState();
}

class _CommunityWheelSheetState extends State<CommunityWheelSheet> {
  late final FixedExtentScrollController _wheelController;
  late int _index;

  /// 휠 한 칸 높이. 시안의 숫자 간격에서 역산했다.
  static double get _itemExtent => 40.h;

  /// 휠에 보이는 줄 수 — 가운데 1 + 위아래 3씩.
  static const int _visibleRows = 7;

  /// [value] 이상인 첫 칸. 범위를 넘으면 마지막 칸.
  int _indexOf(int value) {
    final index = widget.values.indexWhere((v) => v >= value);
    return index < 0 ? widget.values.length - 1 : index;
  }

  @override
  void initState() {
    super.initState();
    _index = _indexOf(widget.selected);
    _wheelController = FixedExtentScrollController(initialItem: _index);
  }

  @override
  void dispose() {
    _wheelController.dispose();
    super.dispose();
  }

  /// 칩 탭 — 현재 값에 더하고 휠을 그 자리로 굴린다.
  ///
  /// 휠을 움직이면 `onSelectedItemChanged`가 따라 울리므로 `_index`는 여기서
  /// 직접 바꾸지 않는다. 두 곳에서 쓰면 애니메이션 중간값과 어긋난다.
  void _quickAdd(int amount) {
    VibrationService.instance().buttonTap();
    final next = _indexOf(widget.values[_index] + amount);
    if (next == _index) return;
    _wheelController.animateToItem(
      next,
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return CommunitySheetScaffold(
      title: widget.title,
      isDarkMode: widget.isDarkMode,
      onDone: () => Navigator.of(context).pop(widget.values[_index]),
      children: [
        if (widget.quickAdds.isNotEmpty) ...[
          Row(
            children: [
              for (int i = 0; i < widget.quickAdds.length; i++) ...[
                if (i > 0) SizedBox(width: AppSpacing.horizontal6),
                Expanded(child: _buildQuickAddChip(widget.quickAdds[i])),
              ],
            ],
          ),
          SizedBox(height: AppSpacing.vertical20),
        ],
        SizedBox(height: _itemExtent * _visibleRows, child: _buildWheel()),
      ],
    );
  }

  Widget _buildQuickAddChip(int amount) {
    final label = widget.quickAddLabel!(amount);

    return Semantics(
      button: true,
      label: label,
      excludeSemantics: true,
      onTap: () => _quickAdd(amount),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => _quickAdd(amount),
        child: Container(
          height: 34.h,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: widget.isDarkMode ? AppColors.black800 : AppColors.black100,
            borderRadius: AppRadius.medium,
          ),
          child: Text(
            label,
            style: AppTextStyles.paragraph_14.copyWith(
              color: widget.isDarkMode
                  ? AppColors.black200
                  : AppColors.black700,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildWheel() {
    final selected = widget.isDarkMode ? AppColors.white : AppColors.black700;
    final other = widget.isDarkMode ? AppColors.black600 : AppColors.black200;

    // 기본 selectionOverlay는 선택 줄에 회색 밴드를 깐다. 시안은 밴드 없이
    // 글자 색만으로 선택을 나타내므로 끈다.
    return CupertinoPicker(
      scrollController: _wheelController,
      itemExtent: _itemExtent,
      selectionOverlay: null,
      onSelectedItemChanged: (index) => setState(() => _index = index),
      children: [
        for (int i = 0; i < widget.values.length; i++)
          Center(
            child: Text(
              widget.label(widget.values[i]),
              style: AppTextStyles.heading_24.copyWith(
                color: i == _index ? selected : other,
              ),
            ),
          ),
      ],
    );
  }
}
