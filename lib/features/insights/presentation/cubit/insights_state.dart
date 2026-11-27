part of 'insights_cubit.dart';

class InsightsState extends Equatable {
  const InsightsState({
    this.status = ViewStatus.initial,
    this.period = InsightsPeriod.today,
    this.reports = const {},
    this.errorMessage,
  });

  final ViewStatus status;
  final InsightsPeriod period;

  /// Reports already loaded, keyed by period, so switching back is instant.
  final Map<InsightsPeriod, InsightsReport> reports;
  final String? errorMessage;

  InsightsReport? get report => reports[period];

  InsightsState copyWith({
    ViewStatus? status,
    InsightsPeriod? period,
    Map<InsightsPeriod, InsightsReport>? reports,
    String? errorMessage,
  }) {
    return InsightsState(
      status: status ?? this.status,
      period: period ?? this.period,
      reports: reports ?? this.reports,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, period, reports, errorMessage];
}
