import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/view_status.dart';
import '../../domain/entities/goal.dart';
import '../../domain/usecases/add_goal.dart';
import '../../domain/usecases/get_goals.dart';

part 'goals_state.dart';

/// Owns the goal list shared by the Home card and the Goals tab.
class GoalsCubit extends Cubit<GoalsState> {
  GoalsCubit({required this._getGoals, required this._addGoal})
    : super(const GoalsState());

  final GetGoals _getGoals;
  final AddGoal _addGoal;

  Future<void> load() async {
    emit(state.copyWith(status: ViewStatus.loading));
    try {
      final goals = await _getGoals();
      emit(state.copyWith(status: ViewStatus.success, goals: goals));
    } catch (_) {
      emit(
        state.copyWith(
          status: ViewStatus.failure,
          errorMessage: 'Your goals could not be loaded.',
        ),
      );
    }
  }

  /// Returns true when the goal was stored.
  Future<bool> addGoal({required String title, String? note}) async {
    emit(state.copyWith(isSaving: true));
    try {
      final goal = await _addGoal(title: title, note: note);
      emit(
        state.copyWith(
          isSaving: false,
          status: ViewStatus.success,
          goals: [goal, ...state.goals],
        ),
      );
      return true;
    } on ArgumentError catch (error) {
      emit(state.copyWith(isSaving: false, errorMessage: error.message));
      return false;
    } catch (_) {
      emit(
        state.copyWith(
          isSaving: false,
          errorMessage: 'The goal could not be saved. Please try again.',
        ),
      );
      return false;
    }
  }
}
