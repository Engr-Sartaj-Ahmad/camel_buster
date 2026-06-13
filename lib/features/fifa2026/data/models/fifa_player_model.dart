import '../../domain/entities/fifa_player.dart';

class FifaPlayerModel extends FifaPlayer {
  const FifaPlayerModel({
    required super.id,
    required super.name,
    super.photo,
    required super.team,
    required super.teamLogo,
    required super.goals,
    super.assists,
    super.matches,
    super.minutes,
    super.penalties,
  });

  factory FifaPlayerModel.fromApiSports(Map<String, dynamic> json) {
    final player = json['player'] as Map<String, dynamic>;
    final statistics = (json['statistics'] as List<dynamic>?)?.firstOrNull as Map<String, dynamic>?;
    final team = statistics?['team'] as Map<String, dynamic>?;
    final goals = statistics?['goals'] as Map<String, dynamic>?;

    return FifaPlayerModel(
      id: player['id'] as int,
      name: player['name'] as String? ?? 'Unknown',
      photo: player['photo'] as String?,
      team: team?['name'] as String? ?? 'Unknown',
      teamLogo: team?['logo'] as String? ?? '',
      goals: goals?['total'] as int? ?? 0,
      assists: goals?['assists'] as int?,
      matches: statistics?['games']?['appearences'] as int?,
      minutes: statistics?['games']?['minutes'] as int?,
      penalties: goals?['penalty']?['scored'] as int?,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'photo': photo,
        'team': team,
        'teamLogo': teamLogo,
        'goals': goals,
        'assists': assists,
        'matches': matches,
        'minutes': minutes,
        'penalties': penalties,
      };

  factory FifaPlayerModel.fromJson(Map<String, dynamic> json) => FifaPlayerModel(
        id: json['id'] as int,
        name: json['name'] as String,
        photo: json['photo'] as String?,
        team: json['team'] as String,
        teamLogo: json['teamLogo'] as String,
        goals: json['goals'] as int,
        assists: json['assists'] as int?,
        matches: json['matches'] as int?,
        minutes: json['minutes'] as int?,
        penalties: json['penalties'] as int?,
      );
}
