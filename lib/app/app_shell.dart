import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../core/utils/app_layout.dart';
import '../core/utils/app_motion.dart';
import '../core/widgets/app_bottom_nav_bar.dart';
import '../core/widgets/app_nav_rail.dart';

/// Hosts the tab navigators and the navigation chrome: a bottom bar on
/// compact and medium widths, a side rail on expanded widths.
class AppShell extends StatelessWidget {
  const AppShell({
    super.key,
    required this.navigationShell,
    required this.children,
  });

  final StatefulNavigationShell navigationShell;
  final List<Widget> children;

  void _onDestinationSelected(int index) {
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context) {
    final currentIndex = navigationShell.currentIndex;
    final body = AnimatedBranchContainer(
      currentIndex: currentIndex,
      children: children,
    );
    return LayoutBuilder(
      builder: (context, constraints) {
        final breakpoint = AppLayout.breakpointOf(constraints.maxWidth);
        if (breakpoint.isExpanded) {
          return Scaffold(
            body: Row(
              children: [
                AppNavRail(
                  currentIndex: currentIndex,
                  onSelected: _onDestinationSelected,
                ),
                Expanded(child: body),
              ],
            ),
          );
        }
        return Scaffold(
          body: body,
          bottomNavigationBar: AppBottomNavBar(
            currentIndex: currentIndex,
            onSelected: _onDestinationSelected,
          ),
        );
      },
    );
  }
}

/// Cross-fades between tab branches while keeping every branch mounted so
/// state is preserved. Hidden branches are taken offstage and their tickers
/// are paused once the fade-out completes.
class AnimatedBranchContainer extends StatefulWidget {
  const AnimatedBranchContainer({
    super.key,
    required this.currentIndex,
    required this.children,
  });

  final int currentIndex;
  final List<Widget> children;

  @override
  State<AnimatedBranchContainer> createState() =>
      _AnimatedBranchContainerState();
}

class _AnimatedBranchContainerState extends State<AnimatedBranchContainer> {
  late final Set<int> _onstage = {widget.currentIndex};

  @override
  void didUpdateWidget(covariant AnimatedBranchContainer oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.currentIndex != widget.currentIndex) {
      _onstage.add(widget.currentIndex);
    }
  }

  void _onFadeEnd(int index) {
    if (index != widget.currentIndex && _onstage.contains(index)) {
      setState(() => _onstage.remove(index));
    }
  }

  @override
  Widget build(BuildContext context) {
    final duration = AppMotion.resolve(context, AppMotion.medium);
    return Stack(
      fit: StackFit.expand,
      children: [
        for (var i = 0; i < widget.children.length; i++)
          _Branch(
            key: ValueKey(i),
            visible: i == widget.currentIndex,
            onstage: _onstage.contains(i),
            duration: duration,
            onFadeEnd: () => _onFadeEnd(i),
            child: widget.children[i],
          ),
      ],
    );
  }
}

class _Branch extends StatelessWidget {
  const _Branch({
    super.key,
    required this.visible,
    required this.onstage,
    required this.duration,
    required this.onFadeEnd,
    required this.child,
  });

  final bool visible;
  final bool onstage;
  final Duration duration;
  final VoidCallback onFadeEnd;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Offstage(
      offstage: !onstage,
      child: IgnorePointer(
        ignoring: !visible,
        child: ExcludeSemantics(
          excluding: !visible,
          child: AnimatedOpacity(
            opacity: visible ? 1 : 0,
            duration: duration,
            curve: AppMotion.standard,
            onEnd: onFadeEnd,
            child: AnimatedSlide(
              offset: visible ? Offset.zero : const Offset(0, 0.012),
              duration: duration,
              curve: AppMotion.standard,
              // Keep tickers alive until the branch is fully hidden.
              child: TickerMode(enabled: onstage, child: child),
            ),
          ),
        ),
      ),
    );
  }
}
