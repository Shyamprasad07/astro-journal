import '../../domain/entities/journal_cover.dart';
import '../../domain/entities/journal_entry.dart';
import '../../domain/repositories/journal_repository.dart';
import '../datasources/journal_local_data_source.dart';

class JournalRepositoryImpl implements JournalRepository {
  const JournalRepositoryImpl(this._dataSource);

  final JournalLocalDataSource _dataSource;

  @override
  Future<JournalCover> getCover() async {
    final json = await _dataSource.fetchCover();
    return JournalCover(
      title: json['title'] as String,
      signName: json['signName'] as String,
    );
  }

  @override
  Future<List<JournalEntry>> getEntries() async {
    final models = await _dataSource.fetchEntries();
    return models.map((m) => m.toEntity()).toList();
  }

  @override
  Future<JournalEntry?> getEntry(String id) async {
    final model = await _dataSource.fetchEntry(id);
    return model?.toEntity();
  }

  @override
  Future<JournalEntry> addEntry({
    required String title,
    required String body,
  }) async {
    final model = await _dataSource.insertEntry(title: title, body: body);
    return model.toEntity();
  }
}
