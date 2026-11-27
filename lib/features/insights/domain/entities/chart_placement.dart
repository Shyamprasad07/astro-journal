import 'package:equatable/equatable.dart';

/// A sign the user has a placement in, and the body or point placed there
/// (`Cancer` / `Sun`, `Taurus` / `Mercury`, …).
class ChartPlacement extends Equatable {
  const ChartPlacement({required this.sign, required this.body});

  final String sign;
  final String body;

  @override
  List<Object?> get props => [sign, body];
}
