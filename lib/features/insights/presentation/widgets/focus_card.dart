import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_text_styles.dart';

/// `Focus of the day: Career` banner with the balanced-stones illustration.
class FocusCard extends StatelessWidget {
  const FocusCard({super.key, required this.focus});

  final String focus;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 64,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: AppRadius.cardSmall,
        border: Border.all(color: AppColors.secondary100),
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFFD1E7EB),
            AppColors.secondary50,
            AppColors.secondary50,
            AppColors.secondary100,
          ],
          stops: [0, 0.25, 0.75, 1],
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            right: 0,
            top: 0,
            bottom: 0,
            child: Image.asset(
              AppAssets.focusIllustration,
              fit: BoxFit.fitHeight,
              alignment: Alignment.centerRight,
              excludeFromSemantics: true,
            ),
          ),
          Align(
            alignment: Alignment.centerLeft,
            child: Padding(
              padding: const EdgeInsets.only(left: 14, right: 150),
              child: Text.rich(
                TextSpan(
                  text: 'Focus of the day: ',
                  style: AppTextStyles.bodyLarge.copyWith(
                    color: AppColors.grey700,
                  ),
                  children: [
                    TextSpan(
                      text: focus,
                      style: AppTextStyles.bodyLargeBold.copyWith(
                        color: AppColors.primaryDeep,
                      ),
                    ),
                  ],
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
