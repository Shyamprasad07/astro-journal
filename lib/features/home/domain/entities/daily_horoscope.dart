import 'package:equatable/equatable.dart';

class DailyHoroscope extends Equatable {
  const DailyHoroscope({
    required this.sign,
    required this.date,
    required this.summary,
    required this.details,
  });

  final String sign;
  final DateTime date;

  /// Short text shown on the card.
  final String summary;

  /// Extra paragraph revealed by "Read more".
  final String details;

  @override
  List<Object?> get props => [sign, date, summary, details];
}
