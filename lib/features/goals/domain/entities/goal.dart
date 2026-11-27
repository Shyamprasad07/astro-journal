import 'package:equatable/equatable.dart';

/// An intention the user wants to work towards.
class Goal extends Equatable {
  const Goal({
    required this.id,
    required this.title,
    required this.createdAt,
    this.note,
  });

  final String id;
  final String title;
  final String? note;
  final DateTime createdAt;

  @override
  List<Object?> get props => [id, title, note, createdAt];
}
