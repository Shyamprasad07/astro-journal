import '../entities/journal_entry.dart';
import '../repositories/journal_repository.dart';

/// Validates and stores a new entry.
class AddJournalEntry {
  const AddJournalEntry(this._repository);

  final JournalRepository _repository;

  Future<JournalEntry> call({required String title, required String body}) {
    final trimmedTitle = title.trim();
    final trimmedBody = body.trim();
    if (trimmedTitle.isEmpty) {
      throw ArgumentError('A journal entry needs a title.');
    }
    if (trimmedBody.isEmpty) {
      throw ArgumentError('Write a few words before saving.');
    }
    return _repository.addEntry(title: trimmedTitle, body: trimmedBody);
  }
}
