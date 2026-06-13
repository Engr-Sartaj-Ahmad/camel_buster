import 'package:equatable/equatable.dart';

class KnockoutMatch extends Equatable {
  final int fixtureId;
  final String round;
  final String? homeTeam;
  final String? awayTeam;
  final String? homeLogo;
  final String? awayLogo;
  final int? homeGoals;
  final int? awayGoals;
  final String? winner;
  final DateTime? date;
  final bool isFinished;
  final bool isLive;
  final int? elapsed;

  const KnockoutMatch({
    required this.fixtureId,
    required this.round,
    this.homeTeam,
    this.awayTeam,
    this.homeLogo,
    this.awayLogo,
    this.homeGoals,
    this.awayGoals,
    this.winner,
    this.date,
    required this.isFinished,
    this.isLive = false,
    this.elapsed,
  });

  @override
  List<Object?> get props => [fixtureId, round, winner];
}
