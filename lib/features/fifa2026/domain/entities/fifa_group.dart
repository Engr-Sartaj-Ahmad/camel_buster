import 'package:equatable/equatable.dart';

class FifaGroup extends Equatable {
  final String letter;
  final List<GroupTeam> teams;

  const FifaGroup({
    required this.letter,
    required this.teams,
  });

  @override
  List<Object?> get props => [letter, teams];
}

class GroupTeam extends Equatable {
  final int position;
  final int teamId;
  final String name;
  final String logo;
  final int played;
  final int won;
  final int draw;
  final int lost;
  final int goalsFor;
  final int goalsAgainst;
  final int points;
  final int? rank;

  const GroupTeam({
    required this.position,
    required this.teamId,
    required this.name,
    required this.logo,
    required this.played,
    required this.won,
    required this.draw,
    required this.lost,
    required this.goalsFor,
    required this.goalsAgainst,
    required this.points,
    this.rank,
  });

  int get goalDifference => goalsFor - goalsAgainst;

  @override
  List<Object?> get props => [position, teamId, points];
}
