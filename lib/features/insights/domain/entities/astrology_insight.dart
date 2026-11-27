import 'package:equatable/equatable.dart';

class LuckyColour extends Equatable {
  const LuckyColour({required this.name, required this.argb});

  final String name;

  /// Colour as a 32-bit ARGB value so the domain stays framework-free.
  final int argb;

  @override
  List<Object?> get props => [name, argb];
}

class AstrologyInsight extends Equatable {
  const AstrologyInsight({
    required this.focus,
    required this.horoscope,
    required this.favourableDirection,
    required this.luckyColour,
    required this.funFact,
  });

  final String focus;
  final String horoscope;
  final String favourableDirection;
  final LuckyColour luckyColour;
  final String funFact;

  @override
  List<Object?> get props => [
    focus,
    horoscope,
    favourableDirection,
    luckyColour,
    funFact,
  ];
}
