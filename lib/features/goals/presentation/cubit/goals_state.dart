part of 'goals_cubit.dart';

class GoalsState extends Equatable {
  const GoalsState({
    this.status = ViewStatus.initial,
    this.goals = const [],
    this.isSaving = false,
    this.errorMessage,
  });

  final ViewStatus status;
  final List<Goal> goals;
  final bool isSaving;
  final String? errorMessage;

  bool get isEmpty => status.isSuccess && goals.isEmpty;

  GoalsState copyWith({
    ViewStatus? status,
    List<Goal>? goals,
    bool? isSaving,
    String? errorMessage,
  }) {
    return GoalsState(
      status: status ?? this.status,
      goals: goals ?? this.goals,
      isSaving: isSaving ?? this.isSaving,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, goals, isSaving, errorMessage];
}
