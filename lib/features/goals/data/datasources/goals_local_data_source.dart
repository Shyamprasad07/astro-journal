import '../models/goal_model.dart';

/// In-memory goal store. Starts empty to match the first-time-user design.
class GoalsLocalDataSource {
  GoalsLocalDataSource({DateTime Function()? now}) : _now = now ?? DateTime.now;

  final DateTime Function() _now;
  final List<GoalModel> _goals = [];
  int _nextId = 1;

  Future<List<GoalModel>> fetchGoals() async {
    await Future<void>.delayed(const Duration(milliseconds: 150));
    return List.unmodifiable(_goals);
  }

  Future<GoalModel> insertGoal({required String title, String? note}) async {
    await Future<void>.delayed(const Duration(milliseconds: 250));
    final goal = GoalModel(
      id: 'goal-${_nextId++}',
      title: title,
      note: note,
      createdAt: _now(),
    );
    _goals.insert(0, goal);
    return goal;
  }
}
