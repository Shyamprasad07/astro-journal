import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/journal_cover_card.dart';
import '../../../../core/widgets/section_label.dart';
import '../../../journal/domain/entities/journal_cover.dart';

/// `YOUR JOURNAL` label and the cover, which opens the Journal tab.
class JournalSection extends StatelessWidget {
  const JournalSection({super.key, required this.cover, required this.onOpen});

  final JournalCover cover;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionLabel('Your Journal'),
        const SizedBox(height: AppSpacing.lg),
        // The spiral rings hang 10pt outside the card gutter in the design.
        Transform.translate(
          offset: const Offset(-10, 0),
          child: JournalCoverCard(
            title: cover.title,
            signName: cover.signName,
            onTap: onOpen,
          ),
        ),
      ],
    );
  }
}
