import '../entities/goal.dart';
import '../repositories/goals_repository.dart';

/// Validates and stores a new goal.
class AddGoal {
  const AddGoal(this._repository);

  final GoalsRepository _repository;

  Future<Goal> call({required String title, String? note}) {
    final trimmedTitle = title.trim();
    if (trimmedTitle.isEmpty) {
      throw ArgumentError('Give your goal a name.');
    }
    final trimmedNote = note?.trim();
    return _repository.addGoal(
      title: trimmedTitle,
      note: trimmedNote == null || trimmedNote.isEmpty ? null : trimmedNote,
    );
  }
}
