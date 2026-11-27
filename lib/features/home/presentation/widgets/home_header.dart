import 'dart:math' as math;

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/app_layout.dart';
import '../../../../core/extensions/date_formatting.dart';
import '../../../../core/widgets/app_svg.dart';
import '../../domain/entities/user_profile.dart';
import '../cubit/life_clock_cubit.dart';
import 'icon_circle_button.dart';
import 'life_clock_dial.dart';

/// Dark gradient header with greeting, action buttons and the life clock.
class HomeHeader extends StatelessWidget {
  const HomeHeader({
    super.key,
    required this.profile,
    required this.onProfileTap,
    required this.onNotificationsTap,
    this.bottomBleed = 0,
  });

  final UserProfile profile;
  final VoidCallback onProfileTap;
  final VoidCallback onNotificationsTap;

  /// Extra height below the design frame where the dial keeps drawing, so a
  /// sheet laid over it shows the rings through its rounded corners.
  final double bottomBleed;

  static const double designWidth = 402;
  static const double designHeight = 344;

  /// The dial stops growing past this width so tablets keep the design's
  /// proportions instead of a giant clock.
  static const double maxDialWidth = 480;

  static double _columnWidth(double width) =>
      math.min(width, AppLayout.contentMaxWidth);

  static double _scale(double width) =>
      math.min(_columnWidth(width), maxDialWidth) / designWidth;

  /// Total height of the header, status bar included, for a given width.
  static double heightFor(double width, double topInset) =>
      topInset + designHeight * _scale(width);

  @override
  Widget build(BuildContext context) {
    final topInset = MediaQuery.viewPaddingOf(context).top;
    return LayoutBuilder(
      builder: (context, constraints) {
        final columnWidth = _columnWidth(constraints.maxWidth);
        final scale = _scale(constraints.maxWidth);
        final height = designHeight * scale;
        final dialCenter = Offset(
          columnWidth - LifeClockDial.designRightInset * scale,
          LifeClockDial.designCenterY * scale,
        );
        return ClipRect(
          child: Container(
            height: topInset + height + bottomBleed,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [AppColors.teal800, AppColors.teal950],
              ),
            ),
            padding: EdgeInsets.only(top: topInset, bottom: bottomBleed),
            child: Center(
              child: SizedBox(
                width: columnWidth,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    const Positioned(
                      left: 26,
                      top: -5,
                      child: _ZodiacDecorations(),
                    ),
                    Positioned.fill(
                      child: BlocBuilder<LifeClockCubit, LifeClockState>(
                        builder: (context, state) => Semantics(
                          label: _clockLabel(state),
                          child: LifeClockDial(
                            clock: state.clock,
                            scale: scale,
                            center: dialCenter,
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      left: 26,
                      top: 9,
                      child: _Greeting(profile: profile),
                    ),
                    Positioned(
                      right: 25,
                      top: 9,
                      child: Row(
                        children: [
                          IconCircleButton(
                            asset: AppAssets.iconProfile,
                            iconSize: const Size(15.1, 21.3),
                            semanticLabel: 'Profile',
                            onTap: onProfileTap,
                          ),
                          const SizedBox(width: 12),
                          IconCircleButton(
                            asset: AppAssets.iconBell,
                            iconSize: const Size(17.5, 21.6),
                            semanticLabel: 'Notifications',
                            onTap: onNotificationsTap,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  String _clockLabel(LifeClockState state) {
    final c = state.clock;
    return 'You have lived ${c.years} years, ${c.months} months, ${c.days} days, '
        '${c.hours} hours, ${c.minutes} minutes and ${c.seconds} seconds.';
  }
}

class _Greeting extends StatelessWidget {
  const _Greeting({required this.profile});

  final UserProfile profile;

  @override
  Widget build(BuildContext context) {
    final greeting = greetingForHour(DateTime.now().hour);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          greeting,
          style: AppTextStyles.bodySmall.copyWith(color: AppColors.cream50),
        ),
        Text(
          profile.name,
          style: AppTextStyles.screenTitle.copyWith(color: AppColors.grey200),
        ),
        const SizedBox(height: 2),
        Text(
          profile.traits.join('  •  '),
          style: AppTextStyles.bodySmallMedium.copyWith(
            color: AppColors.skyText,
          ),
        ),
      ],
    );
  }
}

/// Faint zodiac glyphs scattered behind the greeting (5% opacity in Figma).
class _ZodiacDecorations extends StatelessWidget {
  const _ZodiacDecorations();

  @override
  Widget build(BuildContext context) {
    final glyphs = AppAssets.homeGlyphDecorations;
    return ExcludeSemantics(
      child: SizedBox(
        width: 220,
        height: 241,
        child: Stack(
          children: [
            Positioned(
              left: 68,
              top: 89,
              child: AppSvg(glyphs[0], width: 25, height: 25, opacity: 0.05),
            ),
            Positioned(
              left: 181,
              top: 5,
              child: Transform.rotate(
                angle: -24.92 * math.pi / 180,
                child: AppSvg(
                  glyphs[1],
                  width: 32.7,
                  height: 32.7,
                  opacity: 0.05,
                ),
              ),
            ),
            Positioned(
              left: 25,
              top: 160,
              child: AppSvg(
                glyphs[2],
                width: 31.9,
                height: 31.9,
                opacity: 0.05,
              ),
            ),
            Positioned(
              left: 110,
              top: 4,
              child: Transform.rotate(
                angle: 15.95 * math.pi / 180,
                child: AppSvg(
                  glyphs[3],
                  width: 26.2,
                  height: 25.5,
                  opacity: 0.05,
                ),
              ),
            ),
            Positioned(
              left: 3,
              top: 109,
              child: Transform.rotate(
                angle: -16 * math.pi / 180,
                child: AppSvg(glyphs[4], width: 28, height: 24, opacity: 0.05),
              ),
            ),
            Positioned(
              left: 3,
              top: 218,
              child: Transform.rotate(
                angle: math.pi,
                child: AppSvg(glyphs[5], width: 24, height: 23, opacity: 0.05),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
