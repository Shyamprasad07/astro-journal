import 'dart:math' as math;
import 'dart:ui' show lerpDouble;

import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/app_motion.dart';
import '../../domain/entities/life_clock.dart';

/// Concentric "life clock" from the Home header. Each ring carries the
/// numerals of one unit and the current value sits on the highlighted axis.
/// When a value changes the ring rotates one step so the next numeral slides
/// into place. Ring fills, resting numerals and moving numerals paint in
/// separate layers so a tick only repaints what moves.
class LifeClockDial extends StatefulWidget {
  const LifeClockDial({
    super.key,
    required this.clock,
    required this.scale,
    required this.center,
  });

  final LifeClock clock;

  /// Ratio between the dial's size and the 402pt design frame.
  final double scale;

  /// Centre of the rings in the parent's coordinates.
  final Offset center;

  /// Design geometry: the dial centre sits 24.8pt inside the right edge and
  /// 304.5pt below the top of the content area at 1x.
  static const double designRightInset = 24.8;
  static const double designCenterY = 304.5;
  static const double outerRadius = 297;

  @override
  State<LifeClockDial> createState() => _LifeClockDialState();
}

class _LifeClockDialState extends State<LifeClockDial>
    with SingleTickerProviderStateMixin {
  late final AnimationController _transition = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 480),
    value: 1,
  )..addStatusListener(_onTransitionStatus);
  final _NumeralCache _cache = _NumeralCache();
  List<bool> _moving = List.filled(_RingSpec.count, false);

  void _onTransitionStatus(AnimationStatus status) {
    if (status == AnimationStatus.completed && _moving.contains(true)) {
      setState(() => _moving = List.filled(_RingSpec.count, false));
    }
  }

  @override
  void didUpdateWidget(covariant LifeClockDial oldWidget) {
    super.didUpdateWidget(oldWidget);
    final previous = oldWidget.clock;
    final next = widget.clock;
    if (previous == next) return;
    if (MediaQuery.disableAnimationsOf(context)) {
      _moving = List.filled(_RingSpec.count, false);
      _transition.value = 1;
      return;
    }
    _moving = [
      previous.years != next.years,
      previous.months != next.months,
      previous.days != next.days,
      previous.hours != next.hours,
      previous.minutes != next.minutes,
      previous.seconds != next.seconds,
    ];
    _transition.forward(from: 0);
  }

  @override
  void dispose() {
    _transition.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final center = widget.center;
    return RepaintBoundary(
      child: Stack(
        fit: StackFit.expand,
        children: [
          RepaintBoundary(
            child: CustomPaint(
              painter: _RingsPainter(center: center, scale: widget.scale),
            ),
          ),
          RepaintBoundary(
            child: CustomPaint(
              painter: _NumeralsPainter(
                clock: widget.clock,
                rings: [
                  for (var i = 0; i < _RingSpec.count; i++)
                    if (!_moving[i]) i,
                ],
                progress: 1,
                center: center,
                scale: widget.scale,
                cache: _cache,
              ),
            ),
          ),
          AnimatedBuilder(
            animation: _transition,
            builder: (context, _) => CustomPaint(
              painter: _NumeralsPainter(
                clock: widget.clock,
                rings: [
                  for (var i = 0; i < _RingSpec.count; i++)
                    if (_moving[i]) i,
                ],
                progress: AppMotion.emphasized.transform(_transition.value),
                center: center,
                scale: widget.scale,
                cache: _cache,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _RingSpec {
  const _RingSpec({
    required this.label,
    required this.inner,
    required this.outer,
    required this.color,
    required this.stepDegrees,
    required this.highlightSize,
    required this.dimSize,
    required this.dimOpacity,
    required this.labelOffset,
    this.modulus,
    this.numeralRadius,
    this.dimColor = AppColors.sandInk,
  });

  final String label;
  final double inner;
  final double outer;
  final Color color;
  final double stepDegrees;
  final double highlightSize;
  final double dimSize;
  final double dimOpacity;
  final Color dimColor;

  /// Horizontal offset of the unit label from the dial centre.
  final double labelOffset;
  final int? modulus;
  final double? numeralRadius;

  double get midRadius => numeralRadius ?? (inner + outer) / 2;

  static const int count = 6;

  static const List<_RingSpec> all = [
    _RingSpec(
      label: 'Yrs',
      inner: 249,
      outer: 297,
      color: AppColors.ringYears,
      stepDegrees: 14,
      highlightSize: 36,
      dimSize: 28,
      dimOpacity: 0.14,
      dimColor: AppColors.black,
      labelOffset: -267,
    ),
    _RingSpec(
      label: 'Mm',
      inner: 203,
      outer: 249,
      color: AppColors.ringMonths,
      stepDegrees: 15,
      highlightSize: 34,
      dimSize: 24,
      dimOpacity: 0.28,
      labelOffset: -219,
      modulus: 12,
    ),
    _RingSpec(
      label: 'Days',
      inner: 155.5,
      outer: 203,
      color: AppColors.ringDays,
      stepDegrees: 15.5,
      highlightSize: 30,
      dimSize: 20,
      dimOpacity: 0.28,
      labelOffset: -173,
      modulus: 31,
    ),
    _RingSpec(
      label: 'Hrs',
      inner: 108,
      outer: 155.5,
      color: AppColors.ringHours,
      stepDegrees: 16,
      highlightSize: 24,
      dimSize: 16,
      dimOpacity: 0.28,
      labelOffset: -128.5,
      modulus: 24,
    ),
    _RingSpec(
      label: 'Mins',
      inner: 61.5,
      outer: 108,
      color: AppColors.ringMinutes,
      stepDegrees: 18,
      highlightSize: 22,
      dimSize: 14,
      dimOpacity: 0.26,
      labelOffset: -81,
      modulus: 60,
    ),
    _RingSpec(
      label: 'Sec',
      inner: 0,
      outer: 61.5,
      color: AppColors.ringSeconds,
      stepDegrees: 22,
      highlightSize: 16,
      dimSize: 10,
      dimOpacity: 0.28,
      labelOffset: -36,
      modulus: 60,
      numeralRadius: 46,
    ),
  ];
}

/// Cache of laid-out numerals keyed by text, quantised size and alpha.
class _NumeralCache {
  final Map<String, TextPainter> _painters = {};
  static const int _maxEntries = 600;

  TextPainter painter(String text, double fontSize, Color color) {
    final size = (fontSize * 2).round() / 2;
    final alpha = (color.a * 20).round() / 20;
    final key = '$text|$size|${color.toARGB32() & 0xFFFFFF}|$alpha';
    final cached = _painters[key];
    if (cached != null) return cached;
    if (_painters.length >= _maxEntries) _painters.clear();
    final painter = TextPainter(
      text: TextSpan(
        text: text,
        style: AppTextStyles.clockNumeral.copyWith(
          fontSize: size,
          letterSpacing: -0.02 * size,
          color: color.withValues(alpha: alpha),
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    return _painters[key] = painter;
  }
}

/// Ring fills and unit labels. Only repaints when the dial is resized.
class _RingsPainter extends CustomPainter {
  _RingsPainter({required this.center, required this.scale});

  final Offset center;
  final double scale;

  static const double _labelRowY = 328.5;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;
    for (final ring in _RingSpec.all) {
      paint.color = ring.color;
      canvas.drawCircle(center, ring.outer * scale, paint);
    }
    final y = _labelRowY * scale;
    for (final ring in _RingSpec.all) {
      final painter = TextPainter(
        text: TextSpan(text: ring.label, style: AppTextStyles.clockRingLabel),
        textDirection: TextDirection.ltr,
      )..layout();
      final x = center.dx + ring.labelOffset * scale;
      painter.paint(
        canvas,
        Offset(x - painter.width / 2, y - painter.height / 2),
      );
    }
  }

  @override
  bool shouldRepaint(covariant _RingsPainter oldDelegate) =>
      oldDelegate.scale != scale || oldDelegate.center != center;
}

/// Numerals for a subset of rings. [progress] is 1 for resting rings and the
/// transition value for rings that are rotating to the next value.
class _NumeralsPainter extends CustomPainter {
  _NumeralsPainter({
    required this.clock,
    required this.rings,
    required this.progress,
    required this.center,
    required this.scale,
    required this.cache,
  });

  final LifeClock clock;
  final List<int> rings;
  final double progress;
  final Offset center;
  final double scale;
  final _NumeralCache cache;

  static const double _highlightAngle = -132 * math.pi / 180;
  static const int _numeralsEachSide = 6;

  List<int> get _values => [
    clock.years,
    clock.months,
    clock.days,
    clock.hours,
    clock.minutes,
    clock.seconds,
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final values = _values;
    final bounds = (Offset.zero & size).inflate(40 * scale);
    for (final index in rings) {
      _paintRing(canvas, bounds, _RingSpec.all[index], values[index]);
    }
  }

  void _paintRing(Canvas canvas, Rect bounds, _RingSpec ring, int value) {
    final step = ring.stepDegrees * math.pi / 180;
    final slide = (1 - progress) * step;
    final radius = ring.midRadius * scale;

    for (var k = -_numeralsEachSide; k <= _numeralsEachSide; k++) {
      final angle = _highlightAngle + k * step + slide;
      final position =
          center + Offset(math.cos(angle), math.sin(angle)) * radius;
      if (!bounds.contains(position)) continue;

      final raw = value + k;
      final modulus = ring.modulus;
      final shown = modulus == null
          ? raw
          : ((raw % modulus) + modulus) % modulus;
      if (shown < 0) continue;

      final emphasis = (1 - (angle - _highlightAngle).abs() / step).clamp(
        0.0,
        1.0,
      );
      final fontSize =
          lerpDouble(ring.dimSize, ring.highlightSize, emphasis)! * scale;
      final color = Color.lerp(
        ring.dimColor.withValues(alpha: ring.dimOpacity),
        AppColors.sandInk,
        emphasis,
      )!;
      final painter = cache.painter('$shown', fontSize, color);

      canvas
        ..save()
        ..translate(position.dx, position.dy)
        ..rotate(angle + math.pi / 2);
      painter.paint(canvas, Offset(-painter.width / 2, -painter.height / 2));
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant _NumeralsPainter oldDelegate) {
    if (oldDelegate.progress != progress ||
        oldDelegate.scale != scale ||
        oldDelegate.center != center ||
        oldDelegate.rings.length != rings.length) {
      return true;
    }
    for (var i = 0; i < rings.length; i++) {
      if (oldDelegate.rings[i] != rings[i]) return true;
    }
    final oldValues = oldDelegate._values;
    final newValues = _values;
    for (final index in rings) {
      if (oldValues[index] != newValues[index]) return true;
    }
    return false;
  }
}
