import '../../domain/entities/astrology_insight.dart';
import '../../domain/entities/birth_chart.dart';
import '../../domain/entities/chart_placement.dart';
import '../../domain/entities/insights_period.dart';
import '../../domain/entities/insights_report.dart';
import '../../domain/entities/numerology_insight.dart';

/// Maps the mock Insights payload onto domain entities.
class InsightsReportModel {
  const InsightsReportModel(this._json);

  final Map<String, dynamic> _json;

  InsightsReport toEntity() {
    final chart = _json['birthChart'] as Map<String, dynamic>;
    final astrology = _json['astrology'] as Map<String, dynamic>;
    final colour = astrology['luckyColour'] as Map<String, dynamic>;
    final numerology = _json['numerology'] as Map<String, dynamic>;

    return InsightsReport(
      period: InsightsPeriod.values.byName(_json['period'] as String),
      birthChart: BirthChart(
        name: chart['name'] as String,
        birthDate: DateTime.parse(chart['birthDate'] as String),
        sunSign: chart['sunSign'] as String,
        moonSign: chart['moonSign'] as String,
        risingSign: chart['risingSign'] as String,
        placements: [
          for (final placement in chart['placements'] as List<dynamic>)
            ChartPlacement(
              sign: (placement as Map<String, dynamic>)['sign'] as String,
              body: placement['body'] as String,
            ),
        ],
      ),
      astrology: AstrologyInsight(
        focus: astrology['focus'] as String,
        horoscope: astrology['horoscope'] as String,
        favourableDirection: astrology['favourableDirection'] as String,
        luckyColour: LuckyColour(
          name: colour['name'] as String,
          argb: colour['argb'] as int,
        ),
        funFact: astrology['funFact'] as String,
      ),
      numerology: NumerologyInsight(
        luckyNumber: numerology['luckyNumber'] as int,
        guidance: numerology['guidance'] as String,
        destinyNumber: numerology['destinyNumber'] as int,
        destinyTitle: numerology['destinyTitle'] as String,
      ),
    );
  }
}
