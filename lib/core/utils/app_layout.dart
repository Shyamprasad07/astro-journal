import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../theme/app_spacing.dart';

/// Width classes the layouts adapt to.
enum AppBreakpoint {
  /// Phones in portrait: the Figma layout as designed.
  compact,

  /// Tablets, landscape phones and small windows: two-column arrangements.
  medium,

  /// Desktop and web: side navigation rail plus two-column arrangements.
  expanded;

  bool get isCompact => this == AppBreakpoint.compact;
  bool get isExpanded => this == AppBreakpoint.expanded;
}

/// Breakpoints and content widths shared by every screen.
abstract final class AppLayout {
  static const double mediumBreakpoint = 600;
  static const double expandedBreakpoint = 1024;

  /// Widest a two-column card grid grows: two design-width cards plus a gap.
  static const double contentMaxWidth = 864;

  /// Widest a single column of cards or text grows.
  static const double readingMaxWidth = 640;

  /// Gap between card columns.
  static const double gridGap = 24;

  /// Width of the side navigation rail on expanded layouts.
  static const double railWidth = 96;

  static AppBreakpoint breakpointOf(double width) {
    if (width >= expandedBreakpoint) return AppBreakpoint.expanded;
    if (width >= mediumBreakpoint) return AppBreakpoint.medium;
    return AppBreakpoint.compact;
  }

  static AppBreakpoint of(BuildContext context) =>
      breakpointOf(MediaQuery.sizeOf(context).width);

  /// Side gutter for a given width class.
  static double gutter(AppBreakpoint breakpoint) =>
      breakpoint.isCompact ? AppSpacing.pageHorizontal : 32;

  /// Horizontal padding that keeps content at most [maxWidth] wide and
  /// centred, never thinner than the breakpoint's gutter.
  static EdgeInsets pagePadding(
    double width, {
    double maxWidth = contentMaxWidth,
  }) {
    final base = gutter(breakpointOf(width));
    final side = math.max(base, (width - maxWidth) / 2);
    return EdgeInsets.symmetric(horizontal: side);
  }
}
