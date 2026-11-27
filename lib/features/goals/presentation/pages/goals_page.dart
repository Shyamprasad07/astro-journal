import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/app_layout.dart';
import '../../../../core/widgets/fade_slide_in.dart';
import '../widgets/goals_overview_card.dart';

/// Goals tab. The design only specifies the bottom-bar destination, so this
/// page reuses the goal card from Home.
class GoalsPage extends StatelessWidget {
  const GoalsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: AppColors.white,
        body: SafeArea(
          bottom: false,
          child: LayoutBuilder(
            builder: (context, constraints) => ListView(
              physics: const BouncingScrollPhysics(
                parent: AlwaysScrollableScrollPhysics(),
              ),
              padding: AppLayout.pagePadding(
                constraints.maxWidth,
                maxWidth: AppLayout.readingMaxWidth,
              ).copyWith(top: 14, bottom: AppSpacing.xxxl),
              children: const [
                FadeSlideIn(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Your Goals', style: AppTextStyles.screenTitle),
                      SizedBox(height: 4),
                      Text(
                        'Let your intentions guide your journey.',
                        style: AppTextStyles.bodyLarge,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: AppSpacing.xxl),
                FadeSlideIn(index: 1, child: GoalsOverviewCard()),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
