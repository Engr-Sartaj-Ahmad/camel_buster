import 'package:equatable/equatable.dart';

class FifaPlayer extends Equatable {
  final int id;
  final String name;
  final String? photo;
  final String team;
  final String teamLogo;
  final int goals;
  final int? assists;
  final int? matches;
  final int? minutes;
  final int? penalties;

  const FifaPlayer({
    required this.id,
    required this.name,
    this.photo,
    required this.team,
    required this.teamLogo,
    required this.goals,
    this.assists,
    this.matches,
    this.minutes,
    this.penalties,
  });

  @override
  List<Object?> get props => [id, name, goals, assists];
}
