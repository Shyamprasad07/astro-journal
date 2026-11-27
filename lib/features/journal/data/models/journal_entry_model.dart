import '../../domain/entities/journal_entry.dart';

/// Data representation of a journal entry as it would arrive from storage.
class JournalEntryModel {
  const JournalEntryModel({
    required this.id,
    required this.title,
    required this.body,
    required this.createdAt,
  });

  factory JournalEntryModel.fromJson(Map<String, dynamic> json) {
    return JournalEntryModel(
      id: json['id'] as String,
      title: json['title'] as String,
      body: json['body'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }

  final String id;
  final String title;
  final String body;
  final DateTime createdAt;

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'body': body,
    'createdAt': createdAt.toIso8601String(),
  };

  JournalEntry toEntity() =>
      JournalEntry(id: id, title: title, body: body, createdAt: createdAt);
}
