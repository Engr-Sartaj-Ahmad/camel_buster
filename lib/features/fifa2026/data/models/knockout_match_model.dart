import '../../domain/entities/knockout_match.dart';

class KnockoutMatchModel extends KnockoutMatch {
  const KnockoutMatchModel({
    required super.fixtureId,
    required super.round,
    super.homeTeam,
    super.awayTeam,
    super.homeLogo,
    super.awayLogo,
    super.homeGoals,
    super.awayGoals,
    super.winner,
    super.date,
    required super.isFinished,
    super.isLive,
    super.elapsed,
  });

  factory KnockoutMatchModel.fromApiSports(Map<String, dynamic> json) {
    final fixture = json['fixture'] as Map<String, dynamic>;
    final league = json['league'] as Map<String, dynamic>;
    final teams = json['teams'] as Map<String, dynamic>?;
    final home = teams?['home'] as Map<String, dynamic>?;
    final away = teams?['away'] as Map<String, dynamic>?;
    final goals = json['goals'] as Map<String, dynamic>?;
    final status = fixture['status'] as Map<String, dynamic>;
    final statusShort = status['short'] as String? ?? 'TBD';

    final homeGoals = goals?['home'] as int?;
    final awayGoals = goals?['away'] as int?;
    String? winner;
    if (homeGoals != null && awayGoals != null) {
      final homeTeamName = home?['name'] as String?;
      final awayTeamName = away?['name'] as String?;
      winner = homeGoals > awayGoals ? homeTeamName : awayTeamName;
    }

    return KnockoutMatchModel(
      fixtureId: fixture['id'] as int,
      round: league['round'] as String? ?? 'Knockout',
      homeTeam: home?['name'] as String?,
      awayTeam: away?['name'] as String?,
      homeLogo: home?['logo'] as String?,
      awayLogo: away?['logo'] as String?,
      homeGoals: homeGoals,
      awayGoals: awayGoals,
      winner: winner,
      date: fixture['date'] != null ? DateTime.parse(fixture['date'] as String) : null,
      isFinished: statusShort == 'FT' || statusShort == 'AET' || statusShort == 'PEN',
      isLive: ['1H', 'HT', '2H', 'ET', 'P'].contains(statusShort),
      elapsed: status['elapsed'] as int?,
    );
  }

  Map<String, dynamic> toJson() => {
        'fixtureId': fixtureId,
        'round': round,
        'homeTeam': homeTeam,
        'awayTeam': awayTeam,
        'homeLogo': homeLogo,
        'awayLogo': awayLogo,
        'homeGoals': homeGoals,
        'awayGoals': awayGoals,
        'winner': winner,
        'date': date?.toIso8601String(),
        'isFinished': isFinished,
        'isLive': isLive,
        'elapsed': elapsed,
      };

  factory KnockoutMatchModel.fromJson(Map<String, dynamic> json) => KnockoutMatchModel(
        fixtureId: json['fixtureId'] as int,
        round: json['round'] as String,
        homeTeam: json['homeTeam'] as String?,
        awayTeam: json['awayTeam'] as String?,
        homeLogo: json['homeLogo'] as String?,
        awayLogo: json['awayLogo'] as String?,
        homeGoals: json['homeGoals'] as int?,
        awayGoals: json['awayGoals'] as int?,
        winner: json['winner'] as String?,
        date: json['date'] != null ? DateTime.parse(json['date'] as String) : null,
        isFinished: json['isFinished'] as bool,
        isLive: json['isLive'] as bool? ?? false,
        elapsed: json['elapsed'] as int?,
      );
}
