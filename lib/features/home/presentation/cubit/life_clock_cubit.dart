import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/life_clock.dart';

part 'life_clock_state.dart';

/// Ticks once a second and publishes the user's elapsed lifetime.
class LifeClockCubit extends Cubit<LifeClockState> {
  LifeClockCubit({
    DateTime Function()? now,
    this._tick = const Duration(seconds: 1),
  }) : _now = now ?? DateTime.now,
       super(const LifeClockState());

  final DateTime Function() _now;
  final Duration _tick;
  Timer? _timer;

  void start(DateTime birthDate) {
    if (state.birthDate == birthDate && _timer != null) return;
    _timer?.cancel();
    _emitFor(birthDate);
    _timer = Timer.periodic(_tick, (_) => _emitFor(birthDate));
  }

  void stop() {
    _timer?.cancel();
    _timer = null;
  }

  void _emitFor(DateTime birthDate) {
    emit(
      LifeClockState(
        clock: LifeClock.between(birthDate, _now()),
        birthDate: birthDate,
      ),
    );
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
