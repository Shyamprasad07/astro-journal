import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';

/// Font families bundled with the app.
abstract final class AppFonts {
  static const String geist = 'Geist';
  static const String satoshi = 'Satoshi';
  static const String arvo = 'Arvo';
  static const String agdasima = 'Agdasima';
  static const String poppins = 'Poppins';
}

/// Text styles taken from the Figma typography. Sizes are in logical pixels
/// and letter spacing matches the design's tracking values.
abstract final class AppTextStyles {
  static const TextStyle screenTitle = TextStyle(
    fontFamily: AppFonts.geist,
    fontSize: 24,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.48,
    height: 1.293,
    color: AppColors.grey900,
  );

  static const TextStyle screenTitleCompact = TextStyle(
    fontFamily: AppFonts.geist,
    fontSize: 20,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.4,
    height: 1.2,
    color: AppColors.grey900,
  );

  static const TextStyle sectionLabel = TextStyle(
    fontFamily: AppFonts.geist,
    fontSize: 16,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.32,
    height: 1.0,
    color: AppColors.ink,
  );

  static const TextStyle cardTitle = TextStyle(
    fontFamily: AppFonts.geist,
    fontSize: 20,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.4,
    height: 1.293,
    color: AppColors.inkDeep,
  );

  static const TextStyle headingSemiBold = TextStyle(
    fontFamily: AppFonts.geist,
    fontSize: 20,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.4,
    height: 1.0,
    color: AppColors.ink,
  );

  static const TextStyle subheading = TextStyle(
    fontFamily: AppFonts.geist,
    fontSize: 16,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.32,
    height: 1.375,
    color: AppColors.ink,
  );

  static const TextStyle chip = TextStyle(
    fontFamily: AppFonts.geist,
    fontSize: 16,
    fontWeight: FontWeight.w500,
    letterSpacing: -0.32,
    height: 1.293,
    color: AppColors.black,
  );

  static const TextStyle chipSelected = TextStyle(
    fontFamily: AppFonts.geist,
    fontSize: 16,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.32,
    height: 1.293,
    color: AppColors.white,
  );

  static const TextStyle buttonLabel = TextStyle(
    fontFamily: AppFonts.geist,
    fontSize: 14,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.28,
    height: 1.293,
    color: AppColors.white,
  );

  static const TextStyle navLabel = TextStyle(
    fontFamily: AppFonts.geist,
    fontSize: 12.5,
    fontWeight: FontWeight.w400,
    height: 1.2,
    color: AppColors.grey400,
  );

  static const TextStyle navLabelActive = TextStyle(
    fontFamily: AppFonts.geist,
    fontSize: 12.5,
    fontWeight: FontWeight.w600,
    height: 1.2,
    color: AppColors.primary,
  );

  static const TextStyle periodTab = TextStyle(
    fontFamily: AppFonts.geist,
    fontSize: 14,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.7,
    height: 1.0,
    color: AppColors.grey600,
  );

  static const TextStyle bodySmall = TextStyle(
    fontFamily: AppFonts.satoshi,
    fontSize: 12,
    fontWeight: FontWeight.w400,
    letterSpacing: -0.24,
    height: 1.293,
    color: AppColors.grey700,
  );

  static const TextStyle bodySmallMedium = TextStyle(
    fontFamily: AppFonts.satoshi,
    fontSize: 12,
    fontWeight: FontWeight.w500,
    letterSpacing: -0.24,
    height: 1.293,
    color: AppColors.grey700,
  );

  static const TextStyle body = TextStyle(
    fontFamily: AppFonts.satoshi,
    fontSize: 14,
    fontWeight: FontWeight.w400,
    letterSpacing: -0.28,
    height: 1.293,
    color: AppColors.grey600,
  );

  static const TextStyle bodyMedium = TextStyle(
    fontFamily: AppFonts.satoshi,
    fontSize: 14,
    fontWeight: FontWeight.w500,
    letterSpacing: -0.28,
    height: 1.38,
    color: AppColors.black,
  );

  static const TextStyle bodyBold = TextStyle(
    fontFamily: AppFonts.satoshi,
    fontSize: 14,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.28,
    height: 1.38,
    color: AppColors.teal950,
  );

