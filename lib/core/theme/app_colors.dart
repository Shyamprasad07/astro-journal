import 'package:material_ui/material_ui.dart';

/// Colour tokens taken from the Figma variable collection.
abstract final class AppColors {
  // Primary teal scale.
  static const Color primary = Color(0xFF298EA0);
  static const Color primaryDeep = Color(0xFF1D7E90);
  static const Color teal700 = Color(0xFF1C6370);
  static const Color teal800 = Color(0xFF144750);
  static const Color teal900 = Color(0xFF0C2A30);
  static const Color teal950 = Color(0xFF081C20);
  static const Color tealInk = Color(0xFF0B3D46);
  static const Color tealLabel = Color(0xFF1F6774);

  // Secondary (light teal) scale.
  static const Color secondary50 = Color(0xFFE9F3F5);
  static const Color secondary100 = Color(0xFFD4E8EC);
  static const Color mint = Color(0xFFE9F5F5);
  static const Color skyText = Color(0xFFAEF2FF);
  static const Color readMore = Color(0xFF94C6CF);
  static const Color iconButtonBorder = Color(0xFFBED1D4);

  // Yellow / cream scale.
  static const Color cream50 = Color(0xFFFEFDF8);
  static const Color cream100 = Color(0xFFFEFBEC);
  static const Color cream250 = Color(0xFFFEF3C8);
  static const Color cream300 = Color(0xFFFEF2C2);
  static const Color creamBorder = Color(0xFFFCF6DE);
  static const Color creamGlow = Color(0xFFFEF8E0);
  static const Color creamText = Color(0xFFFFFBEA);
  static const Color sand400 = Color(0xFFCBC19B);
  static const Color sand700 = Color(0xFF7F7961);
  static const Color sandInk = Color(0xFF191813);
  static const Color chipBorder = Color(0xFFE7E5DB);

  // Life-clock rings (outer to inner).
  static const Color ringYears = Color(0xFFFEFBEC);
  static const Color ringMonths = Color(0xFFFEF2C2);
  static const Color ringDays = Color(0xFFDFD4AA);
  static const Color ringHours = Color(0xFF659BA5);
  static const Color ringMinutes = Color(0xFF84BAC4);
  static const Color ringSeconds = Color(0xFFA9D1D9);

  // Neutral scale.
  static const Color white = Color(0xFFFFFFFF);
  static const Color grey100 = Color(0xFFF4F4F4);
  static const Color grey200 = Color(0xFFE6E6E6);
  static const Color grey250 = Color(0xFFE0E0E0);
  static const Color grey300 = Color(0xFFCCCCCC);
  static const Color grey350 = Color(0xFFC8C8C8);
  static const Color grey400 = Color(0xFFBFBFBF);
  static const Color grey500 = Color(0xFF999999);
  static const Color grey600 = Color(0xFF595959);
  static const Color grey700 = Color(0xFF4C4C4C);
  static const Color grey800 = Color(0xFF333333);
  static const Color grey900 = Color(0xFF191919);
  static const Color ink = Color(0xFF141414);
  static const Color inkDeep = Color(0xFF070707);
  static const Color black = Color(0xFF000000);

  // Accents used by illustrations.
  static const Color luckyPink = Color(0xFFFF5C9A);

  // Open journal: paper pages and the backdrop behind the book.
  static const Color paper = Color(0xFFFFFDF6);
  static const Color paperShade = Color(0xFFFBF5E1);
  static const Color paperEdge = Color(0xFFE4DAB6);
  static const Color paperRule = Color(0x33298EA0);
  static const Color paperMargin = Color(0x59FF5C9A);
  static const Color bookBackdrop = Color(0xFF051214);
}
