import 'package:equatable/equatable.dart';

/// Elapsed lifetime broken down into calendar units, as shown by the
/// concentric "life clock" on the Home screen.
class LifeClock extends Equatable {
  const LifeClock({
    required this.years,
    required this.months,
    required this.days,
    required this.hours,
    required this.minutes,
    required this.seconds,
  });

  /// Splits the time between [birth] and [now] into years, months, days and
  /// the remaining time of day. Months are calendar-aware, so 31 January plus
  /// one month lands on the last day of February.
  factory LifeClock.between(DateTime birth, DateTime now) {
    if (!now.isAfter(birth)) return const LifeClock.zero();

    var years = now.year - birth.year;
    if (_addMonths(birth, years * 12).isAfter(now)) years--;

    var months = 0;
    while (!_addMonths(birth, years * 12 + months + 1).isAfter(now)) {
      months++;
    }

    final anchor = _addMonths(birth, years * 12 + months);
    final remainder = now.difference(anchor);
    return LifeClock(
      years: years,
      months: months,
      days: remainder.inDays,
      hours: remainder.inHours % 24,
      minutes: remainder.inMinutes % 60,
      seconds: remainder.inSeconds % 60,
    );
  }

  const LifeClock.zero()
    : years = 0,
      months = 0,
      days = 0,
      hours = 0,
      minutes = 0,
      seconds = 0;

  final int years;
  final int months;
  final int days;
  final int hours;
  final int minutes;
  final int seconds;

  static DateTime _addMonths(DateTime date, int count) {
    final totalMonths = date.month - 1 + count;
    final year = date.year + totalMonths ~/ 12;
    final month = totalMonths % 12 + 1;
    final lastDay = DateTime(year, month + 1, 0).day;
    final day = date.day < lastDay ? date.day : lastDay;
    return DateTime(
      year,
      month,
      day,
      date.hour,
      date.minute,
      date.second,
      date.millisecond,
    );
  }

  @override
  List<Object?> get props => [years, months, days, hours, minutes, seconds];
}
