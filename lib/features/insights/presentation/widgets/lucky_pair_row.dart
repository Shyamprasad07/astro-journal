import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/app_motion.dart';
import '../../../../core/widgets/ornament_divider.dart';
import '../../domain/entities/astrology_insight.dart';

/// `Favourable Direction` compass and `Lucky Colour` clover, side by side.
class LuckyPairRow extends StatelessWidget {
  const LuckyPairRow({
    super.key,
    required this.direction,
    required this.colour,
  });

  final String direction;
  final LuckyColour colour;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: _DirectionColumn(direction: direction)),
        Expanded(child: _ColourColumn(colour: colour)),
      ],
    );
  }
}

const TextStyle _pairTitle = TextStyle(
  fontFamily: AppFonts.geist,
  fontSize: 15,
  fontWeight: FontWeight.w600,
  letterSpacing: -0.3,
  height: 1.4,
  color: AppColors.ink,
);

final TextStyle _pairValue = _pairTitle.copyWith(color: AppColors.teal700);

class _DirectionColumn extends StatelessWidget {
  const _DirectionColumn({required this.direction});

  final String direction;

  static const Map<String, double> _bearings = {
    'north': 0,
    'north-east': 45,
    'east': 90,
    'south-east': 135,
    'south': 180,
    'south-west': 225,
    'west': 270,
    'north-west': 315,
  };

  @override
  Widget build(BuildContext context) {
    final bearing = _bearings[direction.toLowerCase()] ?? 0;
    const letterStyle = TextStyle(
      fontFamily: AppFonts.satoshi,
      fontSize: 12,
      fontWeight: FontWeight.w700,
      height: 1.0,
      color: AppColors.teal700,
    );

    return Semantics(
      label: 'Favourable direction: $direction',
      child: ExcludeSemantics(
        child: Column(
          children: [
            const FittedBox(
              fit: BoxFit.scaleDown,
              child: Text('Favourable Direction', style: _pairTitle),
            ),
            const SizedBox(height: 7),
            SizedBox(
              width: 99,
              height: 116,
              child: Stack(
                children: [
                  const Positioned(
                    left: 47,
                    top: 8,
                    child: Text('N', style: letterStyle),
                  ),
                  const Positioned(
                    right: 0,
                    top: 52,
                    child: Text('E', style: letterStyle),
                  ),
                  const Positioned(
                    left: 0,
                    top: 52,
                    child: Text('W', style: letterStyle),
                  ),
                  const Positioned(
                    left: 48,
                    bottom: 8,
                    child: Text('S', style: letterStyle),
                  ),
                  // The asset includes the glow, so it is larger than the rose.
                  Positioned(
                    left: -2.5,
                    top: 6,
                    child: AnimatedRotation(
                      turns: bearing / 360,
                      duration: AppMotion.resolve(context, AppMotion.slow),
                      curve: AppMotion.emphasized,
                      child: Image.asset(
                        AppAssets.compassRose,
                        width: 104,
                        height: 104,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            OrnamentLabel(direction, style: _pairValue),
          ],
        ),
      ),
    );
  }
}

class _ColourColumn extends StatelessWidget {
  const _ColourColumn({required this.colour});

  final LuckyColour colour;

  @override
  Widget build(BuildContext context) {
    final tint = Color(colour.argb);
    final isDesignPink = colour.argb == AppColors.luckyPink.toARGB32();
    return Semantics(
      label: 'Lucky colour: ${colour.name}',
      child: ExcludeSemantics(
        child: Column(
          children: [
            const FittedBox(
              fit: BoxFit.scaleDown,
              child: Text('Lucky Colour', style: _pairTitle),
            ),
            const SizedBox(height: 7),
            SizedBox(
              width: 99,
              height: 116,
              child: Center(
                child: AnimatedSwitcher(
                  duration: AppMotion.resolve(context, AppMotion.slow),
                  switchInCurve: AppMotion.emphasized,
                  child: Image.asset(
                    AppAssets.clover,
                    key: ValueKey(colour.argb),
                    width: 98,
                    height: 96,
                    color: isDesignPink ? null : tint,
                    colorBlendMode: isDesignPink ? null : BlendMode.srcIn,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            OrnamentLabel(colour.name, style: _pairValue),
          ],
        ),
      ),
    );
  }
}
