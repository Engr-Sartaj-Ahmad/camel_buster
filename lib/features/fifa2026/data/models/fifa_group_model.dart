import '../../domain/entities/fifa_group.dart';

class FifaGroupModel extends FifaGroup {
  const FifaGroupModel({
    required super.letter,
    required super.teams,
  });

  factory FifaGroupModel.fromApiSports(Map<String, dynamic> json) {
    final group = json['league']['standings'] as List<dynamic>?;
    if (group == null || group.isEmpty) {
      return const FifaGroupModel(letter: '-', teams: []);
    }

    final table = group.first as List<dynamic>;
    final teams = table.map((t) => GroupTeamModel.fromApiSports(t as Map<String, dynamic>)).toList();

    return FifaGroupModel(
      letter: json['league']['round']?.toString().replaceAll('Group ', '') ?? '-',
      teams: teams,
    );
  }

  Map<String, dynamic> toJson() => {
        'letter': letter,
        'teams': teams.map((t) => (t as GroupTeamModel).toJson()).toList(),
      };

  factory FifaGroupModel.fromJson(Map<String, dynamic> json) => FifaGroupModel(
        letter: json['letter'] as String,
        teams: (json['teams'] as List<dynamic>)
            .map((t) => GroupTeamModel.fromJson(t as Map<String, dynamic>))
            .toList(),
      );
}

class GroupTeamModel extends GroupTeam {
  const GroupTeamModel({
    required super.position,
    required super.teamId,
    required super.name,
    required super.logo,
    required super.played,
    required super.won,
    required super.draw,
    required super.lost,
    required super.goalsFor,
    required super.goalsAgainst,
    required super.points,
    super.rank,
  });

  factory GroupTeamModel.fromApiSports(Map<String, dynamic> json) {
    final team = json['team'] as Map<String, dynamic>;
    final all = json['all'] as Map<String, dynamic>;
    final goals = all['goals'] as Map<String, dynamic>;

    return GroupTeamModel(
      position: json['rank'] as int,
      teamId: team['id'] as int,
      name: team['name'] as String? ?? 'Unknown',
      logo: team['logo'] as String? ?? '',
      played: all['played'] as int? ?? 0,
      won: all['win'] as int? ?? 0,
      draw: all['draw'] as int? ?? 0,
      lost: all['lose'] as int? ?? 0,
      goalsFor: goals['for'] as int? ?? 0,
      goalsAgainst: goals['against'] as int? ?? 0,
      points: json['points'] as int? ?? 0,
      rank: json['rank'] as int?,
    );
  }

  Map<String, dynamic> toJson() => {
        'position': position,
        'teamId': teamId,
        'name': name,
        'logo': logo,
        'played': played,
        'won': won,
        'draw': draw,
        'lost': lost,
        'goalsFor': goalsFor,
        'goalsAgainst': goalsAgainst,
        'points': points,
        'rank': rank,
      };

  factory GroupTeamModel.fromJson(Map<String, dynamic> json) => GroupTeamModel(
        position: json['position'] as int,
        teamId: json['teamId'] as int,
        name: json['name'] as String,
        logo: json['logo'] as String,
        played: json['played'] as int,
        won: json['won'] as int,
        draw: json['draw'] as int,
        lost: json['lost'] as int,
        goalsFor: json['goalsFor'] as int,
        goalsAgainst: json['goalsAgainst'] as int,
        points: json['points'] as int,
        rank: json['rank'] as int?,
      );
}
