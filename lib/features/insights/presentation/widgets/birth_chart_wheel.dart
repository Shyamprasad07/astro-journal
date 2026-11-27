import 'dart:math' as math;
import 'dart:ui' show ImageFilter;

import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/extensions/date_formatting.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/app_motion.dart';
import '../../../../core/widgets/press_scale.dart';
import '../../domain/entities/birth_chart.dart';
import '../../domain/entities/chart_placement.dart';

/// Zodiac wheel with the user's placements. Laid out at the Figma frame
/// width and scaled to fit; rings draw in and badges pop in on first build.
/// Tapping a badge brings that sign into the centre of the wheel.
class BirthChartWheel extends StatefulWidget {
  const BirthChartWheel({super.key, required this.chart});

  final BirthChart chart;

  static const Size designSize = Size(402, 326);

  @override
  State<BirthChartWheel> createState() => _BirthChartWheelState();
}

class _BirthChartWheelState extends State<BirthChartWheel>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1200),
  );
  late int _selected = _initialSelection();

  /// Badge positions around the wheel, in placement order.
  static const List<_Slot> _slots = [
    _Slot(76, 148, 38),
    _Slot(286, 148, 38),
    _Slot(103, 201, 46),
    _Slot(251, 201, 46),
    _Slot(167, 221, 67),
  ];

  int _initialSelection() {
    final placements = widget.chart.placements;
    final rising = placements.indexWhere(
      (p) => p.sign.toLowerCase() == widget.chart.risingSign.toLowerCase(),
    );
    return rising >= 0 ? rising : placements.length - 1;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _controller.value = 1;
    } else if (!_controller.isAnimating && _controller.value == 0) {
      _controller.forward();
    }
  }

  @override
  void didUpdateWidget(covariant BirthChartWheel oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.chart.placements != widget.chart.placements) {
      _selected = _initialSelection();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Animation<double> _segment(double start, double end, {Curve? curve}) {
    return CurvedAnimation(
      parent: _controller,
      curve: Interval(start, end, curve: curve ?? AppMotion.emphasized),
    );
  }

  void _select(int index) {
    if (index != _selected) setState(() => _selected = index);
  }

  @override
  Widget build(BuildContext context) {
    final chart = widget.chart;
    final placements = chart.placements.take(_slots.length).toList();
    final selected = placements.isEmpty ? null : placements[_selected];
    final duration = AppMotion.resolve(context, AppMotion.medium);

    return AspectRatio(
      aspectRatio:
          BirthChartWheel.designSize.width / BirthChartWheel.designSize.height,
      child: FittedBox(
        child: SizedBox.fromSize(
          size: BirthChartWheel.designSize,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned.fill(
                child: AnimatedBuilder(
                  animation: _controller,
                  builder: (context, _) => CustomPaint(
                    painter: _RingsPainter(progress: _segment(0, 0.7).value),
                  ),
                ),
              ),
              Positioned(
                left: 95,
                top: 49,
                width: 210,
                height: 210,
                child: _Pop(
                  animation: _segment(0.15, 0.75),
                  child: _WheelCentre(placement: selected, duration: duration),
                ),
              ),
              for (var i = 0; i < placements.length; i++)
                Positioned(
                  left: _slots[i].left,
                  top: _slots[i].top,
                  width: _slots[i].size,
                  height: _slots[i].size,
                  child: _Pop(
                    animation: _segment(
                      0.45 + 0.07 * i,
                      (0.73 + 0.07 * i).clamp(0, 1),
                      curve: AppMotion.spring,
                    ),
                    child: _Badge(
                      placement: placements[i],
                      selected: i == _selected,
                      duration: duration,
                      onTap: () => _select(i),
                    ),
                  ),
                ),
              Positioned(
                left: 0,
                right: 0,
                top: 7,
                child: Column(
                  children: [
                    Text(
                      chart.name,
                      style: AppTextStyles.subheading.copyWith(height: 1.0),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'You • ${chart.birthDate.birthDateLabel}',
                      style: AppTextStyles.caption.copyWith(
                        color: AppColors.grey600,
                        height: 1.0,
                      ),
                    ),
                  ],
                ),
              ),
              Positioned(
                left: 28,
                top: 62,
                child: _SignLabel(
                  sign: chart.sunSign,
                  role: 'Sun sign',
                  iconFirst: true,
                ),
              ),
              Positioned(
                right: 29,
                top: 62,
                child: _SignLabel(
                  sign: chart.moonSign,
                  role: 'Moon sign',
                  iconFirst: false,
                ),
              ),
              Positioned(
                left: 0,
                right: 0,
                top: 288,
                child: FadeTransition(
                  opacity: _segment(0.72, 1),
                  child: _Caption(placement: selected, duration: duration),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Slot {
  const _Slot(this.left, this.top, this.size);

  final double left;
  final double top;
  final double size;
}

/// Artwork for a sign: its illustration and badge tint. Leo uses the
/// design's badge and the lion disc.
class _SignArt {
  const _SignArt({required this.tint, this.illustration, this.badgeImage});

  final Color tint;
  final String? illustration;
  final String? badgeImage;

  static const Map<String, _SignArt> _bySign = {
    'cancer': _SignArt(
      illustration: AppAssets.signCancer,
      tint: Color(0xFF8F91D1),
    ),
    'taurus': _SignArt(
      illustration: AppAssets.signTaurus,
      tint: Color(0xFF7DB893),
    ),
    'virgo': _SignArt(
      illustration: AppAssets.signVirgo,
      tint: Color(0xFFC2A878),
    ),
    'aries': _SignArt(
      illustration: AppAssets.signAries,
      tint: Color(0xFFDE8B86),
    ),
    'leo': _SignArt(
      badgeImage: AppAssets.zodiacLeoBadge,
      tint: Color(0xFFF2A54A),
    ),
  };

  static _SignArt? of(String sign) => _bySign[sign.toLowerCase()];
}

/// Sign illustration drawn with high-quality filtering.
class _SignIllustration extends StatelessWidget {
  const _SignIllustration({required this.asset, required this.size});

  final String asset;
  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: size,
      child: Image.asset(
        asset,
        fit: BoxFit.contain,
        filterQuality: FilterQuality.high,
        excludeFromSemantics: true,
      ),
    );
  }
}

/// Inner disc: the lion disc for Leo, otherwise the plain disc with the
/// selected sign cross-faded in the middle.
class _WheelCentre extends StatelessWidget {
  const _WheelCentre({required this.placement, required this.duration});

  final ChartPlacement? placement;
  final Duration duration;

  @override
  Widget build(BuildContext context) {
    final sign = placement?.sign ?? '';
    final art = _SignArt.of(sign);
    final showsLion = sign.toLowerCase() == 'leo';

    return AnimatedSwitcher(
      duration: duration,
      switchInCurve: AppMotion.emphasized,
      switchOutCurve: Curves.easeIn,
      transitionBuilder: (child, animation) => FadeTransition(
        opacity: animation,
        child: ScaleTransition(
          scale: Tween<double>(begin: 0.92, end: 1).animate(animation),
          child: child,
        ),
      ),
      child: showsLion
          ? Image.asset(
              AppAssets.wheelInner,
              key: const ValueKey('leo'),
              excludeFromSemantics: true,
            )
          : Stack(
              key: ValueKey(sign),
              fit: StackFit.expand,
              children: [
                Image.asset(
                  AppAssets.wheelInnerPlain,
                  excludeFromSemantics: true,
                ),
                Center(
                  child: art?.illustration == null
                      ? SizedBox.square(
                          dimension: 110,
                          child: _SignInitial(sign: sign),
                        )
                      : _SignIllustration(asset: art!.illustration!, size: 112),
                ),
              ],
            ),
    );
  }
}

/// Fallback centre artwork for signs without an illustration.
class _SignInitial extends StatelessWidget {
  const _SignInitial({required this.sign});

  final String sign;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.secondary50,
        border: Border.all(color: AppColors.secondary100, width: 2),
      ),
      child: Center(
        child: Text(
          sign.isEmpty ? '' : sign[0],
          style: AppTextStyles.displayNumeral.copyWith(
            fontSize: 44,
            color: AppColors.teal700,
          ),
        ),
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  const _Badge({
    required this.placement,
    required this.selected,
    required this.duration,
    required this.onTap,
  });

  final ChartPlacement placement;
  final bool selected;
  final Duration duration;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final art = _SignArt.of(placement.sign);
    final Widget face;
    if (art == null) {
      face = _SignInitial(sign: placement.sign);
    } else if (art.badgeImage != null) {
      face = _MutedWhenIdle(
        selected: selected,
        duration: duration,
        child: Image.asset(art.badgeImage!, excludeFromSemantics: true),
      );
    } else {
      face = _SignBadgeFace(art: art, selected: selected, duration: duration);
    }
    return Semantics(
      selected: selected,
      child: PressScale(
        onTap: onTap,
        scale: 0.9,
        semanticLabel: '${placement.sign}, ${placement.body} sign',
        child: AnimatedScale(
          scale: selected ? 1.12 : 1,
          duration: duration,
          curve: AppMotion.spring,
          child: face,
        ),
      ),
    );
  }
}

/// Faded look for badges that are not in focus.
class _MutedWhenIdle extends StatelessWidget {
  const _MutedWhenIdle({
    required this.selected,
    required this.duration,
    required this.child,
  });

  final bool selected;
  final Duration duration;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      opacity: selected ? 1 : 0.55,
      duration: duration,
      child: selected
          ? child
          : ImageFiltered(
              imageFilter: ImageFilter.blur(sigmaX: 0.7, sigmaY: 0.7),
              child: child,
            ),
    );
  }
}

/// Tinted circle with the sign illustration; vivid when selected.
class _SignBadgeFace extends StatelessWidget {
  const _SignBadgeFace({
    required this.art,
    required this.selected,
    required this.duration,
  });

  final _SignArt art;
  final bool selected;
  final Duration duration;

  @override
  Widget build(BuildContext context) {
    final tint = art.tint;
    return LayoutBuilder(
      builder: (context, constraints) {
        final size = constraints.maxWidth;
        return AnimatedContainer(
          duration: duration,
          curve: AppMotion.standard,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: selected
                ? Color.alphaBlend(
                    tint.withValues(alpha: 0.16),
                    AppColors.white,
                  )
                : Color.alphaBlend(
                    tint.withValues(alpha: 0.26),
                    AppColors.white.withValues(alpha: 0.45),
                  ),
            border: Border.all(
              color: selected
                  ? tint.withValues(alpha: 0.95)
                  : AppColors.white.withValues(alpha: 0.75),
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: tint.withValues(alpha: selected ? 0.45 : 0.18),
                blurRadius: selected ? 12 : 6,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Center(
            child: _MutedWhenIdle(
              selected: selected,
              duration: duration,
              child: _SignIllustration(
                asset: art.illustration!,
                size: size * 0.58,
              ),
            ),
          ),
        );
      },
    );
  }
}

class _Caption extends StatelessWidget {
  const _Caption({required this.placement, required this.duration});

  final ChartPlacement? placement;
  final Duration duration;

  @override
  Widget build(BuildContext context) {
    final current = placement;
    return AnimatedSwitcher(
      duration: duration,
      switchInCurve: AppMotion.emphasized,
      child: current == null
          ? const SizedBox.shrink()
          : Column(
              key: ValueKey(current),
              children: [
                Text(
                  current.sign,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.chip.copyWith(
                    fontSize: 14,
                    color: AppColors.ink,
                    height: 1.0,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${current.body} sign',
                  textAlign: TextAlign.center,
                  style: AppTextStyles.caption.copyWith(
                    color: AppColors.grey600,
                    height: 1.0,
                  ),
                ),
              ],
            ),
    );
  }
}

class _Pop extends StatelessWidget {
  const _Pop({required this.animation, required this.child});

  final Animation<double> animation;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: animation.drive(Tween(begin: 0, end: 1)),
      child: ScaleTransition(
        scale: animation.drive(Tween(begin: 0.7, end: 1)),
        child: child,
      ),
    );
  }
}

class _SignLabel extends StatelessWidget {
  const _SignLabel({
    required this.sign,
    required this.role,
    required this.iconFirst,
  });

  final String sign;
  final String role;
  final bool iconFirst;

  static String? _iconFor(String sign) => switch (sign.toLowerCase()) {
    'cancer' => AppAssets.iconCancer,
    'leo' => AppAssets.iconLeo,
    _ => null,
  };

  @override
  Widget build(BuildContext context) {
    final icon = _iconFor(sign);
    final iconWidget = icon == null
        ? const SizedBox(width: 24, height: 24)
        : Image.asset(icon, width: 24, height: 24, excludeFromSemantics: true);
    final text = Column(
      crossAxisAlignment: iconFirst
          ? CrossAxisAlignment.start
          : CrossAxisAlignment.end,
      children: [
        Text(
          sign,
          style: AppTextStyles.subheading.copyWith(fontSize: 13, height: 1.2),
        ),
        const SizedBox(height: 2),
        Text(
          role,
          style: AppTextStyles.caption.copyWith(color: AppColors.grey600),
        ),
      ],
    );
    return Semantics(
      label: '$role: $sign',
      child: ExcludeSemantics(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: iconFirst
              ? [iconWidget, const SizedBox(width: 10), text]
              : [text, const SizedBox(width: 10), iconWidget],
        ),
      ),
    );
  }
}

/// Outer and inner rings drawn as a sweep so they appear to be traced.
class _RingsPainter extends CustomPainter {
  const _RingsPainter({required this.progress});

  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    if (progress <= 0) return;
    final sweep = 2 * math.pi * progress;
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1
      ..strokeCap = StrokeCap.round;

    paint.color = AppColors.teal700.withValues(alpha: 0.18);
    canvas.drawArc(
      Rect.fromCircle(center: const Offset(200, 156), radius: 156),
      -math.pi / 2,
      sweep,
      false,
      paint,
    );
    paint.color = AppColors.teal700.withValues(alpha: 0.3);
    canvas.drawArc(
      Rect.fromCircle(center: const Offset(200, 154), radius: 105),
      -math.pi / 2,
      sweep,
      false,
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant _RingsPainter oldDelegate) =>
      oldDelegate.progress != progress;
}
