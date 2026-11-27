part of 'life_clock_cubit.dart';

class LifeClockState extends Equatable {
  const LifeClockState({this.clock = const LifeClock.zero(), this.birthDate});

  final LifeClock clock;
  final DateTime? birthDate;

  bool get isRunning => birthDate != null;

  @override
  List<Object?> get props => [clock, birthDate];
}
