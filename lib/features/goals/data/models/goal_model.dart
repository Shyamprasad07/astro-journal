import '../../domain/entities/goal.dart';

class GoalModel {
  const GoalModel({
    required this.id,
    required this.title,
    required this.createdAt,
    this.note,
  });

  factory GoalModel.fromJson(Map<String, dynamic> json) {
    return GoalModel(
      id: json['id'] as String,
      title: json['title'] as String,
      note: json['note'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }

  final String id;
  final String title;
  final String? note;
  final DateTime createdAt;

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'note': note,
    'createdAt': createdAt.toIso8601String(),
  };

  Goal toEntity() =>
      Goal(id: id, title: title, note: note, createdAt: createdAt);
}
