import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/extensions/date_formatting.dart';
import '../../../../core/widgets/app_svg.dart';
import '../../../../core/widgets/press_scale.dart';
import '../../domain/entities/journal_entry.dart';

/// Entry row from the design: date column, divider, title, preview and time.
class JournalEntryCard extends StatelessWidget {
  const JournalEntryCard({super.key, required this.entry, required this.onTap});

  final JournalEntry entry;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final date = entry.createdAt;
    return PressScale(
      onTap: onTap,
      scale: 0.985,
      semanticLabel: '${entry.title}, ${date.entryDateTime}. Open entry',
      child: Container(
        height: 110,
        decoration: BoxDecoration(
          borderRadius: AppRadius.card,
          border: Border.all(color: AppColors.grey100),
          gradient: const LinearGradient(
            begin: Alignment.bottomCenter,
            end: Alignment.topCenter,
            colors: [AppColors.mint, AppColors.white],
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 86,
              child: Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Column(
                  children: [
                    Text('${date.day}', style: AppTextStyles.entryDay),
                    Text(date.monthShort, style: AppTextStyles.entryMonth),
                    const SizedBox(height: 2),
                    Text(
                      date.weekdayShort,
                      style: AppTextStyles.bodySmallMedium,
                    ),
                  ],
                ),
              ),
            ),
            const Padding(
              padding: EdgeInsets.only(top: 13),
              child: SizedBox(
                width: 1,
                height: 82,
                child: ColoredBox(color: AppColors.grey350),
              ),
            ),
            const SizedBox(width: 19),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(top: 16, bottom: 13),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      entry.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.bodyLargeBold,
                    ),
                    const SizedBox(height: 5),
                    Text(
                      entry.body,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.bodySmall,
                    ),
                    const Spacer(),
                    Text(date.timeLabel, style: AppTextStyles.caption),
                  ],
                ),
              ),
            ),
            const Padding(
              padding: EdgeInsets.only(left: 8, right: 21, top: 25),
              child: AppSvg(AppAssets.chevronRight, width: 12, height: 24),
            ),
          ],
        ),
      ),
    );
  }
}
