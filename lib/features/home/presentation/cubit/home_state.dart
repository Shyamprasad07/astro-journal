part of 'home_cubit.dart';

class HomeState extends Equatable {
  const HomeState({
    this.status = ViewStatus.initial,
    this.overview,
    this.errorMessage,
  });

  final ViewStatus status;
  final HomeOverview? overview;
  final String? errorMessage;

  HomeState copyWith({
    ViewStatus? status,
    HomeOverview? overview,
    String? errorMessage,
  }) {
    return HomeState(
      status: status ?? this.status,
      overview: overview ?? this.overview,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, overview, errorMessage];
}
