import '../entities/insights_period.dart';
import '../entities/insights_report.dart';
import '../repositories/insights_repository.dart';

class GetInsightsReport {
  const GetInsightsReport(this._repository);

  final InsightsRepository _repository;

  Future<InsightsReport> call(InsightsPeriod period) =>
      _repository.getReport(period);
}
