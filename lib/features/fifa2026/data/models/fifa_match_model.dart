import '../../domain/entities/fifa_match.dart';

class FifaMatchModel extends FifaMatch {
  const FifaMatchModel({
    required super.fixtureId,
    required super.group,
    required super.round,
    required super.homeTeam,
    required super.awayTeam,
    required super.homeLogo,
    required super.awayLogo,
    super.homeGoals,
    super.awayGoals,
    required super.status,
    super.elapsed,
    required super.date,
    super.venue,
    required super.isLive,
    required super.isFinished,
  });

  factory FifaMatchModel.fromApiSports(Map<String, dynamic> json) {
    final fixture = json['fixture'] as Map<String, dynamic>;
    final league = json['league'] as Map<String, dynamic>;
    final teams = json['teams'] as Map<String, dynamic>;
    final home = teams['home'] as Map<String, dynamic>;
    final away = teams['away'] as Map<String, dynamic>;
    final goals = json['goals'] as Map<String, dynamic>?;
    final status = fixture['status'] as Map<String, dynamic>;
    final statusShort = status['short'] as String? ?? 'TBD';

    return FifaMatchModel(
      fixtureId: fixture['id'] as int,
      group: league['round'] as String? ?? 'Group -',
      round: league['round'] as String? ?? 'Group Stage',
      homeTeam: home['name'] as String? ?? 'TBD',
      awayTeam: away['name'] as String? ?? 'TBD',
      homeLogo: home['logo'] as String? ?? '',
      awayLogo: away['logo'] as String? ?? '',
      homeGoals: goals?['home'] as int?,
      awayGoals: goals?['away'] as int?,
      status: statusShort,
      elapsed: status['elapsed'] as int?,
      date: DateTime.parse(fixture['date'] as String),
      venue: fixture['venue']?['name'] as String?,
      isLive: ['1H', 'HT', '2H', 'ET', 'P', 'LIVE'].contains(statusShort),
      isFinished: statusShort == 'FT' || statusShort == 'AET' || statusShort == 'PEN',
    );
  }

  Map<String, dynamic> toJson() => {
        'fixtureId': fixtureId,
        'group': group,
        'round': round,
        'homeTeam': homeTeam,
        'awayTeam': awayTeam,
        'homeLogo': homeLogo,
        'awayLogo': awayLogo,
        'homeGoals': homeGoals,
        'awayGoals': awayGoals,
        'status': status,
        'elapsed': elapsed,
        'date': date.toIso8601String(),
        'venue': venue,
        'isLive': isLive,
        'isFinished': isFinished,
      };

  factory FifaMatchModel.fromJson(Map<String, dynamic> json) => FifaMatchModel(
        fixtureId: json['fixtureId'] as int,
        group: json['group'] as String,
        round: json['round'] as String,
        homeTeam: json['homeTeam'] as String,
        awayTeam: json['awayTeam'] as String,
        homeLogo: json['homeLogo'] as String,
        awayLogo: json['awayLogo'] as String,
        homeGoals: json['homeGoals'] as int?,
        awayGoals: json['awayGoals'] as int?,
        status: json['status'] as String,
        elapsed: json['elapsed'] as int?,
        date: DateTime.parse(json['date'] as String),
        venue: json['venue'] as String?,
        isLive: json['isLive'] as bool,
        isFinished: json['isFinished'] as bool,
      );
}
