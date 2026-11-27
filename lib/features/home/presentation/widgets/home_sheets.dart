import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/extensions/date_formatting.dart';
import '../../../../core/widgets/app_sheet.dart';
import '../../../../core/widgets/status_views.dart';
import '../../domain/entities/user_profile.dart';

/// Profile summary opened from the header avatar button.
Future<void> showProfileSheet(BuildContext context, UserProfile profile) {
  return showAppSheet<void>(
    context: context,
    title: profile.name,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _ProfileRow(label: 'Sun sign', value: profile.zodiacSign),
        _ProfileRow(label: 'Element', value: profile.element),
        _ProfileRow(label: 'Modality', value: profile.modality),
        _ProfileRow(label: 'Ruling planet', value: profile.rulingPlanet),
        _ProfileRow(label: 'Born', value: profile.birthDate.birthDateLabel),
      ],
    ),
  );
}

/// Notification centre opened from the bell button.
Future<void> showNotificationsSheet(BuildContext context) {
  return showAppSheet<void>(
    context: context,
    title: 'Notifications',
    child: const EmptyView(
      title: 'You’re all caught up',
      message: 'Horoscope updates and journal reminders will appear here.',
    ),
  );
}

class _ProfileRow extends StatelessWidget {
  const _ProfileRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: AppTextStyles.body.copyWith(color: AppColors.grey600),
            ),
          ),
          Text(value, style: AppTextStyles.bodyLargeBold),
        ],
      ),
    );
  }
}
