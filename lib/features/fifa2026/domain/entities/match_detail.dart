import 'package:equatable/equatable.dart';

class MatchDetail extends Equatable {
  final int fixtureId;
  final int leagueId;
  final String leagueName;
  final String leagueLogo;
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
  final String? referee;
  final bool isLive;
  final String? round;

  const MatchDetail({
    required this.fixtureId,
    required this.leagueId,
    required this.leagueName,
    required this.leagueLogo,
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
    this.referee,
    required this.isLive,
    this.round,
  });

  @override
  List<Object?> get props => [fixtureId, homeGoals, awayGoals, status, elapsed];
}
