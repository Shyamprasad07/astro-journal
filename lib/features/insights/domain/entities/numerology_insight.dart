import 'package:equatable/equatable.dart';

class NumerologyInsight extends Equatable {
  const NumerologyInsight({
    required this.luckyNumber,
    required this.guidance,
    required this.destinyNumber,
    required this.destinyTitle,
  });

  final int luckyNumber;
  final String guidance;
  final int destinyNumber;
  final String destinyTitle;

  @override
  List<Object?> get props => [
    luckyNumber,
    guidance,
    destinyNumber,
    destinyTitle,
  ];
}
