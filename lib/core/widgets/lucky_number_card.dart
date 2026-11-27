import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../constants/app_assets.dart';
import '../theme/app_colors.dart';
import '../theme/app_radius.dart';
import '../theme/app_text_styles.dart';
import '../utils/app_motion.dart';
import 'app_svg.dart';
import 'press_scale.dart';

/// Numerology card with the planet illustration, scattered numerals and
/// today's guidance. Used on Home (number hidden) and Insights (revealed).
class LuckyNumberCard extends StatelessWidget {
  const LuckyNumberCard({
    super.key,
    required this.luckyNumber,
    required this.revealed,
    required this.guidance,
    this.largeTitle = false,
    this.onTap,
  });

  final int luckyNumber;
  final bool revealed;
  final String guidance;
  final bool largeTitle;
  final VoidCallback? onTap;

  static const double _designWidth = 349;
  static const double _artHeight = 228;

  @override
  Widget build(BuildContext context) {
    final titleStyle = largeTitle
        ? AppTextStyles.subheading.copyWith(color: AppColors.tealLabel)
        : const TextStyle(
            fontFamily: AppFonts.satoshi,
            fontSize: 12,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.24,
            height: 1.38,
            color: AppColors.tealLabel,
          );

    return PressScale(
      onTap: onTap,
      scale: 0.985,
      semanticLabel: revealed
          ? 'Lucky number $luckyNumber. $guidance'
          : 'Lucky number. $guidance',
      child: Container(
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          borderRadius: AppRadius.cardMedium,
          border: Border.all(color: AppColors.creamBorder),
          gradient: const LinearGradient(
            begin: Alignment(-0.72, 0.69),
            end: Alignment(0.72, -0.69),
            colors: [AppColors.creamGlow, AppColors.sand400],
            stops: [0.339, 0.992],
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            FittedBox(
              fit: BoxFit.fitWidth,
              child: SizedBox(
                width: _designWidth,
                height: _artHeight,
                child: _LuckyNumberArt(
                  luckyNumber: luckyNumber,
                  revealed: revealed,
                  title: 'Lucky Number',
                  titleStyle: titleStyle,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Today’s guidance:',
                    style: AppTextStyles.bodyBold,
                  ),
                  const SizedBox(height: 7),
                  Text(guidance, style: AppTextStyles.bodyMedium),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LuckyNumberArt extends StatelessWidget {
  const _LuckyNumberArt({
    required this.luckyNumber,
    required this.revealed,
    required this.title,
    required this.titleStyle,
  });

  final int luckyNumber;
  final bool revealed;
  final String title;
  final TextStyle titleStyle;

  static const List<_BackgroundNumeral> _background = [
    _BackgroundNumeral('7', 41.4, 18, 77),
    _BackgroundNumeral('6', 41.4, 80, 149),
    _BackgroundNumeral('3', 41.4, 228, 48),
    _BackgroundNumeral('9', 41.4, 250, 155),
    _BackgroundNumeral('2', 26.07, 282, 89),
    _BackgroundNumeral('1', 16.87, 321, 100),
    _BackgroundNumeral('4', 26.07, 30, 129),
    _BackgroundNumeral('1', 26.07, 90, 54),
    _BackgroundNumeral('5', 18.4, 319, 157),
    _BackgroundNumeral('8', 18.4, 299, 41),
    _BackgroundNumeral('8', 18.4, 74, 104),
    _BackgroundNumeral('2', 18.4, 52, 34),
  ];

  // Numerals floating on the sphere; offsets are relative to the sphere group.
  static const List<_SphereNumeral> _sphere = [
    _SphereNumeral('2', 32.8, 44.2, 0.28, skew: -11),
    _SphereNumeral('7', 34.2, 65.8, 0.14, skew: -11, rotate: -32),
    _SphereNumeral('4', 85.7, 26, 0.28, skew: 15),
    _SphereNumeral('9', 34, 25.5, 0.28, skew: -18),
    _SphereNumeral('7', 92.2, 44.7, 0.28, rotate: -13),
    _SphereNumeral('3', 50.8, 15.2, 0.28, skew: -18, gradient: true),
    _SphereNumeral('1', 54.2, 76.3, 0.28, skew: 20, gradient: true),
    _SphereNumeral('8', 68.9, 76.9, 0.28, skew: -21, gradient: true),
    _SphereNumeral('2', 88.2, 65.3, 0.11, skew: -21),
    _SphereNumeral('6', 69, 15, 0.28, skew: 20, gradient: true),
  ];

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Positioned(
          top: 16,
          left: 0,
          right: 0,
          child: Center(child: Text(title, style: titleStyle)),
        ),
        for (final n in _background) n.build(),
        const Positioned(
          left: 130,
          top: 45,
          width: 89,
          height: 89,
          child: DecoratedBox(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [Color(0xFF87DBEA), AppColors.teal700],
              ),
            ),
          ),
        ),
        for (final n in _sphere) n.build(offset: const Offset(105, 45)),
        Positioned(
          left: 161.8,
          top: 90 - 17.7,
          child: AnimatedDefaultTextStyle(
            duration: AppMotion.resolve(context, AppMotion.slow),
            style: AppTextStyles.displayNumeral.copyWith(
              fontSize: 35.355,
              color: AppColors.white.withValues(alpha: revealed ? 1 : 0.08),
            ),
            child: Text('$luckyNumber'),
          ),
        ),
        Positioned(
          left: 105,
          top: 74.7,
          width: 135.4,
          height: 40,
          child: Transform.rotate(
            angle: 2.23 * math.pi / 180,
            child: const Center(
              child: AppSvg(AppAssets.luckyRing, width: 134.1, height: 34.8),
            ),
          ),
        ),
        const Positioned(
          left: 129,
          top: 147,
          child: AppSvg(AppAssets.luckyCube, width: 89, height: 84),
        ),
      ],
    );
  }
}

/// Faint gradient numeral scattered across the card background.
class _BackgroundNumeral {
  const _BackgroundNumeral(this.text, this.size, this.left, this.centerY);

  final String text;
  final double size;
  final double left;
  final double centerY;

  Widget build() {
    final shader = const LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [Color(0x2E65604D), Color(0x2EFEF6D4)],
      stops: [0.357, 0.996],
    ).createShader(Rect.fromLTWH(0, 0, size, size));
    return Positioned(
      left: left,
      top: centerY - size / 2,
      child: Text(
        text,
        style: TextStyle(
          fontFamily: AppFonts.geist,
          fontSize: size,
          fontWeight: FontWeight.w600,
          height: 1.0,
          letterSpacing: -0.02 * size,
          foreground: Paint()..shader = shader,
        ),
      ),
    );
  }
}

/// Small numeral floating on the sphere.
class _SphereNumeral {
  const _SphereNumeral(
    this.text,
    this.left,
    this.centerY,
    this.opacity, {
    this.skew = 0,
    this.rotate = 0,
    this.gradient = false,
  });

