import '../entities/journal_cover.dart';
import '../entities/journal_entry.dart';

abstract interface class JournalRepository {
  Future<JournalCover> getCover();
  Future<List<JournalEntry>> getEntries();
  Future<JournalEntry?> getEntry(String id);
  Future<JournalEntry> addEntry({required String title, required String body});
}
