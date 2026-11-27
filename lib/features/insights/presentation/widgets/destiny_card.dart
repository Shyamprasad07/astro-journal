import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Destiny number illustration with the number drawn over the sun.
class DestinyCard extends StatelessWidget {
  const DestinyCard({super.key, required this.number, required this.title});

  final int number;
  final String title;

  static const Size _designSize = Size(400, 300);

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Destiny number $number, $title',
      child: ExcludeSemantics(
        child: AspectRatio(
          aspectRatio: _designSize.width / _designSize.height,
          child: FittedBox(
            child: SizedBox.fromSize(
              size: _designSize,
              child: Stack(
                children: [
                  Positioned.fill(
                    child: Image.asset(AppAssets.destinyPath, fit: BoxFit.fill),
                  ),
                  Positioned(
                    left: 145,
                    top: 16,
                    width: 116,
                    height: 116,
                    child: Center(
                      child: Text(
                        '$number',
                        style: AppTextStyles.displayNumeral.copyWith(
                          fontSize: 41,
                          color: AppColors.sand700,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    left: 0,
                    right: 0,
                    top: 241,
                    child: Column(
                      children: [
                        Text(
                          'Destiny Number $number',
                          style: AppTextStyles.subheading.copyWith(height: 1.3),
                        ),
                        Text(
                          title,
                          style: AppTextStyles.linkMedium.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