  final String text;
  final double left;
  final double centerY;
  final double opacity;
  final double skew;
  final double rotate;
  final bool gradient;

  static const double _size = 15.875;

  Widget build({required Offset offset}) {
    final TextStyle style;
    if (gradient) {
      final shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          AppColors.white.withValues(alpha: opacity),
          const Color(0xFF4996A5).withValues(alpha: opacity),
        ],
        stops: const [0.22, 0.8],
      ).createShader(const Rect.fromLTWH(0, 0, _size, _size));
      style = TextStyle(
        fontFamily: AppFonts.geist,
        fontSize: _size,
        fontWeight: FontWeight.w400,
        letterSpacing: -0.3175,
        height: 1.0,
        foreground: Paint()..shader = shader,
      );
    } else {
      style = TextStyle(
        fontFamily: AppFonts.geist,
        fontSize: _size,
        fontWeight: FontWeight.w400,
        letterSpacing: -0.3175,
        height: 1.0,
        color: AppColors.white.withValues(alpha: opacity),
      );
    }
    final transform = Matrix4.identity()
      ..rotateZ(rotate * math.pi / 180)
      ..multiply(Matrix4.skewX(skew * math.pi / 180));

    return Positioned(
      left: offset.dx + left,
      top: offset.dy + centerY - _size / 2,
      child: Transform(
        alignment: Alignment.center,
        transform: transform,
        child: Text(text, style: style),
      ),
    );
  }
}
