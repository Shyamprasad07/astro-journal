import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/theme/app_colors.dart';

/// Pale gradient wash, pre-rendered glow and sparkles behind the chart wheel.
class InsightsBackground extends StatelessWidget {
  const InsightsBackground({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: 0,
      right: 0,
      top: 0,
      height: 560,
      child: ExcludeSemantics(
        child: ClipRect(
          child: Stack(
            children: [
              const Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Color(0xFFE3EBE1),
                        Color(0xFFEFEFDA),
                        Color(0xFFFDF9E6),
                        AppColors.white,
                      ],
                      stops: [0, 0.45, 0.82, 1],
                    ),
                  ),
                ),
              ),
              Positioned(
                left: -276,
                top: -402,
                width: 1085,
                height: 1085,
                child: Image.asset(
                  AppAssets.insightsGlow,
                  fit: BoxFit.fill,
                  excludeFromSemantics: true,
                ),
              ),
              const Positioned.fill(
                child: CustomPaint(painter: _SparklePainter()),
              ),
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                height: 160,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        AppColors.white.withValues(alpha: 0),
                        AppColors.white,
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SparklePainter extends CustomPainter {
  const _SparklePainter();

  static const List<Offset> _points = [
    Offset(28, 63),
    Offset(246, 95),
    Offset(220, 51),
    Offset(95, 62),
    Offset(72, 24),
    Offset(342, 11),
    Offset(228, 63),
    Offset(357, 46),
    Offset(330, 72),
    Offset(395, 67),
    Offset(27, 90),
    Offset(87, 39),
    Offset(176, 49),
    Offset(297, 38),
    Offset(190, 101),
    Offset(397, 79),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final white = Paint()..color = AppColors.white.withValues(alpha: 0.9);
    final teal = Paint()..color = AppColors.teal700.withValues(alpha: 0.22);
    final arc = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1
      ..color = AppColors.white.withValues(alpha: 0.55);

    canvas.drawCircle(const Offset(266, 140), 330, arc);
    canvas.drawCircle(const Offset(266, 140), 290, arc);
    for (var i = 0; i < _points.length; i++) {
      final point = _points[i] + const Offset(0, 24);
      canvas.drawCircle(point, i.isEven ? 2 : 1.4, i % 3 == 0 ? teal : white);
    }
  }

  @override
  bool shouldRepaint(covariant _SparklePainter oldDelegate) => false;
}
