import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/spacing_and_radius.dart';
import '../../../../core/constants/text_styles.dart';
import '../../../../core/widgets/buttons/app_button.dart';
import '../../../../core/widgets/dialogs/dialog_animation.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/entities/home_event_modal.dart';

/// 행사 모달에서 사용자가 고른 것
enum HomeEventModalAction {
  /// 버튼이나 그림을 눌렀다 → 이동
  open,

  /// "다시 보지 않기" / "오늘은 다시 보지 않기" → 기록
  dismiss,

  /// 닫기, 바깥 누르기, 뒤로가기 → 아무것도 기록하지 않는다
  close,
}

/// 홈 행사 모달 (#730)
///
/// 기본 틀은 카드형이다. 칸이 비면 그 줄을 그리지 않아서, 그림만 있으면
/// 이미지형, 그림이 없으면 글형이 된다. 그림형(poster)과 꽉 찬 그림(full)은
/// [HomeEventStyle]로 고른다.
///
/// 카드 틀(화면 좌우 36, 모서리 24, 안쪽 24, 흰 배경)은 [DialogCard]와 같은
/// 토큰을 쓴다. [DialogCard]는 안쪽 여백이 고정이라 그림을 카드 끝까지 채울 수
/// 없어 직접 그린다.
class HomeEventModalView extends StatelessWidget {
  const HomeEventModalView({
    super.key,
    required this.modal,
    required this.languageCode,
    this.image,
    this.inSheet = false,
    required this.onAction,
  });

  final HomeEventModal modal;

  /// 문구를 고를 언어 (`ko`, `en`, `ja`)
  final String languageCode;

  /// 미리 받아 둔 그림. 홈이 받기에 성공했을 때만 넘긴다
  final ImageProvider? image;

  /// 아래 시트로 띄우는지. 모서리와 바깥 여백만 달라진다
  final bool inSheet;

  final ValueChanged<HomeEventModalAction> onAction;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final title = modal.title.resolve(languageCode);
    final showsText = modal.showsTexts(languageCode);

    final content = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (image != null) _picture(),
        if (showsText) _texts(),
        _footer(l10n),
      ],
    );

    final radius = inSheet
        ? BorderRadius.only(
            topLeft: AppRadius.xxlarge.topLeft,
            topRight: AppRadius.xxlarge.topRight,
          )
        : AppRadius.xxlarge;

    return Semantics(
      scopesRoute: true,
      namesRoute: true,
      explicitChildNodes: true,
      label: title.isNotEmpty ? title : l10n.homeEventSemanticsLabel,
      child: Container(
        width: double.infinity,
        margin: inSheet ? EdgeInsets.zero : AppPadding.horizontal36,
        decoration: BoxDecoration(color: AppColors.white, borderRadius: radius),
        clipBehavior: Clip.antiAlias,
        // 시트는 화면 바닥까지 붙으므로 홈 인디케이터만큼 아래를 띄운다
        child: SafeArea(
          top: false,
          bottom: inSheet,
          child: Material(color: AppColors.transparent, child: content),
        ),
      ),
    );
  }

  /// 그림. 그림형은 그림을 누르면 이동하고, 꽉 찬 그림은 버튼을 그림 위에 얹는다
  Widget _picture() {
    final picture = AspectRatio(
      aspectRatio: modal.ratio.value,
      child: Image(image: image!, fit: BoxFit.cover),
    );

    switch (modal.style) {
      case HomeEventStyle.poster:
        if (modal.button == null) return picture;
        return GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () => onAction(HomeEventModalAction.open),
          child: picture,
        );
      case HomeEventStyle.full:
        if (!modal.showsButton(languageCode)) return picture;
        return Stack(
          children: [
            picture,
            Positioned(
              left: AppSpacing.horizontal16,
              right: AppSpacing.horizontal16,
              bottom: AppSpacing.vertical16,
              child: _button(
                background: AppColors.white,
                foreground: AppColors.blue,
              ),
            ),
          ],
        );
      case HomeEventStyle.card:
        return picture;
    }
  }

  /// 칩, 제목, 설명, 버튼. 빈 칸은 줄째 그리지 않는다
  Widget _texts() {
    final badge = modal.badge.resolve(languageCode);
    final title = modal.title.resolve(languageCode);
    final body = modal.body.resolve(languageCode);
    final gaps = <Widget>[];

    void add(Widget child, double gap) {
      if (gaps.isNotEmpty) gaps.add(SizedBox(height: gap));
      gaps.add(child);
    }

    if (badge.isNotEmpty) {
      add(
        Center(
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: AppSpacing.horizontal10,
              vertical: AppSpacing.vertical4,
            ),
            decoration: BoxDecoration(
              color: AppColors.blueVer2_50,
              borderRadius: AppRadius.pill,
            ),
            child: Text(
              badge,
              style: AppTextStyles.tag_12.copyWith(color: AppColors.blue),
            ),
          ),
        ),
        0,
      );
    }
    if (title.isNotEmpty) {
      add(
        Text(
          title,
          textAlign: TextAlign.center,
          style: AppTextStyles.subHeading_18.copyWith(color: AppColors.black),
        ),
        AppSpacing.vertical10,
      );
    }
    if (body.isNotEmpty) {
      add(
        Text(
          body,
          textAlign: TextAlign.center,
          style: AppTextStyles.paragraph_14.copyWith(color: AppColors.black600),
        ),
        AppSpacing.vertical8,
      );
    }
    if (modal.showsButton(languageCode)) {
      add(
        _button(background: AppColors.blue, foreground: AppColors.white),
        AppSpacing.vertical24,
      );
    }

    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.horizontal24,
        AppSpacing.vertical24,
        AppSpacing.horizontal24,
        AppSpacing.vertical8,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: gaps,
      ),
    );
  }

  Widget _button({required Color background, required Color foreground}) =>
      AppButton(
        text: modal.button!.label.resolve(languageCode),
        onPressed: () => onAction(HomeEventModalAction.open),
        backgroundColor: background,
        foregroundColor: foreground,
      );

  /// 아래 띠: "다시 보지 않기 | 닫기". 다시 보지 않기를 두지 않는 행사는 닫기만
  Widget _footer(AppLocalizations l10n) {
    final dismissLabel = switch (modal.dismiss) {
      HomeEventDismiss.forever => l10n.homeEventDontShowAgain,
      HomeEventDismiss.today => l10n.homePageDontShowToday,
      HomeEventDismiss.none => null,
    };

    Widget cell(String text, TextStyle style, HomeEventModalAction action) =>
        Expanded(
          child: Semantics(
            button: true,
            child: InkWell(
              onTap: () => onAction(action),
              child: Center(child: Text(text, style: style)),
            ),
          ),
        );

    return SizedBox(
      height: 52.h,
      child: Row(
        children: [
          if (dismissLabel != null) ...[
            cell(
              dismissLabel,
              AppTextStyles.paragraph_14.copyWith(color: AppColors.black600),
              HomeEventModalAction.dismiss,
            ),
            Container(width: 1.w, height: 16.h, color: AppColors.black100),
          ],
          cell(
            l10n.buttonClose,
            AppTextStyles.label_16.copyWith(color: AppColors.black800),
            HomeEventModalAction.close,
          ),
        ],
      ),
    );
  }
}

