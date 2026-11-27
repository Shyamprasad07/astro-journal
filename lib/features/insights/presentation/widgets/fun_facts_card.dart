import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Dark torn-paper card with the fun fact.
class FunFactsCard extends StatelessWidget {
  const FunFactsCard({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minHeight: 183),
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage(AppAssets.funFactsPaper),
          fit: BoxFit.fill,
        ),
      ),
      padding: const EdgeInsets.fromLTRB(30, 37, 44, 34),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'Fun Facts',
            style: AppTextStyles.subheading.copyWith(color: AppColors.white),
          ),
          const SizedBox(height: 8),
          Text(
            text,
            style: AppTextStyles.paragraph.copyWith(color: AppColors.white),
          ),
        ],
      ),
    );
  }
}
