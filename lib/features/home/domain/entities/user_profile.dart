import 'package:equatable/equatable.dart';

/// Basic profile information shown in the Home header.
class UserProfile extends Equatable {
  const UserProfile({
    required this.name,
    required this.birthDate,
    required this.zodiacSign,
    required this.element,
    required this.modality,
    required this.rulingPlanet,
  });

  final String name;
  final DateTime birthDate;
  final String zodiacSign;
  final String element;
  final String modality;
  final String rulingPlanet;

  /// `Air • Mutable • Mercury`
  List<String> get traits => [element, modality, rulingPlanet];

  @override
  List<Object?> get props => [
    name,
    birthDate,
    zodiacSign,
    element,
    modality,
    rulingPlanet,
  ];
}
