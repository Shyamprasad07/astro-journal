import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/extensions/date_formatting.dart';
import '../../../../core/routing/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/app_layout.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/fade_slide_in.dart';
import '../../../../core/widgets/journal_cover_card.dart';
import '../../../../core/widgets/ornament_divider.dart';
import '../../../../core/widgets/status_views.dart';
import '../cubit/journal_cubit.dart';
import '../widgets/journal_background.dart';
import 'journal_book_page.dart';
import '../widgets/journal_entry_card.dart';
import '../widgets/month_selector.dart';
import '../widgets/recent_entries_header.dart';

class JournalPage extends StatelessWidget {
  const JournalPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: AppColors.white,
        body: Stack(
          children: [
            const JournalBackground(),
            SafeArea(
              bottom: false,
              child: BlocBuilder<JournalCubit, JournalState>(
                builder: (context, state) {
                  if (state.status.isFailure && state.cover == null) {
                    return ErrorView(
                      message: state.errorMessage ?? 'Something went wrong.',
                      onRetry: () => context.read<JournalCubit>().load(),
                    );
                  }
                  if (state.cover == null) return const LoadingView();
                  return LayoutBuilder(
                    builder: (context, constraints) {
                      final breakpoint = AppLayout.breakpointOf(
                        constraints.maxWidth,
                      );
                      return breakpoint.isCompact
                          ? _CompactJournal(state: state)
                          : _WideJournal(state: state);
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

void _openNewEntry(BuildContext context) =>
    context.pushNamed(AppRoutes.journalNewEntryName);

/// Opens the book; if the reader asked to write from inside it, the editor
/// follows once the book has settled back onto the page.
Future<void> _openBook(BuildContext context) async {
  final result = await context.pushNamed<JournalBookResult>(
    AppRoutes.journalBookName,
  );
  if (result != JournalBookResult.writeEntry || !context.mounted) return;
  await Future<void>.delayed(JournalBookPage.reverseTransitionDuration);
  if (context.mounted) _openNewEntry(context);
}

/// Phone layout: title, cover and entries in one scrolling column.
class _CompactJournal extends StatelessWidget {
  const _CompactJournal({required this.state});

  final JournalState state;

  @override
  Widget build(BuildContext context) {
    const gutter = EdgeInsets.symmetric(horizontal: AppSpacing.pageHorizontal);
    return CustomScrollView(
      physics: const BouncingScrollPhysics(
        parent: AlwaysScrollableScrollPhysics(),
      ),
      slivers: [
        SliverPadding(
          padding: gutter.copyWith(top: 14),
          sliver: const SliverToBoxAdapter(child: FadeSlideIn(child: _Title())),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(13, 22, 26, 22),
          sliver: SliverToBoxAdapter(
            child: FadeSlideIn(index: 1, child: _Cover(state: state)),
          ),
        ),
        ..._entrySlivers(context, state, gutter),
      ],
    );
  }
}

/// Tablet and desktop layout: the cover stays on the left while the
/// month selector and entries scroll on the right.
class _WideJournal extends StatelessWidget {
  const _WideJournal({required this.state});

  final JournalState state;

  static const double _coverPaneWidth = 420;
  static const double _maxWidth = 1040;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: _maxWidth),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: _coverPaneWidth,
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(32, 14, 8, 32),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const FadeSlideIn(child: _Title()),
                    const SizedBox(height: 22),
                    FadeSlideIn(index: 1, child: _Cover(state: state)),
                  ],
                ),
              ),
            ),
            Expanded(
              child: CustomScrollView(
                physics: const BouncingScrollPhysics(
                  parent: AlwaysScrollableScrollPhysics(),
                ),
                slivers: [
                  const SliverToBoxAdapter(child: SizedBox(height: 22)),
                  ..._entrySlivers(
                    context,
                    state,
                    const EdgeInsets.only(left: 16, right: 32),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Title extends StatelessWidget {
  const _Title();

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Your Journal', style: AppTextStyles.screenTitle),
        SizedBox(height: 4),
        Text('A Space To Be You', style: AppTextStyles.bodyLarge),
      ],
    );
  }
}

class _Cover extends StatelessWidget {
  const _Cover({required this.state});

  final JournalState state;

  @override
  Widget build(BuildContext context) {
    return Hero(
      tag: JournalBookPage.heroTag,
      child: JournalCoverCard(
        title: state.cover!.title,
        signName: state.cover!.signName,
        onTap: () => _openBook(context),
      ),
    );
  }
}

/// Month chips, divider, heading and the entry list; shared by both layouts.
List<Widget> _entrySlivers(
  BuildContext context,
  JournalState state,
  EdgeInsets gutter,
) {
  final cubit = context.read<JournalCubit>();
  final entries = state.entriesForSelectedMonth;
  return [
    SliverToBoxAdapter(
      child: FadeSlideIn(
        index: 2,
        child: MonthSelector(
          months: state.months,
          selected: state.selectedMonth,
          onSelected: cubit.selectMonth,
        ),
      ),
    ),
    const SliverPadding(
      padding: EdgeInsets.only(top: 17, bottom: 26),
      sliver: SliverToBoxAdapter(child: OrnamentDivider()),
    ),
    SliverPadding(
      padding: gutter,
      sliver: SliverToBoxAdapter(
        child: RecentEntriesHeader(onAddEntry: () => _openNewEntry(context)),
      ),
    ),
    const SliverToBoxAdapter(child: SizedBox(height: 19)),
    if (entries.isEmpty)
      SliverPadding(
        padding: gutter,
        sliver: SliverToBoxAdapter(
          child: _EmptyMonth(
            key: ValueKey(state.selectedMonth),
            month: state.selectedMonth,
            onAddEntry: () => _openNewEntry(context),
          ),
        ),
      )
    else
      SliverPadding(
        padding: gutter,
        sliver: SliverList.separated(
          itemCount: entries.length,
          separatorBuilder: (_, _) => const SizedBox(height: 15),
          itemBuilder: (context, index) {
            final entry = entries[index];
            return FadeSlideIn(
              key: ValueKey('${state.selectedMonth}-${entry.id}'),
              index: index,
              child: JournalEntryCard(
                entry: entry,
                onTap: () => context.pushNamed(
                  AppRoutes.journalEntryName,
                  pathParameters: {'id': entry.id},
                ),
              ),
            );
          },
        ),
      ),
    const SliverToBoxAdapter(child: SizedBox(height: AppSpacing.xxxl)),
  ];
}

class _EmptyMonth extends StatelessWidget {
  const _EmptyMonth({super.key, required this.month, required this.onAddEntry});

  final DateTime month;
  final VoidCallback onAddEntry;

  @override
  Widget build(BuildContext context) {
    return FadeSlideIn(
      child: Container(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: AppColors.grey100),
          color: AppColors.cream50,
        ),
        child: Column(
          children: [
            EmptyView(
              title: 'Nothing written in ${month.monthLong} yet',
              message: 'Capture a thought, a moment or a small win.',
            ),
            AppButton(
              label: 'Write an Entry',
              onPressed: onAddEntry,
              expand: false,
              height: 44,
            ),
          ],
        ),
      ),
    );
  }
}
