part of 'journal_cubit.dart';

class JournalState extends Equatable {
  const JournalState({
    this.status = ViewStatus.initial,
    this.cover,
    this.entries = const [],
    required this.selectedMonth,
    this.isSaving = false,
    this.errorMessage,
  });

  final ViewStatus status;
  final JournalCover? cover;

  /// All entries, newest first.
  final List<JournalEntry> entries;

  /// First day of the month currently selected in the chip row.
  final DateTime selectedMonth;
  final bool isSaving;
  final String? errorMessage;

  /// Months of the selected year, January to December.
  List<DateTime> get months => [
    for (var month = 1; month <= 12; month++)
      DateTime(selectedMonth.year, month),
  ];

  List<JournalEntry> get entriesForSelectedMonth => entries
      .where((entry) => entry.createdAt.isSameMonth(selectedMonth))
      .toList();

  JournalState copyWith({
    ViewStatus? status,
    JournalCover? cover,
    List<JournalEntry>? entries,
    DateTime? selectedMonth,
    bool? isSaving,
    String? errorMessage,
  }) {
    return JournalState(
      status: status ?? this.status,
      cover: cover ?? this.cover,
      entries: entries ?? this.entries,
      selectedMonth: selectedMonth ?? this.selectedMonth,
      isSaving: isSaving ?? this.isSaving,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [
    status,
    cover,
    entries,
    selectedMonth,
    isSaving,
    errorMessage,
  ];
}
