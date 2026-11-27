import '../entities/insights_period.dart';
import '../entities/insights_report.dart';

abstract interface class InsightsRepository {
  Future<InsightsReport> getReport(InsightsPeriod period);
}
