import '../../domain/entities/goal.dart';
import '../../domain/repositories/goals_repository.dart';
import '../datasources/goals_local_data_source.dart';

class GoalsRepositoryImpl implements GoalsRepository {
  const GoalsRepositoryImpl(this._dataSource);

  final GoalsLocalDataSource _dataSource;

  @override
  Future<List<Goal>> getGoals() async {
    final models = await _dataSource.fetchGoals();
    return models.map((m) => m.toEntity()).toList();
  }

  @override
  Future<Goal> addGoal({required String title, String? note}) async {
    final model = await _dataSource.insertGoal(title: title, note: note);
    return model.toEntity();
  }
}
