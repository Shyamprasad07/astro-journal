/// Lightweight date formatting helpers for the formats used in the UI.
extension DateFormatting on DateTime {
  static const List<String> _monthsShort = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];

  static const List<String> _monthsLong = [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];

  static const List<String> _weekdaysShort = [
    'Mon',
    'Tue',
    'Wed',
    'Thu',
    'Fri',
    'Sat',
    'Sun',
  ];

  /// `Aug`
  String get monthShort => _monthsShort[month - 1];

  /// `August`
  String get monthLong => _monthsLong[month - 1];

  /// `Mon`
  String get weekdayShort => _weekdaysShort[weekday - 1];

  /// `06:30 PM`
  String get timeLabel {
    final hour12 = hour % 12 == 0 ? 12 : hour % 12;
    final suffix = hour < 12 ? 'AM' : 'PM';
    return '${_two(hour12)}:${_two(minute)} $suffix';
  }

  /// `13 August 2026`
  String get longDate => '$day $monthLong $year';

  /// `Sept 22, 2001` (uses the four-letter form for September as in the design).
  String get birthDateLabel {
    final monthLabel = month == 9 ? 'Sept' : monthShort;
    return '$monthLabel $day, $year';
  }

  /// `Aug 12, 2026 · 06:30 PM`
  String get entryDateTime => '$monthShort $day, $year · $timeLabel';

  bool isSameMonth(DateTime other) =>
      year == other.year && month == other.month;

  static String _two(int value) => value.toString().padLeft(2, '0');
}

/// Returns the greeting used in the Home header for the given hour.
String greetingForHour(int hour) {
  if (hour < 12) return 'Good Morning,';
  if (hour < 17) return 'Good Afternoon,';
  return 'Good Evening,';
}
