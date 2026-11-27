/// Mock payload for the Home screen, shaped like an API response.
class HomeLocalDataSource {
  HomeLocalDataSource({DateTime Function()? now}) : _now = now ?? DateTime.now;

  final DateTime Function() _now;

  static const Duration _latency = Duration(milliseconds: 150);

  Future<Map<String, dynamic>> fetchOverview() async {
    await Future<void>.delayed(_latency);
    final today = _now();
    return {
      'profile': {
        'name': 'Saniya',
        'birthDate': '2001-09-22T08:30:00',
        'zodiacSign': 'Gemini',
        'element': 'Air',
        'modality': 'Mutable',
        'rulingPlanet': 'Mercury',
      },
      'horoscope': {
        'sign': 'Gemini',
        'date': DateTime(today.year, today.month, today.day).toIso8601String(),
        'summary':
            'Your natural curiosity is your strength today. Stay open to new '
            'ideas, but give yourself time to focus before making decisions.',
        'details':
            'Conversations flow easily this evening, so say the thing you '
            'have been rehearsing. A small change in routine brings a fresh '
            'perspective, and an old idea finally finds its moment.',
      },
      'numerology': {
        'luckyNumber': 5,
        'isRevealed': false,
        'guidance':
            'Stay open to unexpected opportunities. Trust your instincts, '
            'explore something new, and avoid overthinking your next move.',
      },
      'journal': {'title': 'Saniya’s Journal', 'signName': 'Libra'},
    };
  }
}
