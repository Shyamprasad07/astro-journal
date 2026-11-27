import 'package:equatable/equatable.dart';

/// A single journal entry written by the user.
class JournalEntry extends Equatable {
  const JournalEntry({
    required this.id,
    required this.title,
    required this.body,
    required this.createdAt,
  });

  final String id;
  final String title;
  final String body;
  final DateTime createdAt;

  @override
  List<Object?> get props => [id, title, body, createdAt];
}
