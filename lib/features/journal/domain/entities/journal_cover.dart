import 'package:equatable/equatable.dart';

/// Personalisation shown on the journal cover.
class JournalCover extends Equatable {
  const JournalCover({required this.title, required this.signName});

  final String title;
  final String signName;

  @override
  List<Object?> get props => [title, signName];
}
