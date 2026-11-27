import 'package:equatable/equatable.dart';

import '../../../journal/domain/entities/journal_cover.dart';
import 'daily_horoscope.dart';
import 'numerology_reading.dart';
import 'user_profile.dart';

/// Everything the Home screen needs, aggregated in one read model.
class HomeOverview extends Equatable {
  const HomeOverview({
    required this.profile,
    required this.horoscope,
    required this.numerology,
    required this.journalCover,
  });

  final UserProfile profile;
  final DailyHoroscope horoscope;
  final NumerologyReading numerology;
  final JournalCover journalCover;

  @override
  List<Object?> get props => [profile, horoscope, numerology, journalCover];
}
