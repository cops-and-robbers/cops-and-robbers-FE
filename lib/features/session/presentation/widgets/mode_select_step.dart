import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/game_mode.dart';
import '../../../../core/constants/spacing_and_radius.dart';
import '../../../../core/widgets/buttons/app_button.dart';
import '../../../../l10n/app_localizations.dart';
import 'mode_card.dart';

/// 모드 고르기 — 방 생성 첫 단계(#658 시안 1번)와 대기실 모드 변경 화면이 같이 쓴다
///
/// 제목·부제는 쓰는 페이지가 그린다. 여기서는 좌우로 넘기는 모드 카드와 하단 버튼만 맡는다.
/// 가운데 온 카드가 고른 모드다. 방 생성은 실제 모드만 고르게 하므로 `GameMode.unknown`은 카드가 없다.
class ModeSelectStep extends StatefulWidget {
  const ModeSelectStep({
    super.key,
    required this.selected,
    required this.onSelected,
    required this.onNext,
    this.buttonText,
  });

  final GameMode selected;
  final ValueChanged<GameMode> onSelected;

  /// null이면 버튼이 비활성 — 모드 변경에서 지금 모드를 그대로 골랐을 때
  final VoidCallback? onNext;

  /// 하단 버튼 문구. 없으면 "다음"
  final String? buttonText;

  @override
  State<ModeSelectStep> createState() => _ModeSelectStepState();
}

class _ModeSelectStepState extends State<ModeSelectStep> {
  static const _modes = [
    GameMode.copsAndRobbers,
    GameMode.hideAndSeek,
    GameMode.zombie,
    GameMode.wanted,
  ];

  late int _page = _modes.indexOf(widget.selected).clamp(0, _modes.length - 1);

  // 양옆 카드가 가장자리에 살짝 보이는 폭
  late final PageController _controller = PageController(
    initialPage: _page,
    viewportFraction: .69,
  );

  // 임시 저장 복원은 첫 화면이 그려진 뒤에 도착한다 — 고른 모드의 카드를 따라 가운데로 옮긴다
  @override
  void didUpdateWidget(ModeSelectStep oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selected == widget.selected) return;
    final index = _modes.indexOf(widget.selected);
    if (index < 0 || index == _page) return;
    _page = index;
    // 바로 옮기면 onPageChanged가 빌드 중에 부모를 다시 그리게 한다
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _controller.jumpToPage(index);
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  /// 옆 카드를 누르면 가운데로 데려온다. 가운데 카드는 그대로 고른다 —
  /// 지금 모드를 모르는 방에서는 넘기지 않고도 고를 수 있어야 한다
  void _tap(int index) {
    if (index == _page) {
      widget.onSelected(_modes[index]);
      return;
    }
    _controller.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      children: [
        Expanded(
          child: PageView.builder(
            controller: _controller,
            itemCount: _modes.length,
            onPageChanged: (index) {
              setState(() => _page = index);
              widget.onSelected(_modes[index]);
            },
            itemBuilder: (context, index) => Semantics(
              button: true,
              selected: index == _page,
              child: GestureDetector(
                onTap: () => _tap(index),
                behavior: HitTestBehavior.opaque,
                child: AnimatedScale(
                  scale: index == _page ? 1 : .9,
                  duration: const Duration(milliseconds: 300),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 6),
                    // 카드는 고정 크기로 그리고 남는 자리에 맞춰 통째로 줄인다(작은 폰)
                    child: FittedBox(
                      child: ModeCard(
                        mode: _modes[index],
                        active: index == _page,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        SizedBox(height: AppSpacing.vertical12),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            for (var i = 0; i < _modes.length; i++)
              AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                margin: const EdgeInsets.symmetric(horizontal: 3),
                width: i == _page ? 20 : 8,
                height: 8,
                decoration: BoxDecoration(
                  color: i == _page ? AppColors.black : AppColors.black200,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
          ],
        ),
        Padding(
          padding: AppPadding.all20,
          child: AppButton(
            text: widget.buttonText ?? l10n.buttonNext,
            onPressed: widget.onNext,
          ),
        ),
      ],
    );
  }
}
