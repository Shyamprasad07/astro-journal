import 'package:material_ui/material_ui.dart';

import '../constants/app_assets.dart';
import '../theme/app_colors.dart';
import 'app_svg.dart';

/// Decorative `—•✦•—` divider. The [compact] variant drops the gradient lines.
class OrnamentDivider extends StatelessWidget {
  const OrnamentDivider({super.key, this.compact = false});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    if (!compact) {
      return const Center(
        child: AppSvg(AppAssets.ornamentDivider, width: 204, height: 17),
      );
    }
    return const Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _Dot(size: 2),
        SizedBox(width: 9),
        _Dot(size: 4),
        SizedBox(width: 3),
        AppSvg(AppAssets.ornamentStar, width: 16, height: 17),
        SizedBox(width: 3),
        _Dot(size: 4),
        SizedBox(width: 9),
        _Dot(size: 2),
      ],
    );
  }
}

/// `—•  Label  •—` ornament used under the compass and lucky colour.
class OrnamentLabel extends StatelessWidget {
  const OrnamentLabel(this.text, {super.key, required this.style});

  final String text;
  final TextStyle style;

  @override
  Widget build(BuildContext context) {
    // Scale down rather than overflow on narrow columns.
    return FittedBox(
      fit: BoxFit.scaleDown,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const _Line(),
          const SizedBox(width: 3),
          const _DotCluster(),
          const SizedBox(width: 7),
          Text(text, style: style, maxLines: 1),
          const SizedBox(width: 7),
          const _DotCluster(),
          const SizedBox(width: 3),
          const _Line(),
        ],
      ),
    );
  }
}

class _DotCluster extends StatelessWidget {
  const _DotCluster();

  @override
  Widget build(BuildContext context) {
    return const Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _Dot(size: 1.7),
        SizedBox(width: 3.3),
        _Dot(size: 5),
        SizedBox(width: 3.3),
        _Dot(size: 1.7),
      ],
    );
  }
}

class _Line extends StatelessWidget {
  const _Line();

  @override
  Widget build(BuildContext context) {
    return Container(width: 24.5, height: 1, color: AppColors.teal700);
  }
}

class _Dot extends StatelessWidget {
  const _Dot({required this.size});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: const BoxDecoration(
        color: AppColors.teal700,
        shape: BoxShape.circle,
      ),
    );
  }
}
