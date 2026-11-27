import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/view_status.dart';
import '../../domain/entities/home_overview.dart';
import '../../domain/usecases/get_home_overview.dart';

part 'home_state.dart';

/// Loads the aggregated Home read model.
class HomeCubit extends Cubit<HomeState> {
  HomeCubit(this._getHomeOverview) : super(const HomeState());

  final GetHomeOverview _getHomeOverview;

  Future<void> load() async {
    emit(state.copyWith(status: ViewStatus.loading));
    try {
      final overview = await _getHomeOverview();
      emit(state.copyWith(status: ViewStatus.success, overview: overview));
    } catch (_) {
      emit(
        state.copyWith(
          status: ViewStatus.failure,
          errorMessage: 'We couldn’t load your day. Please try again.',
        ),
      );
    }
  }
}
