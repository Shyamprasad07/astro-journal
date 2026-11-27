import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/app_motion.dart';
import '../../domain/entities/insights_period.dart';

/// Scrollable `YESTERDAY · TODAY · TOMORROW …` selector.
class PeriodTabs extends StatefulWidget {
  const PeriodTabs({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  final InsightsPeriod selected;
  final ValueChanged<InsightsPeriod> onSelected;

  @override
  State<PeriodTabs> createState() => _PeriodTabsState();
}

class _PeriodTabsState extends State<PeriodTabs> {
  final ScrollController _controller = ScrollController();
  final Map<InsightsPeriod, GlobalKey> _keys = {
    for (final period in InsightsPeriod.values) period: GlobalKey(),
  };

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => _reveal(widget.selected, animate: false),
    );
  }

  @override
  void didUpdateWidget(covariant PeriodTabs oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selected != widget.selected) {
      WidgetsBinding.instance.addPostFrameCallback(
        (_) => _reveal(widget.selected),
      );
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _reveal(InsightsPeriod period, {bool animate = true}) {
    final context = _keys[period]?.currentContext;
    if (context == null || !mounted) return;
    final reduce = MediaQuery.disableAnimationsOf(this.context);
    Scrollable.ensureVisible(
      context,
      alignment: 0.25,
      duration: animate && !reduce ? AppMotion.medium : Duration.zero,
      curve: AppMotion.emphasized,
    );
  }

  @override
  Widget build(BuildContext context) {
    final periods = InsightsPeriod.values;
    return SingleChildScrollView(
      controller: _controller,
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.pageHorizontal,
      ),
      child: Row(
        children: [
          for (var i = 0; i < periods.length; i++) ...[
            _PeriodTab(
              key: _keys[periods[i]],
              period: periods[i],
              selected: periods[i] == widget.selected,
              onTap: () => widget.onSelected(periods[i]),
            ),
            if (i < periods.length - 1) const _Separator(),
          ],
        ],
      ),
    );
  }
}

class _PeriodTab extends StatelessWidget {
  const _PeriodTab({
    super.key,
    required this.period,
    required this.selected,
    required this.onTap,
  });

  final InsightsPeriod period;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final duration = AppMotion.resolve(context, AppMotion.medium);
    return Semantics(
      button: true,
      selected: selected,
      label: '${period.label} insights',
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: IntrinsicWidth(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                AnimatedDefaultTextStyle(
                  duration: duration,
                  style: AppTextStyles.periodTab.copyWith(
                    color: selected ? AppColors.ink : AppColors.grey600,
                    fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                  ),
                  child: Text(period.label.toUpperCase()),
                ),
                const SizedBox(height: 3),
                AnimatedOpacity(
                  duration: duration,
                  opacity: selected ? 1 : 0,
                  child: const _Underline(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Underline extends StatelessWidget {
  const _Underline();

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        Expanded(
          child: SizedBox(
            height: 1,
            child: ColoredBox(color: AppColors.teal700),
          ),
        ),
        SizedBox(width: 2),
        _Dot(size: 3),
        SizedBox(width: 2),
        Expanded(
          child: SizedBox(
            height: 1,
            child: ColoredBox(color: AppColors.teal700),
          ),
        ),
      ],
    );
  }
}

class _Separator extends StatelessWidget {
  const _Separator();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _Dot(size: 1, color: AppColors.grey600),
          SizedBox(width: 2),
          _Dot(size: 3, color: AppColors.grey600),
          SizedBox(width: 2),
          _Dot(size: 1, color: AppColors.grey600),
        ],
      ),
    );
  }
}

class _Dot extends StatelessWidget {
  const _Dot({required this.size, this.color = AppColors.teal700});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}
