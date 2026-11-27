import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/app_layout.dart';
import '../../../../core/extensions/date_formatting.dart';
import '../../../../core/widgets/fade_slide_in.dart';
import '../../../../core/widgets/status_views.dart';
import '../../domain/entities/journal_entry.dart';
import '../cubit/journal_cubit.dart';
import '../widgets/journal_page_bar.dart';

/// Read-only view of a single entry.
class JournalEntryPage extends StatelessWidget {
  const JournalEntryPage({super.key, required this.entryId});

  final String entryId;

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: AppColors.white,
        body: SafeArea(
          child: BlocSelector<JournalCubit, JournalState, JournalEntry?>(
            selector: (state) =>
                context.read<JournalCubit>().entryById(entryId),
            builder: (context, entry) {
              return Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxWidth: AppLayout.readingMaxWidth,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      JournalPageBar(
                        title: entry?.createdAt.longDate ?? 'Entry',
                        onBack: context.pop,
                      ),
                      Expanded(
                        child: entry == null
                            ? const EmptyView(
                                title: 'Entry not found',
                                message: 'This entry may have been removed.',
                              )
                            : _EntryBody(entry: entry),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _EntryBody extends StatelessWidget {
  const _EntryBody({required this.entry});

  final JournalEntry entry;

  @override
  Widget build(BuildContext context) {
    return ListView(
      physics: const BouncingScrollPhysics(
        parent: AlwaysScrollableScrollPhysics(),
      ),
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.pageHorizontal,
        AppSpacing.md,
        AppSpacing.pageHorizontal,
        AppSpacing.xxxl,
      ),
      children: [
        FadeSlideIn(
          child: Text(
            '${entry.createdAt.weekdayShort} · ${entry.createdAt.timeLabel}',
            style: AppTextStyles.bodySmallMedium.copyWith(
              color: AppColors.primaryDeep,
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        FadeSlideIn(
          index: 1,
          child: Text(entry.title, style: AppTextStyles.screenTitle),
        ),
        const SizedBox(height: AppSpacing.lg),
        FadeSlideIn(
          index: 2,
          child: Text(
            entry.body,
            style: AppTextStyles.bodyLarge.copyWith(height: 1.6),
          ),
        ),
      ],
    );
  }
}
