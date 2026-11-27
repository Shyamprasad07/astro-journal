import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/extensions/date_formatting.dart';
import '../../../../core/utils/view_status.dart';
import '../../domain/entities/journal_cover.dart';
import '../../domain/entities/journal_entry.dart';
import '../../domain/usecases/add_journal_entry.dart';
import '../../domain/usecases/get_journal_overview.dart';

part 'journal_state.dart';

/// Loads the journal, filters entries by month and stores new entries.
class JournalCubit extends Cubit<JournalState> {
  JournalCubit({
    required this._getJournalOverview,
    required this._addJournalEntry,
    DateTime Function()? now,
  }) : super(JournalState(selectedMonth: _monthOf((now ?? DateTime.now)())));

  final GetJournalOverview _getJournalOverview;
  final AddJournalEntry _addJournalEntry;

  static DateTime _monthOf(DateTime date) => DateTime(date.year, date.month);

  Future<void> load() async {
    emit(state.copyWith(status: ViewStatus.loading));
    try {
      final overview = await _getJournalOverview();
      emit(
        state.copyWith(
          status: ViewStatus.success,
          cover: overview.cover,
          entries: overview.entries,
        ),
      );
    } catch (_) {
      emit(
        state.copyWith(
          status: ViewStatus.failure,
          errorMessage: 'Your journal could not be opened. Please try again.',
        ),
      );
    }
  }

  void selectMonth(DateTime month) {
    final normalised = _monthOf(month);
    if (normalised == state.selectedMonth) return;
    emit(state.copyWith(selectedMonth: normalised));
  }

  JournalEntry? entryById(String id) {
    for (final entry in state.entries) {
      if (entry.id == id) return entry;
    }
    return null;
  }

  /// Stores a new entry and selects its month so it is visible immediately.
  Future<JournalEntry?> addEntry({
    required String title,
    required String body,
  }) async {
    emit(state.copyWith(isSaving: true));
    try {
      final entry = await _addJournalEntry(title: title, body: body);
      emit(
        state.copyWith(
          isSaving: false,
          status: ViewStatus.success,
          entries: [entry, ...state.entries],
          selectedMonth: _monthOf(entry.createdAt),
        ),
      );
      return entry;
    } on ArgumentError catch (error) {
      emit(state.copyWith(isSaving: false, errorMessage: error.message));
      return null;
    } catch (_) {
      emit(
        state.copyWith(
          isSaving: false,
          errorMessage: 'The entry could not be saved. Please try again.',
        ),
      );
      return null;
    }
  }
}
