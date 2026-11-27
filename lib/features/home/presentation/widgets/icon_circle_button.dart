import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_shadows.dart';
import '../../../../core/widgets/app_svg.dart';
import '../../../../core/widgets/press_scale.dart';

/// White circular button used for profile and notifications.
class IconCircleButton extends StatelessWidget {
  const IconCircleButton({
    super.key,
    required this.asset,
    required this.semanticLabel,
    required this.onTap,
    required this.iconSize,
    this.size = 48,
  });

  final String asset;
  final String semanticLabel;
  final VoidCallback onTap;
  final Size iconSize;
  final double size;

  @override
  Widget build(BuildContext context) {
    return PressScale(
      onTap: onTap,
      scale: 0.92,
      semanticLabel: semanticLabel,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: AppColors.white,
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.iconButtonBorder),
          boxShadow: AppShadows.iconButton,
        ),
        child: Center(
          child: AppSvg(asset, width: iconSize.width, height: iconSize.height),
        ),
      ),
    );
  }
}
