/// Route paths and names used by the router.
abstract final class AppRoutes {
  static const String home = '/home';
  static const String goals = '/goals';
  static const String journal = '/journal';
  static const String journalNewEntry = 'new';
  static const String journalEntry = 'entry/:id';
  static const String journalBook = 'book';
  static const String insights = '/insights';

  static const String journalNewEntryName = 'journalNewEntry';
  static const String journalEntryName = 'journalEntry';
  static const String journalBookName = 'journalBook';
}
