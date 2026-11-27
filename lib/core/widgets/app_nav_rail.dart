import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../utils/app_layout.dart';
import '../utils/app_motion.dart';
import 'app_bottom_nav_bar.dart';

/// Vertical counterpart of [AppBottomNavBar] used on expanded layouts.
class AppNavRail extends StatelessWidget {
  const AppNavRail({
    super.key,
    required this.currentIndex,
    required this.onSelected,
  });

  final int currentIndex;
  final ValueChanged<int> onSelected;

  static const double _itemHeight = 76;
  static const double _topPadding = 28;

  @override
  Widget build(BuildContext context) {
    final duration = AppMotion.resolve(context, AppMotion.medium);
    final topInset = MediaQuery.viewPaddingOf(context).top;
    final destinations = appNavDestinations;

    return Container(
      width: AppLayout.railWidth,
      padding: EdgeInsets.only(top: topInset + _topPadding),
      decoration: const BoxDecoration(
        color: AppColors.white,
        boxShadow: [
          BoxShadow(
            color: Color(0x1F8D8D8D),
            offset: Offset(4, 0),
            blurRadius: 24,
          ),
        ],
      ),
      child: Stack(
        children: [
          AnimatedPositioned(
            duration: duration,
            curve: AppMotion.emphasized,
            left: 0,
            top: currentIndex * _itemHeight + (_itemHeight - 32) / 2,
            child: Container(
              width: 4,
              height: 32,
              decoration: const BoxDecoration(
                color: AppColors.primaryDeep,
                borderRadius: BorderRadius.horizontal(
                  right: Radius.circular(4),
                ),
              ),
            ),
          ),
          Column(
            children: [
              for (var i = 0; i < destinations.length; i++)
                SizedBox(
                  height: _itemHeight,
                  child: Semantics(
                    button: true,
                    selected: i == currentIndex,
                    label: '${destinations[i].label} tab',
                    child: InkWell(
                      onTap: () => onSelected(i),
                      child: NavDestinationContent(
                        destination: destinations[i],
                        selected: i == currentIndex,
                        labelStyle: AppTextStyles.navLabel,
                        selectedLabelStyle: AppTextStyles.navLabelActive,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
