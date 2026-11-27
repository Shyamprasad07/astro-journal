import '../../domain/entities/insights_period.dart';
import '../../domain/entities/insights_report.dart';
import '../../domain/repositories/insights_repository.dart';
import '../datasources/insights_local_data_source.dart';
import '../models/insights_report_model.dart';

class InsightsRepositoryImpl implements InsightsRepository {
  const InsightsRepositoryImpl(this._dataSource);

  final InsightsLocalDataSource _dataSource;

  @override
  Future<InsightsReport> getReport(InsightsPeriod period) async {
    final json = await _dataSource.fetchReport(period);
    return InsightsReportModel(json).toEntity();
  }
}
