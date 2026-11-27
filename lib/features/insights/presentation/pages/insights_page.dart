import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/app_layout.dart';
import '../../../../core/utils/app_motion.dart';
import '../../../../core/widgets/fade_slide_in.dart';
import '../../../../core/widgets/lucky_number_card.dart';
import '../../../../core/widgets/ornament_divider.dart';
import '../../../../core/widgets/section_label.dart';
import '../../../../core/widgets/status_views.dart';
import '../../domain/entities/birth_chart.dart';
import '../../domain/entities/insights_report.dart';
import '../cubit/insights_cubit.dart';
import '../widgets/birth_chart_wheel.dart';
import '../widgets/destiny_card.dart';
import '../widgets/focus_card.dart';
import '../widgets/fun_facts_card.dart';
import '../widgets/insights_background.dart';
import '../widgets/insights_horoscope_card.dart';
import '../widgets/lucky_pair_row.dart';
import '../widgets/period_tabs.dart';

class InsightsPage extends StatelessWidget {
  const InsightsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: AppColors.white,
        body: Stack(
          children: [
            const InsightsBackground(),
            SafeArea(
              bottom: false,
              child: BlocBuilder<InsightsCubit, InsightsState>(
                builder: (context, state) => LayoutBuilder(
                  builder: (context, constraints) {
                    final breakpoint = AppLayout.breakpointOf(
                      constraints.maxWidth,
                    );
                    return breakpoint.isCompact
                        ? _CompactInsights(state: state)
                        : _WideInsights(state: state);
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

BirthChart? _anyChart(InsightsState state) {
  final report =
      state.report ??
      (state.reports.isEmpty ? null : state.reports.values.first);
  return report?.birthChart;
}

/// Phone layout: everything in one scrolling column.
class _CompactInsights extends StatelessWidget {
  const _CompactInsights({required this.state});

  final InsightsState state;

  @override
  Widget build(BuildContext context) {
    final chart = _anyChart(state);
    const gutter = EdgeInsets.symmetric(horizontal: AppSpacing.pageHorizontal);
    return CustomScrollView(
      physics: const BouncingScrollPhysics(
        parent: AlwaysScrollableScrollPhysics(),
      ),
      slivers: [
        const SliverPadding(
          padding: EdgeInsets.fromLTRB(24, 10, 24, 24),
          sliver: SliverToBoxAdapter(child: _Title()),
        ),
        SliverToBoxAdapter(child: _Tabs(state: state)),
        const SliverToBoxAdapter(child: SizedBox(height: 25)),
        SliverToBoxAdapter(child: _Wheel(chart: chart)),
        const SliverPadding(
          padding: EdgeInsets.only(top: 23, bottom: 20),
          sliver: SliverToBoxAdapter(
            child: Center(child: OrnamentDivider(compact: true)),
          ),
        ),
        SliverToBoxAdapter(
          child: _PeriodSwitcher(state: state, gutter: gutter),
        ),
        const SliverToBoxAdapter(child: SizedBox(height: AppSpacing.xxxl)),
      ],
    );
  }
}

/// Tablet and desktop layout: chart on the left, readings scrolling on the
/// right.
class _WideInsights extends StatelessWidget {
  const _WideInsights({required this.state});

  final InsightsState state;

  static const double _chartPaneWidth = 440;
  static const double _maxWidth = 1120;

  @override
  Widget build(BuildContext context) {
    final chart = _anyChart(state);
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: _maxWidth),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: _chartPaneWidth,
              child: SingleChildScrollView(
                padding: const EdgeInsets.only(top: 10, bottom: 32),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Padding(
                      padding: EdgeInsets.fromLTRB(32, 0, 24, 24),
                      child: _Title(),
                    ),
                    _Tabs(state: state),
                    const SizedBox(height: 25),
                    _Wheel(chart: chart),
                    const Padding(
                      padding: EdgeInsets.only(top: 23),
                      child: Center(child: OrnamentDivider(compact: true)),
                    ),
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
                  const SliverToBoxAdapter(child: SizedBox(height: 24)),
                  SliverToBoxAdapter(
                    child: _PeriodSwitcher(
                      state: state,
                      gutter: const EdgeInsets.only(left: 16, right: 32),
                    ),
                  ),
                  const SliverToBoxAdapter(
                    child: SizedBox(height: AppSpacing.xxxl),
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
  Widget build(BuildContext context) =>
      const Text('Insights', style: AppTextStyles.screenTitleCompact);
}

class _Tabs extends StatelessWidget {
  const _Tabs({required this.state});

  final InsightsState state;

  @override
  Widget build(BuildContext context) {
    return PeriodTabs(
      selected: state.period,
      onSelected: context.read<InsightsCubit>().selectPeriod,
    );
  }
}

class _Wheel extends StatelessWidget {
  const _Wheel({required this.chart});

  final BirthChart? chart;

  @override
  Widget build(BuildContext context) {
    final chart = this.chart;
    if (chart == null) {
      return const SizedBox(height: 312, child: LoadingView());
    }
    return FadeSlideIn(child: BirthChartWheel(chart: chart));
  }
}

/// Cross-fades the astrology and numerology sections when the period changes.
class _PeriodSwitcher extends StatelessWidget {
  const _PeriodSwitcher({required this.state, required this.gutter});

  final InsightsState state;
  final EdgeInsets gutter;

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: AppMotion.resolve(context, AppMotion.slow),
      switchInCurve: AppMotion.emphasized,
      switchOutCurve: Curves.easeIn,
      transitionBuilder: _transition,
      layoutBuilder: _topAlignedLayout,
      child: _child(context),
    );
  }

  Widget _child(BuildContext context) {
    final report = state.report;
    if (report != null) {
      return _PeriodContent(
        key: ValueKey(report.period),
        report: report,
        gutter: gutter,
      );
    }
    if (state.status.isFailure) {
      return ErrorView(
        key: const ValueKey('error'),
        message: state.errorMessage ?? 'Something went wrong.',
        onRetry: () => context.read<InsightsCubit>().load(),
      );
    }
    return const SizedBox(
      key: ValueKey('loading'),
      height: 240,
      child: LoadingView(),
    );
  }

  static Widget _transition(Widget child, Animation<double> animation) {
    return FadeTransition(
      opacity: animation,
      child: SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0, 0.03),
          end: Offset.zero,
        ).animate(animation),
        child: child,
      ),
    );
  }

  static Widget _topAlignedLayout(
    Widget? currentChild,
    List<Widget> previousChildren,
  ) {
    return Stack(
      alignment: Alignment.topCenter,
      children: [...previousChildren, ?currentChild],
    );
  }
}

class _PeriodContent extends StatelessWidget {
  const _PeriodContent({super.key, required this.report, required this.gutter});

  final InsightsReport report;
  final EdgeInsets gutter;

  /// Full-bleed cards sit closer to the edge than the regular gutter.
  EdgeInsets _bleed(double by) => EdgeInsets.only(
    left: math.max(0, gutter.left - by),
    right: math.max(0, gutter.right - by),
  );

  @override
  Widget build(BuildContext context) {
    final astrology = report.astrology;
    final numerology = report.numerology;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: gutter,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SectionLabel('Astrology'),
              const SizedBox(height: 15),
              FadeSlideIn(index: 0, child: FocusCard(focus: astrology.focus)),
              const SizedBox(height: 15),
              FadeSlideIn(
                index: 1,
                child: InsightsHoroscopeCard(
                  period: report.period,
                  text: astrology.horoscope,
                ),
              ),
              const SizedBox(height: 24),
              FadeSlideIn(
                index: 2,
                child: LuckyPairRow(
                  direction: astrology.favourableDirection,
                  colour: astrology.luckyColour,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        Padding(
          padding: _bleed(13),
          child: FadeSlideIn(
            index: 3,
            child: FunFactsCard(text: astrology.funFact),
          ),
        ),
        const SizedBox(height: 13),
        Padding(
          padding: gutter,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SectionLabel('Numerology'),
              const SizedBox(height: 13),
              FadeSlideIn(
                index: 4,
                child: LuckyNumberCard(
                  luckyNumber: numerology.luckyNumber,
                  revealed: true,
                  largeTitle: true,
                  guidance: numerology.guidance,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 29),
        Padding(
          padding: _bleed(24),
          child: FadeSlideIn(
            index: 5,
            child: DestinyCard(
              number: numerology.destinyNumber,
              title: numerology.destinyTitle,
            ),
          ),
        ),
      ],
    );
  }
}
