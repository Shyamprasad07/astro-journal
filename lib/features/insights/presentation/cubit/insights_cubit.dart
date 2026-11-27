import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/view_status.dart';
import '../../domain/entities/insights_period.dart';
import '../../domain/entities/insights_report.dart';
import '../../domain/usecases/get_insights_report.dart';

part 'insights_state.dart';

/// Loads the Insights report for the selected period.
class InsightsCubit extends Cubit<InsightsState> {
  InsightsCubit(this._getInsightsReport) : super(const InsightsState());

  final GetInsightsReport _getInsightsReport;

  Future<void> load() => selectPeriod(state.period, force: true);

  Future<void> selectPeriod(InsightsPeriod period, {bool force = false}) async {
    if (!force && period == state.period && state.reports.containsKey(period)) {
      return;
    }
    if (!force && state.reports.containsKey(period)) {
      emit(state.copyWith(period: period, status: ViewStatus.success));
      return;
    }
    emit(state.copyWith(period: period, status: ViewStatus.loading));
    try {
      final report = await _getInsightsReport(period);
      if (state.period != period) return;
      emit(
        state.copyWith(
          status: ViewStatus.success,
          reports: {...state.reports, period: report},
        ),
      );
    } catch (_) {
      if (state.period != period) return;
      emit(
        state.copyWith(
          status: ViewStatus.failure,
          errorMessage: 'Your insights could not be loaded. Please try again.',
        ),
      );
    }
  }
}
