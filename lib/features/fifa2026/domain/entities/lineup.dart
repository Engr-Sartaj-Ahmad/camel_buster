import 'package:equatable/equatable.dart';

class Lineup extends Equatable {
  final String team;
  final String formation;
  final List<PlayerPosition> startingXI;
  final List<PlayerPosition> substitutes;
  final String? coach;

  const Lineup({
    required this.team,
    required this.formation,
    required this.startingXI,
    required this.substitutes,
    this.coach,
  });

  @override
  List<Object?> get props => [team, formation, startingXI, substitutes];
}

class PlayerPosition extends Equatable {
  final int id;
  final String name;
  final String? photo;
  final String position;
  final int? number;

  const PlayerPosition({
    required this.id,
    required this.name,
    this.photo,
    required this.position,
    this.number,
  });

  @override
  List<Object?> get props => [id, name, position, number];
}
