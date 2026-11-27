import 'package:equatable/equatable.dart';

class NumerologyReading extends Equatable {
  const NumerologyReading({
    required this.luckyNumber,
    required this.guidance,
    required this.isRevealed,
  });

  final int luckyNumber;
  final String guidance;

  /// First-time users see the number only after exploring Insights.
  final bool isRevealed;

  @override
  List<Object?> get props => [luckyNumber, guidance, isRevealed];
}
