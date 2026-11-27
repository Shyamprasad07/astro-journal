import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/app_motion.dart';
import '../../../../core/extensions/date_formatting.dart';

/// Horizontal row of month chips; the selected month is kept centred.
class MonthSelector extends StatefulWidget {
  const MonthSelector({
    super.key,
    required this.months,
    required this.selected,
    required this.onSelected,
  });

  final List<DateTime> months;
  final DateTime selected;
  final ValueChanged<DateTime> onSelected;

  static const double chipWidth = 110;
  static const double chipHeight = 38;
  static const double gap = 9;

  @override
  State<MonthSelector> createState() => _MonthSelectorState();
}

class _MonthSelectorState extends State<MonthSelector> {
  final ScrollController _controller = ScrollController();
  bool _didInitialScroll = false;

  @override
  void didUpdateWidget(covariant MonthSelector oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selected != widget.selected) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _centerSelected());
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  double _targetOffset(double viewportWidth) {
    final index = widget.months.indexWhere(
      (m) => m.isSameMonth(widget.selected),
    );
    if (index < 0) return 0;
    final chipCenter =
        AppSpacing.pageHorizontal +
        index * (MonthSelector.chipWidth + MonthSelector.gap) +
        MonthSelector.chipWidth / 2;
    final offset = chipCenter - viewportWidth / 2;
    final max = _controller.position.maxScrollExtent;
    return offset.clamp(0.0, max);
  }

  void _centerSelected({bool animate = true}) {
    if (!mounted || !_controller.hasClients) return;
    final offset = _targetOffset(_controller.position.viewportDimension);
    if (!animate || MediaQuery.disableAnimationsOf(context)) {
      _controller.jumpTo(offset);
      return;
    }
    _controller.animateTo(
      offset,
      duration: AppMotion.medium,
      curve: AppMotion.emphasized,
    );
  }

  @override
  Widget build(BuildContext context) {
    if (!_didInitialScroll) {
      _didInitialScroll = true;
      WidgetsBinding.instance.addPostFrameCallback(
        (_) => _centerSelected(animate: false),
      );
    }
    return SizedBox(
      height: MonthSelector.chipHeight,
      child: ListView.separated(
        controller: _controller,
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.pageHorizontal,
        ),
        itemCount: widget.months.length,
        separatorBuilder: (_, _) => const SizedBox(width: MonthSelector.gap),
        itemBuilder: (context, index) {
          final month = widget.months[index];
          return _MonthChip(
            label: month.monthShort,
            selected: month.isSameMonth(widget.selected),
            onTap: () => widget.onSelected(month),
          );
        },
      ),
    );
  }
}

class _MonthChip extends StatelessWidget {
  const _MonthChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final duration = AppMotion.resolve(context, AppMotion.medium);
    return Semantics(
      button: true,
      selected: selected,
      label: '$label entries',
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: duration,
          curve: AppMotion.standard,
          width: MonthSelector.chipWidth,
          height: MonthSelector.chipHeight,
          decoration: BoxDecoration(
            color: selected ? AppColors.teal800 : AppColors.cream50,
            borderRadius: AppRadius.chip,
            border: Border.all(
              color: selected ? AppColors.teal800 : AppColors.chipBorder,
            ),
          ),
          alignment: Alignment.center,
          child: AnimatedDefaultTextStyle(
            duration: duration,
            style: selected ? AppTextStyles.chipSelected : AppTextStyles.chip,
            child: Text(label),
          ),
        ),
      ),
    );
  }
}
