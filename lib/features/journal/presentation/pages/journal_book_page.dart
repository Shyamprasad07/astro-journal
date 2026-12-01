import 'dart:math' as math;
import 'dart:ui' show ImageFilter;

import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/app_motion.dart';
import '../../../../core/widgets/app_svg.dart';
import '../../../../core/widgets/journal_cover_card.dart';
import '../../../../core/widgets/press_scale.dart';
import '../../../../core/widgets/status_views.dart';
import '../cubit/journal_cubit.dart';
import '../widgets/journal_book.dart';
import '../widgets/journal_book_pages.dart';

/// What the reader chose on the way out of the book.
enum JournalBookResult { writeEntry }

/// The journal opened like a real notebook.
///
/// The closed book flies in from the cover on the Journal tab (a [Hero]
/// sharing [heroTag]), then the cover swings open around the spiral binding
/// onto a contents page. Each entry has its own ruled page; swipe or use the
/// arrows to turn pages. Closing riffles back to the cover, shuts it, and
/// returns the book to where it came from.
class JournalBookPage extends StatefulWidget {
  const JournalBookPage({super.key});

  static const String heroTag = 'journal-book';
  static const Duration transitionDuration = Duration(milliseconds: 520);
  static const Duration reverseTransitionDuration = Duration(milliseconds: 440);

  @override
  State<JournalBookPage> createState() => _JournalBookPageState();
}

