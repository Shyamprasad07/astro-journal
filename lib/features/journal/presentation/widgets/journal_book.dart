import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_svg.dart';
import '../../../../core/widgets/journal_cover_card.dart';
import 'journal_book_pages.dart';

/// The spiral journal as a stack of leaves bound at the spine, drawn in
/// [JournalCoverCard.designSize] coordinates and scaled to fit.
///
/// Leaf 0 is the cover and the remaining leaves are [pages]. [position] says
/// how far the reader has got: at 0 the book is closed, at `n` the first `n`
/// leaves have been turned and leaf `n` lies on top, and in between leaf
/// `position.floor()` is part-way through turning over the spine in 3D. Only
/// that leaf and the one beneath it are built.
class JournalBook extends StatelessWidget {
  const JournalBook({
    super.key,
    required this.position,
    required this.title,
    required this.signName,
    required this.pages,
  });

  final double position;
  final String title;
  final String signName;
  final List<Widget> pages;

  /// Back board the pages rest on; the cover leaf has the same rectangle.
  static const Rect boardRect = Rect.fromLTWH(
    JournalCoverArt.boardLeft,
    0,
    335,
    418,
  );

  /// A paper leaf: inset inside the board and pierced by the rings.
  static const Rect pageRect = Rect.fromLTWH(34, 7, 322, 404);

  static const BorderRadius _boardRadius = BorderRadius.all(
    Radius.circular(12),
  );

  /// Perspective strength: how much a turning leaf grows as it lifts.
  static const double _perspective = 0.0008;

  int get _leafCount => pages.length + 1;

  @override
  Widget build(BuildContext context) {
    final p = position.clamp(0.0, (_leafCount - 1).toDouble());
    final top = p.floor();
    final turn = p - top;
    return JournalDesignBox(
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          _board(opened: p.clamp(0.0, 1.0)),
          ..._sheetEdges(count: math.min(2, _leafCount - top - 2)),
          if (top + 1 < _leafCount)
            _leaf(top + 1, angle: 0, castShadow: math.sin(turn * math.pi)),
          _leaf(top, angle: turn * math.pi, interactive: turn == 0),
          const Positioned.fill(child: JournalSpiralRings()),
        ],
      ),
    );
  }

  Widget _board({required double opened}) {
    return Positioned.fromRect(
      rect: boardRect,
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: _boardRadius,
          boxShadow: [
            BoxShadow(
              color: AppColors.black.withValues(alpha: 0.35 * opened),
              offset: const Offset(0, 8),
              blurRadius: 24,
            ),
          ],
        ),
        child: const AppSvg(AppAssets.journalCoverBase, fit: BoxFit.fill),
      ),
    );
  }

  /// Edges of the pages further down the stack, peeking past the top leaf.
  List<Widget> _sheetEdges({required int count}) {
    const offsets = [Offset(4, 3.5), Offset(2, 1.75)];
    return [
      for (final offset in offsets.skip(offsets.length - math.max(count, 0)))
        Positioned.fromRect(
          rect: pageRect.shift(offset),
          child: const DecoratedBox(
            decoration: BoxDecoration(
              borderRadius: BookPaper.radius,
              color: AppColors.paperShade,
              border: Border.fromBorderSide(
                BorderSide(color: AppColors.paperEdge, width: 0.6),
              ),
            ),
          ),
        ),
    ];
  }

  /// Leaf [index] rotated [angle] radians about its left edge (the spine).
  /// Past a quarter turn its back is showing. [castShadow] darkens it where a
  /// leaf turning above it blocks the light.
  Widget _leaf(
    int index, {
    required double angle,
    double castShadow = 0,
    bool interactive = false,
  }) {
    final isCover = index == 0;
    final radius = isCover ? _boardRadius : BookPaper.radius;
    final showBack = angle > math.pi / 2;
    // Light falls away as the leaf rises toward edge-on.
    final tilt = showBack ? math.pi - angle : angle;
    final shade = 0.32 * tilt / (math.pi / 2);

    return Positioned.fromRect(
      key: ValueKey(index),
      rect: isCover ? boardRect : pageRect,
      child: IgnorePointer(
        ignoring: !interactive,
        child: ExcludeSemantics(
          excluding: !interactive,
          child: Transform(
            alignment: Alignment.centerLeft,
            transform: Matrix4.identity()
              ..setEntry(3, 2, _perspective)
              ..rotateY(angle),
            child: Stack(
              clipBehavior: Clip.none,
              fit: StackFit.expand,
              children: [
                Offstage(
                  offstage: showBack,
                  child: RepaintBoundary(
                    child: isCover ? _coverFace() : pages[index - 1],
                  ),
                ),
                if (showBack)
                  DecoratedBox(
                    decoration: BoxDecoration(
                      borderRadius: radius,
                      color: isCover ? AppColors.teal800 : AppColors.paperShade,
                    ),
                  ),
                IgnorePointer(
                  child: DecoratedBox(
                    decoration: castShadow > 0
                        ? BoxDecoration(
                            borderRadius: radius,
                            gradient: LinearGradient(
                              colors: [
                                AppColors.black.withValues(
                                  alpha: 0.34 * castShadow,
                                ),
                                AppColors.black.withValues(
                                  alpha: 0.06 * castShadow,
                                ),
                                AppColors.black.withValues(alpha: 0),
                              ],
                              stops: const [0, 0.55, 1],
                            ),
                          )
                        : BoxDecoration(
                            borderRadius: radius,
                            color: AppColors.black.withValues(alpha: shade),
                          ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// The cover art is drawn across the full design frame, so shift it left
  /// to line its board up with the leaf.
  Widget _coverFace() {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Positioned(
          left: -boardRect.left,
          top: 0,
          width: JournalCoverCard.designSize.width,
          height: JournalCoverCard.designSize.height,
          child: JournalCoverArt(
            title: title,
            signName: signName,
            showRings: false,
          ),
        ),
      ],
    );
  }
}
