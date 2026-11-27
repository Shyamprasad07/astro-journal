import 'package:material_ui/material_ui.dart';

import '../constants/app_assets.dart';
import '../theme/app_colors.dart';
import '../theme/app_shadows.dart';
import '../theme/app_spacing.dart';
import '../theme/app_text_styles.dart';
import '../utils/app_motion.dart';
import 'app_svg.dart';

/// Destination shown in [AppBottomNavBar].
class AppNavDestination {
  const AppNavDestination({
    required this.label,
    required this.icon,
    required this.iconSize,
  });

  final String label;
  final String icon;
  final Size iconSize;
}

const List<AppNavDestination> appNavDestinations = [
  AppNavDestination(
    label: 'Home',
    icon: AppAssets.navHome,
    iconSize: Size(21, 21),
  ),
  AppNavDestination(
    label: 'Goals',
    icon: AppAssets.navGoals,
    iconSize: Size(24.9, 23.8),
  ),
  AppNavDestination(
    label: 'Journal',
    icon: AppAssets.navJournal,
    iconSize: Size(22, 24.5),
  ),
  AppNavDestination(
    label: 'Insights',
    icon: AppAssets.navInsights,
    iconSize: Size(27.2, 21.2),
  ),
];

/// Custom bottom navigation bar matching the Figma `R` component: white bar,
/// soft upward shadow and a teal marker that slides to the active destination.
class AppBottomNavBar extends StatelessWidget {
  const AppBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onSelected,
  });

  final int currentIndex;
  final ValueChanged<int> onSelected;

  static const double _contentHeight = 64;
  static const double _markerInset = 11.4;

  @override
  Widget build(BuildContext context) {
    final bottomPadding = MediaQuery.viewPaddingOf(context).bottom;
    final duration = AppMotion.resolve(context, AppMotion.medium);
    final destinations = appNavDestinations;

    return Container(
      decoration: const BoxDecoration(
        color: AppColors.white,
        boxShadow: AppShadows.bottomNav,
      ),
      padding: EdgeInsets.only(bottom: bottomPadding),
      child: SizedBox(
        height: _contentHeight,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            // Lift the marker so its tab sits flush with the top edge.
            Positioned(
              left: 0,
              right: 0,
              top: -_markerInset,
              child: AnimatedAlign(
                duration: duration,
                curve: AppMotion.emphasized,
                alignment: Alignment(
                  -1 + (2 * currentIndex + 1) / destinations.length,
                  -1,
                ),
                child: FractionallySizedBox(
                  widthFactor: 1 / destinations.length,
                  child: const Center(
                    child: AppSvg(
                      AppAssets.navActiveMarker,
                      width: 65.6,
                      height: 40.3,
                    ),
                  ),
                ),
              ),
            ),
            Row(
              children: [
                for (var i = 0; i < destinations.length; i++)
                  Expanded(
                    child: _NavItem(
                      destination: destinations[i],
                      selected: i == currentIndex,
                      onTap: () => onSelected(i),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.destination,
    required this.selected,
    required this.onTap,
  });

  final AppNavDestination destination;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      label: '${destination.label} tab',
      child: InkResponse(
        onTap: onTap,
        radius: 40,
        highlightShape: BoxShape.rectangle,
        containedInkWell: true,
        child: SizedBox(
          height: AppBottomNavBar._contentHeight,
          child: NavDestinationContent(
            destination: destination,
            selected: selected,
            labelStyle: AppTextStyles.navLabel,
            selectedLabelStyle: AppTextStyles.navLabelActive,
          ),
        ),
      ),
    );
  }
}

/// Icon and label of a destination with an animated tint; shared by the
/// bottom bar and the side rail.
class NavDestinationContent extends StatelessWidget {
  const NavDestinationContent({
    super.key,
    required this.destination,
    required this.selected,
    required this.labelStyle,
    required this.selectedLabelStyle,
  });

  final AppNavDestination destination;
  final bool selected;
  final TextStyle labelStyle;
  final TextStyle selectedLabelStyle;

  @override
  Widget build(BuildContext context) {
    final duration = AppMotion.resolve(context, AppMotion.medium);
    final isHome = destination.icon == AppAssets.navHome;

    return TweenAnimationBuilder<Color?>(
      duration: duration,
      tween: ColorTween(end: selected ? AppColors.primary : AppColors.grey400),
      builder: (context, color, _) {
        final tint = color ?? AppColors.grey400;
        return Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              height: 28,
              width: 36,
              child: Stack(
                clipBehavior: Clip.none,
                alignment: Alignment.center,
                children: [
                  AppSvg(
                    destination.icon,
                    width: destination.iconSize.width,
                    height: destination.iconSize.height,
                    color: tint,
                  ),
                  if (isHome)
                    Positioned(
                      top: -5,
                      right: -4,
                      child: Transform.rotate(
                        angle: -0.298,
                        child: AppSvg(
                          AppAssets.navHomeSparkle,
                          width: 9.3,
                          height: 9.8,
                          color: tint,
                        ),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.xs),
            AnimatedDefaultTextStyle(
              duration: duration,
              style: (selected ? selectedLabelStyle : labelStyle).copyWith(
                color: tint,
              ),
              child: Text(destination.label),
            ),
          ],
        );
      },
    );
  }
}
