import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../domain/entities/insights_period.dart';

/// Cream horoscope card with a faint natal-chart decoration.
class InsightsHoroscopeCard extends StatelessWidget {
  const InsightsHoroscopeCard({
    super.key,
    required this.period,
    required this.text,
  });

  final InsightsPeriod period;
  final String text;

  String get _title => switch (period) {
    InsightsPeriod.yesterday => 'Yesterday’s horoscope',
    InsightsPeriod.today => 'Your today’s horoscope',
    InsightsPeriod.tomorrow => 'Tomorrow’s horoscope',
    InsightsPeriod.week => 'This week’s horoscope',
    InsightsPeriod.month => 'This month’s horoscope',
    InsightsPeriod.year => 'This year’s horoscope',
  };

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: AppColors.cream100,
        borderRadius: AppRadius.cardSmall,
        border: Border.all(color: AppColors.cream250),
      ),
      child: Stack(
        children: [
          const Positioned.fill(
            child: ExcludeSemantics(
              child: CustomPaint(painter: _ChartDecorationPainter()),
            ),
          ),
          Positioned(
            right: 36,
            bottom: 2,
            child: ExcludeSemantics(
              child: Image.asset(
                AppAssets.iconLeo,
                width: 26,
                height: 26,
                opacity: const AlwaysStoppedAnimation(0.16),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(17, 26, 17, 26),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(_title, style: AppTextStyles.subheading),
                const SizedBox(height: 6),
                Text(text, style: AppTextStyles.paragraph),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ChartDecorationPainter extends CustomPainter {
  const _ChartDecorationPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width - 39, size.height - 8);
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.8
      ..color = AppColors.teal700.withValues(alpha: 0.12);

    for (final radius in [122.0, 100.0, 78.0, 48.0]) {
      canvas.drawCircle(center, radius, paint);
    }
    for (var i = 0; i < 12; i++) {
      final angle = i * math.pi / 6;
      final direction = Offset(math.cos(angle), math.sin(angle));
      canvas.drawLine(center + direction * 78, center + direction * 122, paint);
    }
    final dot = Paint()..color = AppColors.teal700.withValues(alpha: 0.18);
    for (final point in const [
      Offset(-96, -58),
      Offset(-70, -84),
      Offset(-40, -102),
      Offset(-112, -20),
      Offset(-58, -30),
    ]) {
      canvas.drawCircle(center + point, 1.4, dot);
    }
  }

  @override
  bool shouldRepaint(covariant _ChartDecorationPainter oldDelegate) => false;
}
