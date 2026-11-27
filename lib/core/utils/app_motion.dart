import 'package:material_ui/material_ui.dart';

/// Shared animation durations and curves.
abstract final class AppMotion {
  static const Duration fast = Duration(milliseconds: 180);
  static const Duration medium = Duration(milliseconds: 320);
  static const Duration slow = Duration(milliseconds: 520);
  static const Duration reveal = Duration(milliseconds: 650);
  static const Duration staggerStep = Duration(milliseconds: 70);

  static const Curve standard = Curves.easeOutCubic;
  static const Curve emphasized = Curves.easeOutQuart;
  static const Curve spring = Curves.easeOutBack;

  /// Returns [duration] or [Duration.zero] when the platform asks for reduced
  /// motion, so widgets can honour accessibility settings with one call.
  static Duration resolve(BuildContext context, Duration duration) =>
      MediaQuery.disableAnimationsOf(context) ? Duration.zero : duration;
}
