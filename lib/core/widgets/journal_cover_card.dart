import 'package:material_ui/material_ui.dart';

import '../constants/app_assets.dart';
import '../theme/app_colors.dart';
import '../theme/app_shadows.dart';
import '../theme/app_text_styles.dart';
import 'app_svg.dart';
import 'press_scale.dart';

/// Spiral-bound journal cover from the design, composed from the exported
/// vector layers. Laid out at the Figma size and scaled to the available width.
class JournalCoverCard extends StatelessWidget {
  const JournalCoverCard({
    super.key,
    required this.title,
    required this.signName,
    this.onTap,
  });

  final String title;
  final String signName;
  final VoidCallback? onTap;

  /// Figma frame of the journal, spiral rings included. The cover, the rings
  /// and the open book are all drawn in this coordinate space.
  static const Size designSize = Size(363, 418);

  @override
  Widget build(BuildContext context) {
    return PressScale(
      onTap: onTap,
      scale: 0.985,
      semanticLabel: '$title, $signName. Open journal',
      child: JournalDesignBox(
        child: JournalCoverArt(title: title, signName: signName),
      ),
    );
  }
}

/// Lays [child] out at [JournalCoverCard.designSize] and scales it to fit the
/// available width, keeping the design's aspect ratio.
class JournalDesignBox extends StatelessWidget {
  const JournalDesignBox({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    const size = JournalCoverCard.designSize;
    return AspectRatio(
      aspectRatio: size.width / size.height,
      child: FittedBox(
        child: SizedBox.fromSize(size: size, child: child),
      ),
    );
  }
}

/// The closed cover in [JournalCoverCard.designSize] coordinates. The board
/// starts at [boardLeft]; the spiral binding hangs to its left.
class JournalCoverArt extends StatelessWidget {
  const JournalCoverArt({
    super.key,
    required this.title,
    required this.signName,
    this.showRings = true,
  });

  final String title;
  final String signName;

  /// The open book draws the rings itself, above the turning pages.
  final bool showRings;

  /// Left edge of the cover board, which is also the spine it turns around.
  static const double boardLeft = 28;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        _coverBase(),
        _spineShadow(),
        _zodiacWheel(),
        _centreGlow(),
        _signGlyph(),
        ..._sparkles(),
        ..._corners(),
        _titlePlate(),
        if (showRings) const Positioned.fill(child: JournalSpiralRings()),
        _pageEdge(),
      ],
    );
  }

  Widget _coverBase() {
    return Positioned(
      left: 28,
      top: 0,
      width: 335,
      height: 418,
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          boxShadow: AppShadows.journalCover,
        ),
        child: const AppSvg(AppAssets.journalCoverBase, fit: BoxFit.fill),
      ),
    );
  }

  Widget _spineShadow() {
    return Positioned(
      left: 10,
      top: 0,
      width: 68,
      height: 418,
      child: Image.asset(
        AppAssets.journalSpineShadow,
        fit: BoxFit.fill,
        excludeFromSemantics: true,
      ),
    );
  }

  Widget _zodiacWheel() {
    return Positioned(
      left: 45,
      top: 90,
      width: 300,
      height: 295,
      // Pre-rendered; the 300-path SVG is too slow to rasterise at runtime.
      child: Image.asset(
        AppAssets.journalZodiacWheel,
        fit: BoxFit.fill,
        opacity: const AlwaysStoppedAnimation(0.48),
        excludeFromSemantics: true,
      ),
    );
  }

  Widget _centreGlow() {
    return const Positioned(
      left: 116,
      top: 159,
      width: 158,
      height: 158,
      child: DecoratedBox(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
            colors: [Color(0xFF5797A2), Color(0xFF5797A2), Color(0x005797A2)],
            stops: [0, 0.42, 1],
          ),
        ),
      ),
    );
  }

  Widget _signGlyph() {
    return Positioned(
      left: 172,
      top: 212,
      width: 46,
      child: Column(
        children: [
          const AppSvg(AppAssets.journalLibraGlyph, width: 33, height: 32),
          const SizedBox(height: 4),
          Text(
            signName,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontFamily: AppFonts.geist,
              fontSize: 16,
              fontWeight: FontWeight.w400,
              letterSpacing: -0.32,
              height: 1.293,
              color: AppColors.creamText,
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _sparkles() {
    return [
      const Positioned(
        left: 302,
        top: 130,
        child: AppSvg(AppAssets.journalSparkleLarge, width: 14, height: 14),
      ),
      const Positioned(
        left: 93,
        top: 355,
        child: AppSvg(AppAssets.journalSparkleLarge, width: 14, height: 14),
      ),
      Positioned(
        left: 63,
        top: 309,
        child: Transform.rotate(
          angle: -0.298,
          child: AppSvg(AppAssets.journalSparkleSmall, width: 12, height: 12),
        ),
      ),
      Positioned(
        left: 254,
        top: 95,
        child: Transform.rotate(
          angle: -1.64,
          child: AppSvg(AppAssets.journalSparkleSmall, width: 12, height: 12),
        ),
      ),
    ];
  }

  List<Widget> _corners() {
    const corner = AppSvg(
      AppAssets.journalCoverCorner,
      width: 109.5,
      height: 92.5,
    );
    return [
      const Positioned(left: 42, top: 13, child: corner),
      Positioned(
        left: 238,
        top: 13,
        child: Transform.flip(flipX: true, child: corner),
      ),
      Positioned(
        left: 42,
        top: 312,
        child: Transform.flip(flipY: true, child: corner),
      ),
      Positioned(
        left: 238,
        top: 312,
        child: Transform.flip(flipX: true, flipY: true, child: corner),
      ),
    ];
  }

  Widget _titlePlate() {
    return Positioned(
      left: 95,
      top: 36,
      width: 202,
      height: 44,
      child: Stack(
        fit: StackFit.expand,
        children: [
          const AppSvg(AppAssets.journalCoverTitlePlate, fit: BoxFit.fill),
          Center(
            child: Text(
              title.toUpperCase(),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.journalCoverTitle,
            ),
          ),
        ],
      ),
    );
  }

  Widget _pageEdge() {
    return Positioned(
      right: 0,
      top: 6,
      bottom: 6,
      width: 2,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: AppColors.cream50,
          borderRadius: BorderRadius.circular(1),
        ),
      ),
    );
  }
}

/// The spiral binding in [JournalCoverCard.designSize] coordinates. Each ring
/// carries its own punched hole, so it reads correctly over cover or paper.
class JournalSpiralRings extends StatelessWidget {
  const JournalSpiralRings({super.key});

  static const int _ringCount = 13;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        for (var i = 0; i < _ringCount; i++)
          Positioned(
            left: 11,
            top: 13 + 30.0 * i,
            width: 41,
            height: 14.6,
            child: AppSvg(
              i == 0
                  ? AppAssets.journalSpiralRingTop
                  : AppAssets.journalSpiralRing,
            ),
          ),
      ],
    );
  }
}
