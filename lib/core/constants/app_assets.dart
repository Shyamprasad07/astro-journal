/// Paths of bundled image assets.
abstract final class AppAssets {
  static const String _common = 'assets/images/common';
  static const String _home = 'assets/images/home';
  static const String _journal = 'assets/images/journal';
  static const String _insights = 'assets/images/insights';
  static const String _nav = 'assets/images/nav';

  // Shared.
  static const String luckyCube = '$_common/lucky_cube.svg';
  static const String luckyRing = '$_common/lucky_ring.svg';
  static const String ornamentDivider = '$_common/ornament_divider.svg';
  static const String ornamentStar = '$_common/ornament_star.svg';

  // Home.
  static const List<String> homeGlyphDecorations = [
    '$_home/glyph_deco_1.svg',
    '$_home/glyph_deco_2.svg',
    '$_home/glyph_deco_3.svg',
    '$_home/glyph_deco_4.svg',
    '$_home/glyph_deco_5.svg',
    '$_home/glyph_deco_6.svg',
  ];
  static const String iconBell = '$_home/icon_bell.svg';
  static const String iconProfile = '$_home/icon_profile.svg';
  static const String goalMountains = '$_home/goal_mountains.svg';
  static const String iconPlusWhite = '$_home/icon_plus_white.svg';
  static const String horoscopeStars = '$_home/horoscope_stars.svg';
  static const String geminiCoin = '$_home/gemini_coin.svg';
  static const String chevronReadMore = '$_home/chevron_read_more.svg';

  // Journal.
  static const String journalCoverBase = '$_journal/cover_base.svg';
  static const String journalCoverCorner = '$_journal/cover_corner.svg';
  static const String journalCoverTitlePlate =
      '$_journal/cover_title_plate.svg';
  static const String journalSpiralRing = '$_journal/spiral_ring.svg';
  static const String journalSpiralRingTop = '$_journal/spiral_ring_top.svg';
  static const String journalZodiacWheel = '$_journal/cover_zodiac_wheel.png';
  static const String journalLibraGlyph = '$_journal/libra_glyph.svg';
  static const String journalSparkleLarge = '$_journal/sparkle_1.svg';
  static const String journalSparkleSmall = '$_journal/sparkle_2.svg';
  static const String journalSpineShadow = '$_journal/spine_shadow.png';
  static const String journalGlow = '$_journal/background_glow.png';
  static const String chevronRight = '$_journal/chevron_right.svg';
  static const String iconPlusTeal = '$_journal/icon_plus_teal.svg';

  // Insights.
  static const String wheelInner = '$_insights/wheel_inner.png';
  static const String wheelInnerPlain = '$_insights/wheel_inner_plain.png';
  static const String signCancer = '$_insights/sign_cancer.png';
  static const String signTaurus = '$_insights/sign_taurus.png';
  static const String signVirgo = '$_insights/sign_virgo.png';
  static const String signAries = '$_insights/sign_aries.png';
  static const String zodiacLeoBadge = '$_insights/zodiac_leo_badge.png';
  static const String iconCancer = '$_insights/icon_cancer.png';
  static const String iconLeo = '$_insights/icon_leo.png';
  static const String compassRose = '$_insights/compass_rose.png';
  static const String clover = '$_insights/clover.png';
  static const String focusIllustration = '$_insights/focus_illustration.png';
  static const String funFactsPaper = '$_insights/fun_facts_paper.png';
  static const String destinyPath = '$_insights/destiny_path.png';
  static const String insightsGlow = '$_insights/background_glow.png';

  // Bottom navigation.
  static const String navHome = '$_nav/home.svg';
  static const String navHomeSparkle = '$_nav/home_sparkle.svg';
  static const String navGoals = '$_nav/goals.svg';
  static const String navJournal = '$_nav/journal.svg';
  static const String navInsights = '$_nav/insights.svg';
  static const String navActiveMarker = '$_nav/active_marker.svg';
}