  static const TextStyle bodyLarge = TextStyle(
    fontFamily: AppFonts.satoshi,
    fontSize: 16,
    fontWeight: FontWeight.w400,
    letterSpacing: -0.32,
    height: 1.293,
    color: AppColors.grey800,
  );

  static const TextStyle bodyLargeBold = TextStyle(
    fontFamily: AppFonts.satoshi,
    fontSize: 16,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.32,
    height: 1.293,
    color: AppColors.black,
  );

  static const TextStyle paragraph = TextStyle(
    fontFamily: AppFonts.satoshi,
    fontSize: 13,
    fontWeight: FontWeight.w400,
    letterSpacing: -0.13,
    height: 1.7,
    color: AppColors.grey700,
  );

  static const TextStyle caption = TextStyle(
    fontFamily: AppFonts.satoshi,
    fontSize: 10,
    fontWeight: FontWeight.w400,
    letterSpacing: -0.2,
    height: 1.3,
    color: AppColors.grey700,
  );

  static const TextStyle linkMedium = TextStyle(
    fontFamily: AppFonts.satoshi,
    fontSize: 14,
    fontWeight: FontWeight.w500,
    letterSpacing: -0.14,
    height: 1.4,
    color: AppColors.primaryDeep,
  );

  static const TextStyle readMore = TextStyle(
    fontFamily: AppFonts.poppins,
    fontSize: 12,
    fontWeight: FontWeight.w500,
    letterSpacing: -0.12,
    height: 1.4,
    color: AppColors.readMore,
  );

  static const TextStyle journalCoverTitle = TextStyle(
    fontFamily: AppFonts.arvo,
    fontSize: 17,
    fontWeight: FontWeight.w700,
    height: 1.2,
    color: AppColors.tealInk,
  );

  static const TextStyle clockNumeral = TextStyle(
    fontFamily: AppFonts.agdasima,
    fontWeight: FontWeight.w700,
    height: 1.0,
    color: AppColors.sandInk,
  );

  static const TextStyle clockRingLabel = TextStyle(
    fontFamily: AppFonts.satoshi,
    fontSize: 13,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.26,
    height: 1.293,
    color: AppColors.sandInk,
  );

  static const TextStyle displayNumeral = TextStyle(
    fontFamily: AppFonts.geist,
    fontWeight: FontWeight.w600,
    height: 1.0,
    letterSpacing: -0.02,
    color: AppColors.white,
  );

  static const TextStyle entryDay = TextStyle(
    fontFamily: AppFonts.satoshi,
    fontSize: 32,
    fontWeight: FontWeight.w700,
    height: 1.15,
    color: AppColors.primary,
  );

  static const TextStyle entryMonth = TextStyle(
    fontFamily: AppFonts.satoshi,
    fontSize: 20,
    fontWeight: FontWeight.w700,
    height: 1.2,
    color: AppColors.black,
  );

  // Open journal. Page styles are in the book's design units and scale with it.

  static const TextStyle bookEyebrow = TextStyle(
    fontFamily: AppFonts.geist,
    fontSize: 9.5,
    fontWeight: FontWeight.w600,
    letterSpacing: 1.4,
    height: 1.2,
    color: AppColors.primary,
  );

  static const TextStyle bookTitle = TextStyle(
    fontFamily: AppFonts.arvo,
    fontSize: 18,
    fontWeight: FontWeight.w700,
    height: 1.25,
    color: AppColors.tealInk,
  );

  /// Body copy on ruled paper: each line is exactly 22 units tall.
  static const TextStyle bookBody = TextStyle(
    fontFamily: AppFonts.satoshi,
    fontSize: 13,
    fontWeight: FontWeight.w400,
    letterSpacing: -0.1,
    height: 22 / 13,
    color: AppColors.grey800,
  );

  static const TextStyle bookPageNumber = TextStyle(
    fontFamily: AppFonts.geist,
    fontSize: 10,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.6,
    height: 1.2,
    color: AppColors.grey500,
  );

  static const TextStyle bookChromeTitle = TextStyle(
    fontFamily: AppFonts.arvo,
    fontSize: 16,
    fontWeight: FontWeight.w700,
    height: 1.2,
    color: AppColors.creamText,
  );

  static const TextStyle bookChromeLabel = TextStyle(
    fontFamily: AppFonts.geist,
    fontSize: 13,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.2,
    height: 1.2,
    color: AppColors.creamText,
  );
}
