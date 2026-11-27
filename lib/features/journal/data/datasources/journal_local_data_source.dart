import '../models/journal_entry_model.dart';

/// In-memory store seeded with mock entries relative to the current date so
/// the current month always has content.
class JournalLocalDataSource {
  JournalLocalDataSource({DateTime Function()? now})
    : _now = now ?? DateTime.now {
    _entries.addAll(_seed());
  }

  final DateTime Function() _now;
  final List<JournalEntryModel> _entries = [];
  int _nextId = 100;

  static const Duration _latency = Duration(milliseconds: 150);

  Future<Map<String, dynamic>> fetchCover() async {
    await Future<void>.delayed(_latency);
    return const {'title': 'Saniya’s Journal', 'signName': 'Libra'};
  }

  Future<List<JournalEntryModel>> fetchEntries() async {
    await Future<void>.delayed(_latency);
    return List.unmodifiable(_entries);
  }

  Future<JournalEntryModel?> fetchEntry(String id) async {
    await Future<void>.delayed(const Duration(milliseconds: 120));
    for (final entry in _entries) {
      if (entry.id == id) return entry;
    }
    return null;
  }

  Future<JournalEntryModel> insertEntry({
    required String title,
    required String body,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 250));
    final model = JournalEntryModel(
      id: 'entry-${_nextId++}',
      title: title,
      body: body,
      createdAt: _now(),
    );
    _entries.insert(0, model);
    return model;
  }

  List<JournalEntryModel> _seed() {
    final now = _now();
    DateTime at(int daysAgo, int hour, int minute) {
      final day = now.subtract(Duration(days: daysAgo));
      return DateTime(day.year, day.month, day.day, hour, minute);
    }

    final raw = <Map<String, dynamic>>[
      {
        'id': 'entry-1',
        'title': 'A Day to Remember',
        'body':
            'Today felt like a good day to slow down. I finally made time for '
            'something I had been postponing for weeks: a long walk with no '
            'destination. The air was cool, the streets were quiet, and for '
            'once my thoughts were not racing ahead of me.',
        'createdAt': at(1, 18, 30).toIso8601String(),
      },
      {
        'id': 'entry-2',
        'title': 'A Thought to Keep',
        'body':
            'I’m learning to trust my own pace and enjoy the journey. '
            'Comparing my timeline to everyone else’s only makes the road '
            'feel longer than it really is.',
        'createdAt': at(3, 18, 30).toIso8601String(),
      },
      {
        'id': 'entry-3',
        'title': 'Something I Realized',
        'body':
            'Small steps can still move me closer to where I want to be. '
            'Progress does not need to be loud to be real.',
        'createdAt': at(4, 18, 30).toIso8601String(),
      },
      {
        'id': 'entry-4',
        'title': 'Quiet Morning',
        'body':
            'Woke up before the alarm and watched the light change on the '
            'wall. No plans, no rush. I want more mornings like this.',
        'createdAt': at(34, 7, 45).toIso8601String(),
      },
      {
        'id': 'entry-5',
        'title': 'Letting Go',
        'body':
            'Cleared out the drawer I had been avoiding. It is strange how '
            'much lighter a room feels when you let go of what you no longer '
            'need.',
        'createdAt': at(41, 20, 10).toIso8601String(),
      },
      {
        'id': 'entry-6',
        'title': 'A Conversation Worth Having',
        'body':
            'Called an old friend after months of silence. We picked up '
            'exactly where we left off, and I realised some bonds do not '
            'need maintenance to stay strong.',
        'createdAt': at(66, 21, 0).toIso8601String(),
      },
    ];
    return raw.map(JournalEntryModel.fromJson).toList();
  }
}
