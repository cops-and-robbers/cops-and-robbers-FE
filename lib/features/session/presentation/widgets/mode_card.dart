import 'dart:math' as math;

import 'package:clock/clock.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/character_assets.dart';
import '../../../../core/constants/game_mode.dart';
import '../../../../core/constants/text_styles.dart';
import '../../../../core/i18n/role_names.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../game/domain/start_flow.dart';
import '../../../game/presentation/widgets/infection_alarm.dart';
import '../../../game/presentation/widgets/start/dispatch_countdown.dart';

/// 모드 선택의 카드 한 장. 가운데로 올 때마다([active]) 그 모드의 연출을 처음부터 보여 준다.
///
/// 크기는 [size]로 고정해 두고 쓰는 쪽이 통째로 줄이고 늘린다 — 연출의 좌표가 이 크기 기준이다.
/// 게임 속 연출([DispatchCountdown]·[InfectionAlarm])을 그대로 카드 크기에 얹는다.
class ModeCard extends StatefulWidget {
  const ModeCard({super.key, required this.mode, required this.active});

  final GameMode mode;
  final bool active;

  static const size = Size(260, 404);

  @override
  State<ModeCard> createState() => _ModeCardState();
}

class _ModeCardState extends State<ModeCard>
    with SingleTickerProviderStateMixin {
  /// 카드의 출동 카운팅은 게임보다 빨리 센다(1초 → 0.65초) — 고르는 화면에서 오래 덮지 않는다
  static const _countSpeed = 1 / .65;
  static const _countFrom = Duration(seconds: 3);

  /// 카운팅 뒤 원이 열리기 시작하는 시각(초). 추격은 여기서부터 뛴다
  static final _chaseFrom =
      (_countFrom + dispatchGoHold).inMilliseconds / 1000 / _countSpeed;
  static const _chaseSeconds = 2.8;

  late final AnimationController _play = AnimationController(vsync: this);
  DateTime? _countingSince;
  bool _reduce = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final reduce = MediaQuery.disableAnimationsOf(context);
    final first = !_play.isAnimating && _play.value == 0;
    if (first || reduce != _reduce) {
      _reduce = reduce;
      _restart();
    }
  }

  @override
  void didUpdateWidget(ModeCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.active != widget.active) _restart();
  }

  @override
  void dispose() {
    _play.dispose();
    super.dispose();
  }

  void _restart() {
    _countingSince = null;
    _play.stop();
    // 현상수배 카드는 그림이 나오기 전이라 연출이 없다(#825)
    if (_reduce || widget.mode == GameMode.wanted) {
      // 동작 줄이기에서는 연출 없이 마지막 장면
      _play.value = 1;
      return;
    }
    _play.value = 0;
    if (!widget.active) return;
    if (widget.mode == GameMode.copsAndRobbers) _countingSince = clock.now();
    _play.duration = switch (widget.mode) {
      GameMode.copsAndRobbers => Duration(
        milliseconds: ((_chaseFrom + _chaseSeconds) * 1000).round(),
      ),
      GameMode.zombie => InfectionAlarm.duration * 1.3,
      _ => const Duration(seconds: 3),
    };
    _play.forward();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final countingSince = _countingSince;

    final Widget face = switch (widget.mode) {
      GameMode.zombie => _alarm(l10n),
      // 임시 — 경찰과 도둑의 도둑 그림을 빌려 쓴다(#825)
      GameMode.wanted => _face(
        l10n,
        background: AppColors.blue100,
        art: _character(startChaseCharacterAssetPath(team: 'robber')),
      ),
      GameMode.hideAndSeek => Stack(
        fit: StackFit.expand,
        children: [
          _face(
            l10n,
            background: AppColors.slate100,
            art: AnimatedBuilder(
              animation: _play,
              builder: (_, child) => _found(_play.value, child!),
              child: _character(
                characterAssetPath(team: 'robber', state: 'home'),
              ),
            ),
          ),
          IgnorePointer(child: CustomPaint(painter: _FlashlightPainter(_play))),
        ],
      ),
      _ => _face(
        l10n,
        background: AppColors.blue100,
        art: AnimatedBuilder(animation: _play, builder: (_, _) => _chase()),
      ),
    };

    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      // 감염 경보의 잡음이 깔릴 때 실기 렌더러에서 모서리가 각지게 새어 나온다 — 따로 그린 뒤 자른다
      clipBehavior: Clip.antiAliasWithSaveLayer,
      child: SizedBox.fromSize(
        size: ModeCard.size,
        child: Stack(
          fit: StackFit.expand,
          children: [
            face,
            if (countingSince != null)
              DispatchCountdown(
                key: ValueKey(countingSince),
                releaseAt: countingSince.add(_countFrom),
                // 카드 전용으로 빨리 가는 시계
                now: () => countingSince.add(
                  clock.now().difference(countingSince) * _countSpeed,
                ),
                quiet: true,
                onDone: () => setState(() => _countingSince = null),
              ),
          ],
        ),
      ),
    );
  }

  /// 게임의 감염 경보를 화면 폭(393) 그대로 그려 카드 크기로 줄인다 — 경고 띠 글자 간격과
  /// 잡음 알갱이가 게임과 같은 비율로 보인다
  Widget _alarm(AppLocalizations l10n) {
    final size = ModeCard.size * (393 / ModeCard.size.width);
    Widget layer(Widget face) => FittedBox(
      fit: BoxFit.fill,
      child: SizedBox.fromSize(size: ModeCard.size, child: face),
    );
    return FittedBox(
      fit: BoxFit.fill,
      child: SizedBox.fromSize(
        size: size,
        // 감염 경보는 화면 크기를 기준으로 그린다
        child: MediaQuery(
          data: MediaQuery.of(context).copyWith(size: size),
          child: InfectionAlarm(
            progress: _play,
            tapeTop: l10n.startAlarmTapeTopZombie,
            tapeBottom: l10n.startAlarmTapeBottomZombie,
            survivor: layer(
              _face(
                l10n,
                background: AppColors.green100,
                art: _character(
                  characterAssetPath(team: 'robber', state: 'home'),
                ),
              ),
            ),
            zombie: layer(
              _face(
                l10n,
                background: AppColors.black900,
                titleColor: AppColors.zombie,
                bodyColor: AppColors.black200,
                dividerColor: AppColors.black700,
                art: _character(startRoleCharacterAssetPath(team: 'zombie')),
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// 카드의 겉면 — 위에는 그림, 아래에는 이름·설명·이기는 조건
  Widget _face(
    AppLocalizations l10n, {
    required Color background,
    required Widget art,
    Color titleColor = AppColors.black,
    Color bodyColor = AppColors.black600,
    Color dividerColor = AppColors.black200,
  }) {
    final (description, win) = switch (widget.mode) {
      GameMode.zombie => (
        l10n.modeCardZombieDescription,
        l10n.modeCardZombieWin,
      ),
      GameMode.wanted => (
        l10n.modeCardWantedDescription,
        l10n.modeCardWantedWin,
      ),
      GameMode.hideAndSeek => (
        l10n.modeCardHideAndSeekDescription,
        l10n.modeCardHideAndSeekWin,
      ),
      _ => (
        l10n.modeCardCopsAndRobbersDescription,
        l10n.modeCardCopsAndRobbersWin,
      ),
    };
    // 어두운 좀비 면의 본문은 흰 계열, 밝은 면은 검정
    final winColor = background == AppColors.black900
        ? AppColors.white
        : AppColors.black;

    // 카드는 고정 크기라 글씨를 가장 크게 켜면 넘친다 — 들어가는 만큼까지만 키운다
    return MediaQuery.withClampedTextScaling(
      maxScaleFactor: 1.3,
      child: ColoredBox(
        color: background,
        child: AnimatedOpacity(
          // 옆에 있는 카드는 글과 그림을 흐리게 두고 바탕색만 살린다
          opacity: widget.active ? 1 : .45,
          duration: const Duration(milliseconds: 300),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 글이 길거나 큰 글씨를 켜면 그림 칸이 줄어든다
                Expanded(
                  child: Center(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: SizedBox.square(dimension: 164, child: art),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  modeName(l10n, widget.mode),
                  style: AppTextStyles.heading_24.copyWith(color: titleColor),
                ),
                const SizedBox(height: 8),
                Text(
                  description,
                  style: AppTextStyles.paragraph_16.copyWith(color: bodyColor),
                ),
                const SizedBox(height: 16),
                Divider(height: 1, thickness: 1, color: dividerColor),
                const SizedBox(height: 12),
                Text(
                  l10n.modeCardWinLabel,
                  style: AppTextStyles.tag12Semibold.copyWith(color: bodyColor),
                ),
                const SizedBox(height: 4),
                Text(
                  win,
                  style: AppTextStyles.paragraph14Semibold.copyWith(
                    color: winColor,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _character(String asset) =>
      SvgPicture.asset(asset, excludeFromSemantics: true);

  /// 둘이 옆에서 뛰어 들어와 다섯 번 통통 달린다
  Widget _chase() {
    final t = _play.value * (_chaseFrom + _chaseSeconds) - _chaseFrom;
    final done = _play.value == 1;

    Widget runner(
      String team, {
      required Rect at,
      required double from,
      required double delay,
    }) {
      final enter = done
          ? 1.0
          : Curves.easeOut.transform(((t - delay) / .8).clamp(0.0, 1.0));
      final step = (t - delay - .1) / .46;
      final hop = !done && step > 0 && step < 5
          ? math.sin(math.pi * (step % 1))
          : 0.0;
      return Positioned.fromRect(
        rect: at.shift(Offset(from * (1 - enter), -9 * hop)),
        child: Transform.rotate(
          angle: -3 * hop * math.pi / 180,
          child: _character(startChaseCharacterAssetPath(team: team)),
        ),
      );
    }

    return Stack(
      clipBehavior: Clip.none,
      children: [
        runner(
          'police',
          at: const Rect.fromLTWH(-21, -5, 114, 133),
          from: -40,
          delay: .2,
        ),
        runner(
          'robber',
          at: const Rect.fromLTWH(69, 59, 114, 114),
          from: -19,
          delay: 0,
        ),
      ],
    );
  }

  /// 웅크리고 있다가 손전등에 들키면 벌떡 일어난다
  static Widget _found(double p, Widget child) => Transform.translate(
    offset: Offset(0, _at(p, const [(.66, 0), (.74, -19), (.84, 0)])),
    child: Transform.scale(
      scaleX: _at(p, const [(.66, 1), (.74, .96), (.84, 1.05), (.92, 1)]),
      scaleY: _at(p, const [(.66, .86), (.74, 1.06), (.84, .95), (.92, 1)]),
      alignment: Alignment.bottomCenter,
      child: child,
    ),
  );
}

/// (시각, 값) 사이를 부드럽게 잇는다. 처음과 끝 바깥은 가장 가까운 값
double _at(double p, List<(double, double)> frames) {
  if (p <= frames.first.$1) return frames.first.$2;
  for (var i = 1; i < frames.length; i++) {
    final (to, value) = frames[i];
    if (p > to) continue;
    final (from, last) = frames[i - 1];
    final k = Curves.easeInOut.transform((p - from) / (to - from));
    return last + (value - last) * k;
  }
  return frames.last.$2;
}

/// 술래의 손전등 — 둥근 빛만 남기고 어둡게 덮은 채 카드를 훑다가 가운데 그림에서 멈추고 꺼진다
class _FlashlightPainter extends CustomPainter {
  _FlashlightPainter(this.play) : super(repaint: play);

  final Animation<double> play;

  @override
  void paint(Canvas canvas, Size size) {
    final p = play.value;
    final alpha = _at(p, const [(0, 0), (.12, 1), (.8, 1), (1, 0)]);
    if (alpha <= 0) return;
    final center = Offset(
      size.width / 2 +
          _at(p, const [(0, -90), (.36, 72), (.58, -46), (.72, 0)]),
      112 + _at(p, const [(0, -50), (.36, -14), (.58, 14), (.72, 0)]),
    );
    canvas.drawPath(
      Path()
        ..fillType = PathFillType.evenOdd
        ..addRect(Offset.zero & size)
        ..addOval(Rect.fromCircle(center: center, radius: 92)),
      Paint()..color = AppColors.black.withValues(alpha: .54 * alpha),
    );
  }

  @override
  bool shouldRepaint(_FlashlightPainter old) => old.play != play;
}
