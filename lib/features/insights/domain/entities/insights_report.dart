import 'package:equatable/equatable.dart';

import 'astrology_insight.dart';
import 'birth_chart.dart';
import 'insights_period.dart';
import 'numerology_insight.dart';

/// Full Insights content for one period.
class InsightsReport extends Equatable {
  const InsightsReport({
    required this.period,
    required this.birthChart,
    required this.astrology,
    required this.numerology,
  });

  final InsightsPeriod period;
  final BirthChart birthChart;
  final AstrologyInsight astrology;
  final NumerologyInsight numerology;

  @override
  List<Object?> get props => [period, birthChart, astrology, numerology];
}
