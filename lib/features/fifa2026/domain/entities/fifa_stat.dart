import 'package:equatable/equatable.dart';

class FifaStat extends Equatable {
  final String label;
  final int value;
  final String? team;
  final String? player;
  final Color? color;

  const FifaStat({
    required this.label,
    required this.value,
    this.team,
    this.player,
    this.color,
  });

  @override
  List<Object?> get props => [label, value];
}

class Color {
  final int value;
  const Color(this.value);
}