/// 행사 모달을 띄우고 사용자가 고른 것을 돌려준다.
///
/// 가운데는 앱 공용 다이얼로그와 같은 배리어·애니메이션([DialogAnimation])을,
/// 아래 시트는 앱 시트와 같은 방식(루트 내비게이터, 바텀 네비까지 덮음)을 쓴다.
/// 바깥을 누르거나 뒤로가기로 닫으면 [HomeEventModalAction.close]다.
///
/// [routeChanges]가 알릴 때 모달 위에 다른 화면이 올라와 있으면 모달을 닫는다.
/// 초대 링크, 알림, 점검 화면처럼 사용자가 고르지 않은 이동이 모달 위로 화면을
/// 쌓으면, 그 화면에서 돌아왔을 때 지난 모달이 다시 보이기 때문이다.
Future<HomeEventModalAction> showHomeEventModal(
  BuildContext context, {
  required HomeEventModal modal,
  ImageProvider? image,
  Listenable? routeChanges,
}) async {
  final languageCode = Localizations.localeOf(context).languageCode;
  final navigator = Navigator.of(context, rootNavigator: true);

  Widget view(BuildContext dialogContext, {required bool inSheet}) =>
      HomeEventModalView(
        modal: modal,
        languageCode: languageCode,
        image: image,
        inSheet: inSheet,
        onAction: (action) => Navigator.of(dialogContext).pop(action),
      );

  // showGeneralDialog / showModalBottomSheet 와 같은 설정이다. 위에 화면이
  // 올라왔을 때 이 모달만 골라 지우려고 라우트를 직접 만든다
  // (pop 하면 위에 올라온 화면이 닫힌다).
  final ModalRoute<HomeEventModalAction> route =
      modal.position == HomeEventPosition.bottom
      ? ModalBottomSheetRoute<HomeEventModalAction>(
          isScrollControlled: true,
          backgroundColor: AppColors.transparent,
          modalBarrierColor: DialogAnimation.barrierColor,
          // 세로 그림에 글까지 넣으면 작은 화면에서 넘칠 수 있어 가운데 모달처럼 스크롤을 둔다
          useSafeArea: true,
          builder: (sheetContext) =>
              SingleChildScrollView(child: view(sheetContext, inSheet: true)),
        )
      : RawDialogRoute<HomeEventModalAction>(
          barrierDismissible: true,
          barrierLabel: MaterialLocalizations.of(
            context,
          ).modalBarrierDismissLabel,
          barrierColor: DialogAnimation.barrierColor,
          transitionDuration: DialogAnimation.duration,
          transitionBuilder: DialogAnimation.buildTransition,
          // 세로 그림(4:5)에 글까지 넣으면 작은 화면에서 넘칠 수 있어 스크롤을 둔다
          pageBuilder: (dialogContext, _, _) => Center(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(vertical: AppSpacing.vertical24),
              child: view(dialogContext, inSheet: false),
            ),
          ),
        );

  void closeIfCovered() {
    if (route.isActive && !route.isCurrent) navigator.removeRoute(route);
  }

  // 라우터가 알리는 시점에는 내비게이터가 아직 새 화면을 쌓기 전이다.
  // 화면이 다시 그려진 뒤에 덮였는지 본다
  void closeAfterFrame() =>
      WidgetsBinding.instance.addPostFrameCallback((_) => closeIfCovered());

  routeChanges?.addListener(closeAfterFrame);
  try {
    return await navigator.push(route) ?? HomeEventModalAction.close;
  } finally {
    routeChanges?.removeListener(closeAfterFrame);
  }
}
