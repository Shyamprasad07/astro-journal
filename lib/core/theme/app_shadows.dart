import 'package:material_ui/material_ui.dart';

/// Shadow presets matching the Figma effect styles.
abstract final class AppShadows {
  static const List<BoxShadow> bottomNav = [
    BoxShadow(
      color: Color(0x308D8D8D),
      offset: Offset(0, -5),
      blurRadius: 32.7,
    ),
  ];

  static const List<BoxShadow> iconButton = [
    BoxShadow(
      color: Color(0x40363636),
      offset: Offset(0, -1),
      blurRadius: 19.8,
    ),
  ];

  static const List<BoxShadow> journalCover = [
    BoxShadow(color: Color(0x40000000), offset: Offset(0, 0), blurRadius: 14),
  ];
}
