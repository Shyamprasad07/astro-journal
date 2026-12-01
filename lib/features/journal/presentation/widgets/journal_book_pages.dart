import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/extensions/date_formatting.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_svg.dart';
import '../../../../core/widgets/ornament_divider.dart';
import '../../../../core/widgets/press_scale.dart';
import '../../domain/entities/journal_entry.dart';

/// Leaves of the open journal. They are laid out in the book's design units
/// (a page is 322 × 404) and scaled together with the book.

/// Horizontal inset of page content: clears the spiral rings, which reach
/// 18 units into the page, and the margin rule.
const EdgeInsets _contentInset = EdgeInsets.only(left: 48, right: 22);

/// Height of one ruled line; matches [AppTextStyles.bookBody].
const double _ruleHeight = 22;

/// Cream notebook paper with a margin rule and a shade where the page curves
/// into the binding.
class BookPaper extends StatelessWidget {
  const BookPaper({super.key, required this.child});

  final Widget child;

  static const BorderRadius radius = BorderRadius.horizontal(
    left: Radius.circular(3),
    right: Radius.circular(10),
  );

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        borderRadius: radius,
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.paper, AppColors.paperShade],
        ),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          child,
          const Positioned(
            left: 40,
            top: 0,
            bottom: 0,
            width: 0.8,
            child: IgnorePointer(
              child: ColoredBox(color: AppColors.paperMargin),
            ),
          ),
          const Positioned(
            left: 0,
            top: 0,
            bottom: 0,
            width: 30,
            child: IgnorePointer(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.horizontal(
                    left: Radius.circular(3),
                  ),
                  gradient: LinearGradient(
                    colors: [Color(0x24000000), Color(0x00000000)],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// First page: the journal's title and an index of every entry.
class BookContentsPage extends StatelessWidget {
  const BookContentsPage({
    super.key,
    required this.title,
    required this.signName,
    required this.entries,
    required this.firstEntryPage,
    required this.onOpenEntry,
  });

  final String title;
  final String signName;

  /// Entries in the order they appear in the book.
  final List<JournalEntry> entries;

  /// Page number of `entries.first`; the rest follow consecutively.
  final int firstEntryPage;
  final ValueChanged<int> onOpenEntry;

  @override
  Widget build(BuildContext context) {
    final count = entries.length;
    return BookPaper(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: _contentInset.copyWith(top: 26),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('CONTENTS', style: AppTextStyles.bookEyebrow),
                const SizedBox(height: 6),
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.bookTitle,
                ),
                const SizedBox(height: 2),
                Text(
                  '$signName · $count ${count == 1 ? 'entry' : 'entries'}',
                  style: AppTextStyles.bodySmall,
                ),
                const SizedBox(height: 8),
                const OrnamentDivider(compact: true),
              ],
            ),
          ),
          const SizedBox(height: 6),
          Expanded(
            child: entries.isEmpty
                ? Padding(
                    padding: _contentInset,
                    child: const Center(
                      child: Text(
                        'No entries yet.\nYour story begins on the next page.',
                        textAlign: TextAlign.center,
                        style: AppTextStyles.bodySmall,
                      ),
                    ),
                  )
                : ListView.builder(
                    physics: const BouncingScrollPhysics(),
                    padding: _contentInset.copyWith(bottom: 8),
                    itemCount: count,
                    itemBuilder: (context, index) {
                      final page = firstEntryPage + index;
                      return _ContentsRow(
                        entry: entries[index],
                        page: page,
                        onTap: () => onOpenEntry(page),
                      );
                    },
                  ),
          ),
          const _PageFooter(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Swipe to turn the page',
                  style: AppTextStyles.bookPageNumber,
                ),
                SizedBox(width: 4),
                Icon(
                  Icons.arrow_forward_rounded,
                  size: 11,
                  color: AppColors.grey500,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ContentsRow extends StatelessWidget {
  const _ContentsRow({
    required this.entry,
    required this.page,
    required this.onTap,
  });

  final JournalEntry entry;
  final int page;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final date = entry.createdAt;
    return PressScale(
      onTap: onTap,
      scale: 0.98,
      semanticLabel: '${entry.title}, ${date.longDate}. Page $page',
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: const BoxDecoration(
          border: Border(
            bottom: BorderSide(color: AppColors.paperRule, width: 0.7),
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    entry.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.bodyBold.copyWith(
                      fontSize: 13,
                      height: 1.3,
                      color: AppColors.ink,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${date.day} ${date.monthShort} ${date.year} · '
                    '${date.timeLabel}',
                    style: AppTextStyles.caption.copyWith(
                      fontSize: 10.5,
                      color: AppColors.grey600,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            Text(
              '$page',
              style: AppTextStyles.bookEyebrow.copyWith(
                fontSize: 12,
                letterSpacing: 0,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// One entry written out on ruled paper. Long entries scroll within the page.
class BookEntryPage extends StatelessWidget {
  const BookEntryPage({
    super.key,
    required this.entry,
    required this.pageNumber,
  });

  final JournalEntry entry;
  final int pageNumber;

  @override
  Widget build(BuildContext context) {
    final date = entry.createdAt;
    return BookPaper(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: _contentInset.copyWith(top: 26),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        '${date.weekdayShort}, ${date.day} ${date.monthShort} '
                                '${date.year}'
                            .toUpperCase(),
                        style: AppTextStyles.bookEyebrow,
                      ),
                    ),
                    Text(date.timeLabel, style: AppTextStyles.caption),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  entry.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.bookTitle,
                ),
                const SizedBox(height: 6),
                const OrnamentDivider(compact: true),
              ],
            ),
          ),
          Expanded(
            child: _RuledScroll(
              child: Text(entry.body, style: AppTextStyles.bookBody),
            ),
          ),
          _PageFooter(
            child: Text(
              '$pageNumber',
              textAlign: TextAlign.center,
              style: AppTextStyles.bookPageNumber,
            ),
          ),
        ],
      ),
    );
  }
}

/// Last page: blank ruled paper inviting a new entry.
class BookFreshPage extends StatelessWidget {
  const BookFreshPage({
    super.key,
    required this.pageNumber,
    required this.onWrite,
  });

  final int pageNumber;
  final VoidCallback onWrite;

  @override
  Widget build(BuildContext context) {
    return BookPaper(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: _RuledScroll(
              top: 26,
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const AppSvg(AppAssets.ornamentStar, width: 22, height: 23),
                    const SizedBox(height: 12),
                    const Text(
                      'A fresh page',
                      textAlign: TextAlign.center,
                      style: AppTextStyles.bookTitle,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Every story needs a next chapter.\n'
                      'What is on your mind today?',
                      textAlign: TextAlign.center,
                      style: AppTextStyles.bodySmall.copyWith(height: 1.5),
                    ),
                    const SizedBox(height: 18),
                    AppButton(
                      label: 'Write an Entry',
                      onPressed: onWrite,
                      expand: false,
                      height: 40,
                    ),
                  ],
                ),
              ),
            ),
          ),
          _PageFooter(
            child: Text(
              '$pageNumber',
              textAlign: TextAlign.center,
              style: AppTextStyles.bookPageNumber,
            ),
          ),
        ],
      ),
    );
  }
}

/// Scrollable page body with notebook rules running edge to edge beneath
/// [child], which is inset clear of the binding.
class _RuledScroll extends StatelessWidget {
  const _RuledScroll({required this.child, this.top = 8});

  final Widget child;

  /// Gap above the first ruled line of text.
  final double top;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: CustomPaint(
              painter: _RulePainter(top: top),
              child: Padding(
                padding: _contentInset.copyWith(top: top, bottom: 12),
                child: child,
              ),
            ),
          ),
        );
      },
    );
  }
}

class _RulePainter extends CustomPainter {
  const _RulePainter({required this.top});

  final double top;

  /// Rules sit just under the baseline of each line of body text.
  static const double _baselineGap = 4;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.paperRule
      ..strokeWidth = 0.7;
    for (
      var y = top + _ruleHeight - _baselineGap;
      y < size.height;
      y += _ruleHeight
    ) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(_RulePainter oldDelegate) => oldDelegate.top != top;
}

class _PageFooter extends StatelessWidget {
  const _PageFooter({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: _contentInset.copyWith(top: 6, bottom: 12),
      child: child,
    );
  }
}
