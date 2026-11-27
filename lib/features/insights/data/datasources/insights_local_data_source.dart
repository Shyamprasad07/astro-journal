import '../../domain/entities/insights_period.dart';

/// Mock Insights payloads, one per period, shaped like an API response.
class InsightsLocalDataSource {
  const InsightsLocalDataSource();

  static const Map<String, dynamic> _birthChart = {
    'name': 'Saniya',
    'birthDate': '2001-09-22T08:30:00',
    'sunSign': 'Cancer',
    'moonSign': 'Leo',
    'risingSign': 'Leo',
    'placements': [
      {'sign': 'Cancer', 'body': 'Sun'},
      {'sign': 'Taurus', 'body': 'Mercury'},
      {'sign': 'Virgo', 'body': 'Venus'},
      {'sign': 'Aries', 'body': 'Mars'},
      {'sign': 'Leo', 'body': 'Rising'},
    ],
  };

  static const Map<String, dynamic> _funFact = {
    'funFact':
        'Leo is ruled by the Sun ☀️, which is why it’s traditionally '
        'associated with confidence, creativity, warmth, and a natural '
        'desire to shine.',
  };

  static const Map<InsightsPeriod, Map<String, dynamic>> _astrology = {
    InsightsPeriod.yesterday: {
      'focus': 'Rest',
      'horoscope':
          'Yesterday asked you to pause. Energy ran low in the afternoon, '
          'and the best decisions came from stepping back rather than '
          'pushing through. A quiet conversation brought clarity.',
      'favourableDirection': 'East',
      'luckyColour': {'name': 'Ivory', 'argb': 0xFFF3EBD3},
    },
    InsightsPeriod.today: {
      'focus': 'Career',
      'horoscope':
          'Give yourself time to heal and focus on your well-being today. '
          'Avoid unhealthy habits and choose nourishing foods. Stay '
          'patient—positive career opportunities are on the way, while love '
          'brings warmth and connection.',
      'favourableDirection': 'North',
      'luckyColour': {'name': 'Pink', 'argb': 0xFFFF5C9A},
    },
    InsightsPeriod.tomorrow: {
      'focus': 'Love',
      'horoscope':
          'Tomorrow favours honesty. Say what you feel before the moment '
          'passes, and let someone surprise you. Finances look steady, so '
          'spend your attention on people rather than plans.',
      'favourableDirection': 'West',
      'luckyColour': {'name': 'Coral', 'argb': 0xFFFF8A65},
    },
    InsightsPeriod.week: {
      'focus': 'Balance',
      'horoscope':
          'This week stretches you between ambition and rest. Monday and '
          'Tuesday reward bold moves; the weekend asks you to recover. '
          'Keep promises small and you will keep all of them.',
      'favourableDirection': 'South',
      'luckyColour': {'name': 'Teal', 'argb': 0xFF298EA0},
    },
    InsightsPeriod.month: {
      'focus': 'Growth',
      'horoscope':
          'A month of slow, visible progress. Something you planted earlier '
          'in the year begins to show. Protect your mornings, say yes to '
          'one invitation you would normally decline.',
      'favourableDirection': 'North-East',
      'luckyColour': {'name': 'Gold', 'argb': 0xFFE2B84A},
    },
    InsightsPeriod.year: {
      'focus': 'Purpose',
      'horoscope':
          'The year rewards consistency over intensity. Relationships deepen '
          'where you show up regularly, and a long-held goal finally feels '
          'within reach by late autumn.',
      'favourableDirection': 'North',
      'luckyColour': {'name': 'Violet', 'argb': 0xFF8E6CC9},
    },
  };

  static const Map<InsightsPeriod, Map<String, dynamic>> _numerology = {
    InsightsPeriod.yesterday: {
      'luckyNumber': 4,
      'guidance':
          'Structure served you well. Finishing what you started mattered '
          'more than starting something new.',
    },
    InsightsPeriod.today: {
      'luckyNumber': 5,
      'guidance':
          'Stay open to unexpected opportunities. Trust your instincts, '
          'explore something new, and avoid overthinking your next move.',
    },
    InsightsPeriod.tomorrow: {
      'luckyNumber': 2,
      'guidance':
          'Partnership is the theme. Listen twice as much as you speak and '
          'let a shared idea take the lead.',
    },
    InsightsPeriod.week: {
      'luckyNumber': 8,
      'guidance':
          'Ambition is favoured. Organise your resources and make the ask '
          'you have been postponing.',
    },
    InsightsPeriod.month: {
      'luckyNumber': 3,
      'guidance':
          'Creativity flows. Share your work early, even when it feels '
          'unfinished; feedback is the fuel this month.',
    },
    InsightsPeriod.year: {
      'luckyNumber': 1,
      'guidance':
          'A year of beginnings. Lead with intention and let independence '
          'shape the choices that define the next chapter.',
    },
  };

  Future<Map<String, dynamic>> fetchReport(InsightsPeriod period) async {
    await Future<void>.delayed(const Duration(milliseconds: 150));
    return {
      'period': period.name,
      'birthChart': _birthChart,
      'astrology': {..._astrology[period]!, ..._funFact},
      'numerology': {
        ..._numerology[period]!,
        'destinyNumber': 7,
        'destinyTitle': 'The Seeker',
      },
    };
  }
}