class _JournalBookPageState extends State<JournalBookPage>
    with SingleTickerProviderStateMixin {
  /// Leaves turned so far, as in [JournalBook.position].
  late final AnimationController _position = AnimationController.unbounded(
    vsync: this,
  );

  ModalRoute<Object?>? _route;
  bool _opening = false;
  bool _closing = false;

  /// On-screen width of a page, so a drag across it turns exactly one leaf.
  double _pageWidth = 1;

  static const Duration _coverOpenDuration = Duration(milliseconds: 950);
  static const double _maxBookWidth = 520;
  static const double _flingVelocity = 300;

  /// Contents page, one page per entry, then the fresh page.
  int get _lastPage => context.read<JournalCubit>().state.entries.length + 2;

  bool get _canTurn => _opening && !_closing;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final route = ModalRoute.of(context);
    if (route == _route) return;
    _route?.animation?.removeStatusListener(_onRouteStatus);
    _route = route?..animation?.addStatusListener(_onRouteStatus);
    // While a Hero measures the new route offstage, the route reports itself
    // complete for a frame, so check again once that frame is done.
    WidgetsBinding.instance.addPostFrameCallback((_) => _openIfLanded());
  }

  @override
  void dispose() {
    _route?.animation?.removeStatusListener(_onRouteStatus);
    _position.dispose();
    super.dispose();
  }

  void _onRouteStatus(AnimationStatus status) => _openIfLanded();

  void _openIfLanded() {
    final route = _route;
    if (!mounted) return;
    if (route == null ||
        (!route.offstage && (route.animation?.isCompleted ?? true))) {
      _open();
    }
  }

  /// Opens the cover once the book has landed in the middle of the screen.
  void _open() {
    if (_opening) return;
    _opening = true;
    _position.animateTo(
      1,
      duration: AppMotion.resolve(context, _coverOpenDuration),
      curve: Curves.easeInOutCubic,
    );
  }

  /// Riffles back to the cover, closes it, then leaves the page.
  Future<void> _close([JournalBookResult? result]) async {
    if (_closing) return;
    _closing = true;
    _opening = true;
    await _turnTo(0, curve: Curves.easeInOutCubic);
    if (mounted) context.pop(result);
  }

  /// Turns to [target]; a jump across several leaves riffles through them.
  TickerFuture _turnTo(double target, {Curve curve = Curves.easeOutCubic}) {
    final distance = (target - _position.value).abs();
    final millis =
        200 + 380 * math.min(distance, 1) + 200 * math.max(distance - 1, 0);
    return _position.animateTo(
      target,
      duration: AppMotion.resolve(
        context,
        Duration(milliseconds: math.min(millis, 1500).round()),
      ),
      curve: curve,
    );
  }

  void _goToPage(int page) {
    if (!_canTurn) return;
    final target = page.clamp(1, _lastPage).toDouble();
    _turnTo(target, curve: Curves.easeInOutCubic);
  }

  void _turnBy(int delta) => _goToPage(_position.value.round() + delta);

  void _onDragStart(DragStartDetails details) {
    if (_canTurn) _position.stop();
  }

  void _onDragUpdate(DragUpdateDetails details) {
    if (!_canTurn) return;
    // Dragging left lifts the right edge of the page over the spine.
    final next = _position.value - details.primaryDelta! / _pageWidth;
    _position.value = next.clamp(0.0, _lastPage.toDouble());
  }

  void _onDragEnd(DragEndDetails details) {
    if (!_canTurn) return;
    final velocity = details.primaryVelocity ?? 0;
    final current = _position.value;
    var target = current.roundToDouble();
    if (velocity.abs() > _flingVelocity) {
      target = velocity < 0
          ? current.floorToDouble() + 1
          : current.ceilToDouble() - 1;
    }
    target = target.clamp(0.0, _lastPage.toDouble());
    // Turning back past the contents page shuts the cover.
    if (target == 0) {
      _close();
    } else {
      _turnTo(target);
    }
  }

  @override
  Widget build(BuildContext context) {
    final routeAnimation =
        ModalRoute.of(context)?.animation ?? kAlwaysCompleteAnimation;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: PopScope<JournalBookResult>(
        canPop: false,
        onPopInvokedWithResult: (didPop, _) {
          if (!didPop) _close();
        },
        child: Material(
          type: MaterialType.transparency,
          child: Stack(
            fit: StackFit.expand,
            children: [
              // Ignore taps until the book has landed, so a double tap on
              // the cover does not shut it straight away.
              _Backdrop(
                animation: routeAnimation,
                onTap: () {
                  if (_canTurn) _close();
                },
              ),
              SafeArea(
                child: BlocBuilder<JournalCubit, JournalState>(
                  builder: (context, state) {
                    final cover = state.cover;
                    if (cover == null) return const LoadingView();
                    return _buildBook(context, state);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBook(BuildContext context, JournalState state) {
    final cover = state.cover!;
    // A journal reads front to back, oldest entry first.
    final entries = state.entries.reversed.toList();
    const firstEntryPage = 2;
    final lastPage = entries.length + 2;
    // Built once per state change so turning pages does not rebuild them.
    final pages = <Widget>[
      BookContentsPage(
        title: cover.title,
        signName: cover.signName,
        entries: entries,
        firstEntryPage: firstEntryPage,
        onOpenEntry: _goToPage,
      ),
      for (var i = 0; i < entries.length; i++)
        BookEntryPage(entry: entries[i], pageNumber: firstEntryPage + i),
      BookFreshPage(
        pageNumber: lastPage,
        onWrite: () => _close(JournalBookResult.writeEntry),
      ),
    ];
    final count = entries.length;

    return Column(
      children: [
        _Chrome(
          position: _position,
          child: _TopBar(
            title: cover.title,
            subtitle:
                '${cover.signName} · $count ${count == 1 ? 'entry' : 'entries'}',
            onClose: _close,
            onWrite: () => _close(JournalBookResult.writeEntry),
          ),
        ),
        Expanded(
          child: LayoutBuilder(
            builder: (context, constraints) {
              const design = JournalCoverCard.designSize;
              final aspect = design.width / design.height;
              final width = math.min(
                _maxBookWidth,
                math.min(
                  constraints.maxWidth - 24,
                  (constraints.maxHeight - 16) * aspect,
                ),
              );
              _pageWidth = width * JournalBook.pageRect.width / design.width;
              return Center(
                child: SizedBox(
                  width: width,
                  height: width / aspect,
                  child: Hero(
                    tag: JournalBookPage.heroTag,
                    // The flight carries the closed book; the live one, with
                    // its page state, waits here for it to land.
                    // It flies in the navigator's overlay, outside any
                    // Material, so it needs its own for text to style.
                    flightShuttleBuilder: (_, _, _, _, _) => Material(
                      type: MaterialType.transparency,
                      child: JournalDesignBox(
                        child: JournalCoverArt(
                          title: cover.title,
                          signName: cover.signName,
                        ),
                      ),
                    ),
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onHorizontalDragStart: _onDragStart,
                      onHorizontalDragUpdate: _onDragUpdate,
                      onHorizontalDragEnd: _onDragEnd,
                      child: MediaQuery.withClampedTextScaling(
                        maxScaleFactor: 1.3,
                        child: AnimatedBuilder(
                          animation: _position,
                          builder: (context, _) => JournalBook(
                            position: _position.value,
                            title: cover.title,
                            signName: cover.signName,
                            pages: pages,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        _Chrome(
          position: _position,
          child: AnimatedBuilder(
            animation: _position,
            builder: (context, _) => _PageControls(
              page: _position.value.round().clamp(1, lastPage),
              lastPage: lastPage,
              onPrevious: () => _turnBy(-1),
              onNext: () => _turnBy(1),
            ),
          ),
        ),
      ],
    );
  }
}

/// Dims and blurs the Journal tab behind the book as the route comes in.
/// Tapping it closes the book.
class _Backdrop extends StatelessWidget {
  const _Backdrop({required this.animation, required this.onTap});

  final Animation<double> animation;
  final VoidCallback onTap;

  static const List<(Alignment, double)> _stars = [
    (Alignment(-0.82, -0.86), 14),
    (Alignment(0.78, -0.74), 10),
    (Alignment(0.9, 0.2), 12),
    (Alignment(-0.9, 0.42), 10),
    (Alignment(-0.6, 0.9), 14),
    (Alignment(0.66, 0.88), 10),
  ];

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: AnimatedBuilder(
        animation: animation,
        builder: (context, _) {
          final t = Curves.easeOut.transform(animation.value.clamp(0.0, 1.0));
          final scrim = DecoratedBox(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: const Alignment(0, -0.1),
                radius: 1.1,
                colors: [
                  AppColors.teal800.withValues(alpha: 0.9 * t),
                  AppColors.bookBackdrop.withValues(alpha: 0.96 * t),
                ],
              ),
            ),
            child: Stack(
              fit: StackFit.expand,
              children: [
                for (final (alignment, size) in _stars)
                  Align(
                    alignment: alignment,
                    child: AppSvg(
                      AppAssets.journalSparkleLarge,
                      width: size,
                      height: size,
                      opacity: 0.55 * t,
                    ),
                  ),
              ],
            ),
          );
          if (t == 0) return scrim;
          return BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10 * t, sigmaY: 10 * t),
            child: scrim,
          );
        },
      ),
    );
  }
}

/// Fades the bars in as the cover opens and out as it closes.
class _Chrome extends StatelessWidget {
  const _Chrome({required this.position, required this.child});

  final Animation<double> position;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: position,
      child: child,
      builder: (context, child) {
        final opacity = position.value.clamp(0.0, 1.0);
        return IgnorePointer(
          ignoring: opacity < 1,
          child: Opacity(opacity: opacity, child: child),
        );
      },
    );
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar({
    required this.title,
    required this.subtitle,
    required this.onClose,
    required this.onWrite,
  });

  final String title;
  final String subtitle;
  final VoidCallback onClose;
  final VoidCallback onWrite;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: Row(
        children: [
          _ChromeButton(
            icon: Icons.close_rounded,
            label: 'Close journal',
            onTap: onClose,
          ),
          Expanded(
            child: Column(
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.bookChromeTitle,
                ),
                const SizedBox(height: 3),
                Text(
                  subtitle,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.bookChromeLabel.copyWith(
                    fontSize: 12,
                    color: AppColors.readMore,
                  ),
                ),
              ],
            ),
          ),
          _ChromeButton(
            icon: Icons.edit_rounded,
            label: 'Write an entry',
            onTap: onWrite,
          ),
        ],
      ),
    );
  }
}

class _PageControls extends StatelessWidget {
  const _PageControls({
    required this.page,
    required this.lastPage,
    required this.onPrevious,
    required this.onNext,
  });

  final int page;
  final int lastPage;
  final VoidCallback onPrevious;
  final VoidCallback onNext;

  String get _label {
    if (page <= 1) return 'Contents';
    if (page >= lastPage) return 'A fresh page';
    return 'Entry ${page - 1} of ${lastPage - 2}';
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _ChromeButton(
            icon: Icons.chevron_left_rounded,
            label: 'Previous page',
            onTap: page > 1 ? onPrevious : null,
          ),
          SizedBox(
            width: 140,
            child: Text(
              _label,
              textAlign: TextAlign.center,
              style: AppTextStyles.bookChromeLabel,
            ),
          ),
          _ChromeButton(
            icon: Icons.chevron_right_rounded,
            label: 'Next page',
            onTap: page < lastPage ? onNext : null,
          ),
        ],
      ),
    );
  }
}

/// Round translucent icon button for the dark backdrop.
class _ChromeButton extends StatelessWidget {
  const _ChromeButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return PressScale(
      onTap: onTap,
      scale: 0.9,
      semanticLabel: label,
      child: AnimatedOpacity(
        opacity: onTap == null ? 0.3 : 1,
        duration: AppMotion.resolve(context, AppMotion.fast),
        child: Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.white.withValues(alpha: 0.12),
            border: Border.all(color: AppColors.white.withValues(alpha: 0.2)),
          ),
          child: Icon(icon, size: 22, color: AppColors.creamText),
        ),
      ),
    );
  }
}
