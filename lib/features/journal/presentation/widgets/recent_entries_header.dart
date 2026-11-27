import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_svg.dart';
import '../../../../core/widgets/press_scale.dart';

/// `Recent Entries` heading with the `+ Add Entry` action.
class RecentEntriesHeader extends StatelessWidget {
  const RecentEntriesHeader({super.key, required this.onAddEntry});

  final VoidCallback onAddEntry;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Expanded(
          child: Text('Recent Entries', style: AppTextStyles.headingSemiBold),
        ),
        PressScale(
          onTap: onAddEntry,
          scale: 0.94,
          semanticLabel: 'Add entry',
          child: const Padding(
            padding: EdgeInsets.symmetric(vertical: 8, horizontal: 2),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                AppSvg(AppAssets.iconPlusTeal, width: 15.5, height: 15.5),
                SizedBox(width: 6),
                Text('Add Entry', style: AppTextStyles.linkMedium),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
