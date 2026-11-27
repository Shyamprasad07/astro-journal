import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/app_motion.dart';
import '../../../../core/extensions/date_formatting.dart';
import '../../../../core/widgets/app_svg.dart';
import '../../../../core/widgets/section_label.dart';
import '../../domain/entities/daily_horoscope.dart';

/// `TODAY’S HOROSCOPE` label, the dark gradient card and the zodiac coin
/// that overlaps its top-right corner.
class HoroscopeSection extends StatelessWidget {
  const HoroscopeSection({super.key, required this.horoscope});

  final DailyHoroscope horoscope;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SectionLabel('Today’s Horoscope'),
            const SizedBox(height: AppSpacing.lg),
            _HoroscopeCard(horoscope: horoscope),
          ],
        ),
        Positioned(
          right: 22,
          top: 8,
          child: ExcludeSemantics(
            child: Transform(
              alignment: Alignment.center,
              transform: Matrix4.identity()
                ..multiply(Matrix4.skewX(-14 * math.pi / 180))
                ..scaleByDouble(1, 0.97, 1, 1),
              child: const AppSvg(
                AppAssets.geminiCoin,
                width: 78,
                height: 79.4,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _HoroscopeCard extends StatefulWidget {
  const _HoroscopeCard({required this.horoscope});

  final DailyHoroscope horoscope;

  @override
  State<_HoroscopeCard> createState() => _HoroscopeCardState();
}

class _HoroscopeCardState extends State<_HoroscopeCard> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final horoscope = widget.horoscope;
    final duration = AppMotion.resolve(context, AppMotion.medium);

    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: const BoxDecoration(
        borderRadius: AppRadius.card,
        gradient: LinearGradient(
          colors: [AppColors.teal800, AppColors.teal900, AppColors.teal950],
          stops: [0, 0.5, 1],
        ),
      ),
      child: Stack(
        children: [
          const Positioned.fill(
            child: ExcludeSemantics(
              child: CustomPaint(painter: _RaysPainter()),
            ),
          ),
          const Positioned(
            right: 20,
            top: 21,
            child: ExcludeSemantics(
              child: AppSvg(AppAssets.horoscopeStars, width: 120, height: 86),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(19, 18, 19, 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  horoscope.sign,
                  style: AppTextStyles.bodyLargeBold.copyWith(
                    fontSize: 20,
                    letterSpacing: -0.4,
                    color: AppColors.white,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  horoscope.date.longDate,
                  style: AppTextStyles.bodySmallMedium.copyWith(
                    height: 1.38,
                    color: AppColors.white.withValues(alpha: 0.43),
                  ),
                ),
                const SizedBox(height: 22),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 257),
                  child: Text(
                    horoscope.summary,
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: AppColors.white,
                    ),
                  ),
                ),
                AnimatedSize(
                  duration: duration,
                  curve: AppMotion.emphasized,
                  alignment: Alignment.topCenter,
                  child: _expanded
                      ? Padding(
                          padding: const EdgeInsets.only(top: 10),
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 257),
                            child: Text(
                              horoscope.details,
                              style: AppTextStyles.bodyMedium.copyWith(
                                color: AppColors.white.withValues(alpha: 0.86),
                              ),
                            ),
                          ),
                        )
                      : const SizedBox(width: double.infinity),
                ),
                const SizedBox(height: 6),
                Align(
                  alignment: Alignment.centerRight,
                  child: _ReadMoreButton(
                    expanded: _expanded,
                    onTap: () => setState(() => _expanded = !_expanded),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ReadMoreButton extends StatelessWidget {
  const _ReadMoreButton({required this.expanded, required this.onTap});

  final bool expanded;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final duration = AppMotion.resolve(context, AppMotion.medium);
    return Semantics(
      button: true,
      expanded: expanded,
      label: expanded ? 'Read less' : 'Read more',
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                expanded ? 'Read less' : 'Read more',
                style: AppTextStyles.readMore,
              ),
              const SizedBox(width: 4),
              AnimatedRotation(
                turns: expanded ? 0.25 : 0.5,
                duration: duration,
                curve: AppMotion.emphasized,
                child: const AppSvg(
                  AppAssets.chevronReadMore,
                  width: 5,
                  height: 9,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Soft teal light rays behind the coin.
class _RaysPainter extends CustomPainter {
  const _RaysPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.primary.withValues(alpha: 0.55)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 14);
    final originX = size.width - 351;

    void ray(Offset a, Offset b, Offset c, double rotation, Offset pivot) {
      final path = Path()
        ..moveTo(a.dx, a.dy)
        ..lineTo(b.dx, b.dy)
        ..lineTo(c.dx, c.dy)
        ..close();
      canvas
        ..save()
        ..translate(originX + pivot.dx, pivot.dy)
        ..rotate(rotation)
        ..translate(-pivot.dx, -pivot.dy)
        ..drawPath(path, paint)
        ..restore();
    }

    ray(
      const Offset(224, 124),
      const Offset(273, -4),
      const Offset(297, -4),
      0,
      const Offset(260, 60),
    );
    ray(
      const Offset(236, 154),
      const Offset(327, 6),
      const Offset(310, 3),
      -8.92 * math.pi / 180,
      const Offset(282, 79),
    );
    ray(
      const Offset(229, 108),
      const Offset(257, -9),
      const Offset(240, -4),
      15.72 * math.pi / 180,
      const Offset(243, 51),
    );
  }

  @override
  bool shouldRepaint(covariant _RaysPainter oldDelegate) => false;
}
