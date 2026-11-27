import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/app_layout.dart';
import '../../../../core/utils/app_motion.dart';
import 'icon_circle_button.dart';

/// Pinned bar that slides in once the large Home header has scrolled away,
/// keeping the user's name and the profile / notification actions reachable.
class HomeCompactBar extends StatelessWidget {
  const HomeCompactBar({
    super.key,
    required this.visible,
    required this.name,
    required this.onProfileTap,
    required this.onNotificationsTap,
  });

  final bool visible;
  final String name;
  final VoidCallback onProfileTap;
  final VoidCallback onNotificationsTap;

  static const double height = 60;

  @override
  Widget build(BuildContext context) {
    final topInset = MediaQuery.viewPaddingOf(context).top;
    final duration = AppMotion.resolve(context, AppMotion.medium);

    return LayoutBuilder(
      builder: (context, constraints) => _buildBar(
        context,
        AppLayout.pagePadding(constraints.maxWidth),
        topInset,
        duration,
      ),
    );
  }

  Widget _buildBar(
    BuildContext context,
    EdgeInsets gutter,
    double topInset,
    Duration duration,
  ) {
    return IgnorePointer(
      ignoring: !visible,
      child: ExcludeSemantics(
        excluding: !visible,
        child: AnimatedSlide(
          offset: visible ? Offset.zero : const Offset(0, -0.35),
          duration: duration,
          curve: AppMotion.emphasized,
          child: AnimatedOpacity(
            opacity: visible ? 1 : 0,
            duration: duration,
            curve: AppMotion.standard,
            child: Container(
              padding: EdgeInsets.only(
                top: topInset,
                left: gutter.left,
                right: gutter.right,
              ),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [AppColors.teal800, AppColors.teal950],
                ),
                boxShadow: [
                  BoxShadow(
                    color: Color(0x33000000),
                    offset: Offset(0, 4),
                    blurRadius: 16,
                  ),
                ],
              ),
              child: SizedBox(
                height: height,
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.screenTitleCompact.copyWith(
                          color: AppColors.grey200,
                        ),
                      ),
                    ),
                    IconCircleButton(
                      asset: AppAssets.iconProfile,
                      iconSize: const Size(13.5, 19),
                      size: 40,
                      semanticLabel: 'Profile',
                      onTap: onProfileTap,
                    ),
                    const SizedBox(width: AppSpacing.md),
                    IconCircleButton(
                      asset: AppAssets.iconBell,
                      iconSize: const Size(15.5, 19),
                      size: 40,
                      semanticLabel: 'Notifications',
                      onTap: onNotificationsTap,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
