import '../entities/journal_cover.dart';
import '../entities/journal_entry.dart';
import '../repositories/journal_repository.dart';

/// Loads the cover and all entries, newest first.
class GetJournalOverview {
  const GetJournalOverview(this._repository);

  final JournalRepository _repository;

  Future<({JournalCover cover, List<JournalEntry> entries})> call() async {
    final results = await Future.wait([
      _repository.getCover(),
      _repository.getEntries(),
    ]);
    final entries = List<JournalEntry>.from(results[1] as List<JournalEntry>)
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return (cover: results[0] as JournalCover, entries: entries);
  }
}
