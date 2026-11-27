import '../entities/goal.dart';

abstract interface class GoalsRepository {
  Future<List<Goal>> getGoals();
  Future<Goal> addGoal({required String title, String? note});
}
