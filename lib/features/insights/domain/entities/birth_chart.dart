import 'package:equatable/equatable.dart';

import 'chart_placement.dart';

/// The user's core placements shown on the chart wheel.
class BirthChart extends Equatable {
  const BirthChart({
    required this.name,
    required this.birthDate,
    required this.sunSign,
    required this.moonSign,
    required this.risingSign,
    required this.placements,
  });

  final String name;
  final DateTime birthDate;
  final String sunSign;
  final String moonSign;
  final String risingSign;

  /// Placements shown as badges around the wheel, in display order.
  final List<ChartPlacement> placements;

  @override
  List<Object?> get props => [
    name,
    birthDate,
    sunSign,
    moonSign,
    risingSign,
    placements,
  ];
}
