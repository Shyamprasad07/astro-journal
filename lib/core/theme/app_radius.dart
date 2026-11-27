import 'package:material_ui/material_ui.dart';

/// Corner radii used by cards, chips and sheets.
abstract final class AppRadius {
  static const double sm = 8;
  static const double md = 16;
  static const double lg = 20;
  static const double xl = 24;
  static const double pill = 122;

  static const BorderRadius card = BorderRadius.all(Radius.circular(xl));
  static const BorderRadius cardMedium = BorderRadius.all(Radius.circular(lg));
  static const BorderRadius cardSmall = BorderRadius.all(Radius.circular(md));
  static const BorderRadius sheetTop = BorderRadius.vertical(
    top: Radius.circular(xl),
  );
  static const BorderRadius chip = BorderRadius.all(Radius.circular(pill));
}
