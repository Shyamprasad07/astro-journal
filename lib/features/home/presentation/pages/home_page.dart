import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/routing/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/app_layout.dart';
import '../../../../core/widgets/fade_slide_in.dart';
import '../../../../core/widgets/lucky_number_card.dart';
import '../../../../core/widgets/section_label.dart';
import '../../../../core/widgets/status_views.dart';
import '../../../goals/presentation/widgets/goals_overview_card.dart';
import '../../domain/entities/home_overview.dart';
import '../cubit/home_cubit.dart';
import '../cubit/life_clock_cubit.dart';
import '../widgets/home_compact_bar.dart';
import '../widgets/home_header.dart';
import '../widgets/home_sheets.dart';
import '../widgets/horoscope_section.dart';
import '../widgets/journal_section.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  /// Scroll offset after which the greeting has left the screen and the
  /// compact bar takes over.
  static const double _collapseOffset = 64;

  final ScrollController _scrollController = ScrollController();
  final ValueNotifier<bool> _collapsed = ValueNotifier<bool>(false);

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    final collapsed = _scrollController.offset > _collapseOffset;
    if (collapsed != _collapsed.value) _collapsed.value = collapsed;
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _collapsed.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: AppColors.teal950,
        body: BlocConsumer<HomeCubit, HomeState>(
          listenWhen: (previous, current) =>
              previous.overview != current.overview && current.overview != null,
          listener: (context, state) {
            context.read<LifeClockCubit>().start(
              state.overview!.profile.birthDate,
            );
          },
          builder: (context, state) {
            final overview = state.overview;
            if (overview == null) {
              if (state.status.isFailure) {
                return _DarkStatus(
                  child: ErrorView(
                    message: state.errorMessage ?? 'Something went wrong.',
                    onRetry: () => context.read<HomeCubit>().load(),
                  ),
                );
              }
              return const _DarkStatus(child: LoadingView());
            }
            return Stack(
              children: [
                _HomeContent(overview: overview, controller: _scrollController),
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  child: ValueListenableBuilder<bool>(
                    valueListenable: _collapsed,
                    builder: (context, collapsed, _) => HomeCompactBar(
                      visible: collapsed,
                      name: overview.profile.name,
                      onProfileTap: () =>
                          showProfileSheet(context, overview.profile),
                      onNotificationsTap: () => showNotificationsSheet(context),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _DarkStatus extends StatelessWidget {
  const _DarkStatus({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context).copyWith(
        progressIndicatorTheme: const ProgressIndicatorThemeData(
          color: AppColors.white,
        ),
      ),
      child: DefaultTextStyle.merge(
        style: const TextStyle(color: AppColors.white),
        child: SafeArea(child: child),
      ),
    );
  }
}

class _HomeContent extends StatelessWidget {
  const _HomeContent({required this.overview, required this.controller});

  final HomeOverview overview;
  final ScrollController controller;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final breakpoint = AppLayout.breakpointOf(width);
        final padding = AppLayout.pagePadding(width);
        final headerHeight = HomeHeader.heightFor(
          width,
          MediaQuery.viewPaddingOf(context).top,
        );
        return CustomScrollView(
          controller: controller,
          physics: const BouncingScrollPhysics(
            parent: AlwaysScrollableScrollPhysics(),
          ),
          slivers: [
            // The header bleeds under the sheet so the rounded corners show
            // the clock.
            SliverToBoxAdapter(
              child: Stack(
                children: [
                  Positioned(
                    left: 0,
                    right: 0,
                    top: 0,
                    child: HomeHeader(
                      profile: overview.profile,
                      bottomBleed: AppRadius.xl,
                      onProfileTap: () =>
                          showProfileSheet(context, overview.profile),
                      onNotificationsTap: () => showNotificationsSheet(context),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(top: headerHeight),
                    child: Container(
                      constraints: BoxConstraints(
                        minHeight: MediaQuery.sizeOf(context).height,
                      ),
                      decoration: const BoxDecoration(
                        color: AppColors.white,
                        borderRadius: AppRadius.sheetTop,
                      ),
                      child: Padding(
                        padding: padding.copyWith(
                          top: 34,
                          bottom: AppSpacing.xxxl,
                        ),
                        child: _HomeSections(
                          overview: overview,
                          twoColumns: !breakpoint.isCompact,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

/// The four Home sections, stacked on phones and arranged in two columns on
/// wider screens so cards keep roughly their designed width.
class _HomeSections extends StatelessWidget {
  const _HomeSections({required this.overview, required this.twoColumns});

  final HomeOverview overview;
  final bool twoColumns;

  @override
  Widget build(BuildContext context) {
    final goals = FadeSlideIn(
      index: 0,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          SectionLabel('Goal’s'),
          SizedBox(height: AppSpacing.lg),
          GoalsOverviewCard(),
        ],
      ),
    );
    final horoscope = FadeSlideIn(
      index: 1,
      child: HoroscopeSection(horoscope: overview.horoscope),
    );
    final numerology = FadeSlideIn(
      index: 2,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionLabel('Today’s Numerology'),
          const SizedBox(height: 17),
          LuckyNumberCard(
            luckyNumber: overview.numerology.luckyNumber,
            revealed: overview.numerology.isRevealed,
            guidance: overview.numerology.guidance,
            onTap: () => context.go(AppRoutes.insights),
          ),
        ],
      ),
    );
    final journal = FadeSlideIn(
      index: 3,
      child: JournalSection(
        cover: overview.journalCover,
        onOpen: () => context.go(AppRoutes.journal),
      ),
    );

    const gap = SizedBox(height: AppSpacing.section);
    if (!twoColumns) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [goals, gap, horoscope, gap, numerology, gap, journal],
      );
    }
    return Column(
      children: [
        _TwoColumnRow(left: goals, right: horoscope),
        gap,
        _TwoColumnRow(left: numerology, right: journal),
      ],
    );
  }
}

class _TwoColumnRow extends StatelessWidget {
  const _TwoColumnRow({required this.left, required this.right});

  final Widget left;
  final Widget right;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: left),
        const SizedBox(width: AppLayout.gridGap),
        Expanded(child: right),
      ],
    );
  }
}
