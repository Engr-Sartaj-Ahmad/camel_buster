import 'package:equatable/equatable.dart';

class FifaMatch extends Equatable {
  final int fixtureId;
  final String group;
  final String round;
  final String homeTeam;
  final String awayTeam;
  final String homeLogo;
  final String awayLogo;
  final int? homeGoals;
  final int? awayGoals;
  final String status;
  final int? elapsed;
  final DateTime date;
  final String? venue;
  final bool isLive;
  final bool isFinished;

  const FifaMatch({
    required this.fixtureId,
    required this.group,
    required this.round,
    required this.homeTeam,
    required this.awayTeam,
    required this.homeLogo,
    required this.awayLogo,
    this.homeGoals,
    this.awayGoals,
    required this.status,
    this.elapsed,
    required this.date,
    this.venue,
    required this.isLive,
    required this.isFinished,
  });

  @override
  List<Object?> get props => [fixtureId, homeGoals, awayGoals, status, elapsed];
}
