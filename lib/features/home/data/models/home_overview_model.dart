import '../../../journal/domain/entities/journal_cover.dart';
import '../../domain/entities/daily_horoscope.dart';
import '../../domain/entities/home_overview.dart';
import '../../domain/entities/numerology_reading.dart';
import '../../domain/entities/user_profile.dart';

/// Maps the mock Home payload onto domain entities.
class HomeOverviewModel {
  const HomeOverviewModel(this._json);

  final Map<String, dynamic> _json;

  HomeOverview toEntity() {
    final profile = _json['profile'] as Map<String, dynamic>;
    final horoscope = _json['horoscope'] as Map<String, dynamic>;
    final numerology = _json['numerology'] as Map<String, dynamic>;
    final journal = _json['journal'] as Map<String, dynamic>;

    return HomeOverview(
      profile: UserProfile(
        name: profile['name'] as String,
        birthDate: DateTime.parse(profile['birthDate'] as String),
        zodiacSign: profile['zodiacSign'] as String,
        element: profile['element'] as String,
        modality: profile['modality'] as String,
        rulingPlanet: profile['rulingPlanet'] as String,
      ),
      horoscope: DailyHoroscope(
        sign: horoscope['sign'] as String,
        date: DateTime.parse(horoscope['date'] as String),
        summary: horoscope['summary'] as String,
        details: horoscope['details'] as String,
      ),
      numerology: NumerologyReading(
        luckyNumber: numerology['luckyNumber'] as int,
        guidance: numerology['guidance'] as String,
        isRevealed: numerology['isRevealed'] as bool,
      ),
      journalCover: JournalCover(
        title: journal['title'] as String,
        signName: journal['signName'] as String,
      ),
    );
  }
}
