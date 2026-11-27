import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

/// Upper-case section heading such as `TODAY’S HOROSCOPE`.
class SectionLabel extends StatelessWidget {
  const SectionLabel(this.text, {super.key});

  final String text;

  static final TextStyle _style = AppTextStyles.sectionLabel.copyWith(
    color: AppColors.ink.withValues(alpha: 0.45),
  );

  @override
  Widget build(BuildContext context) {
    return Text(text.toUpperCase(), style: _style, semanticsLabel: text);
  }
}
