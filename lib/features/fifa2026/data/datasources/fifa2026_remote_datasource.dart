import '../../../../core/constants/api_constants.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/network/api_client.dart';
import '../../../../core/utils/debug_print.dart';
import '../models/fifa_match_model.dart';
import '../models/fifa_group_model.dart';
import '../models/knockout_match_model.dart';
import '../models/fifa_player_model.dart';

abstract class Fifa2026RemoteDataSource {
  Future<List<FifaMatchModel>> getMatches();
  Future<List<FifaGroupModel>> getGroups();
  Future<List<KnockoutMatchModel>> getKnockouts();
  Future<List<FifaPlayerModel>> getTopScorers();
  Future<List<FifaPlayerModel>> getTopAssists();
}

class Fifa2026RemoteDataSourceImpl implements Fifa2026RemoteDataSource {
  final ApiClient _client;

  Fifa2026RemoteDataSourceImpl(this._client);

  @override
  Future<List<FifaMatchModel>> getMatches() async {
    DebugPrint.log('Fetching FIFA 2026 matches', tag: 'FIFA2026');
    try {
      final response = await _client.getApiSports('/fixtures', query: {
        'league': ApiConstants.fifaWorldCupLeagueId.toString(),
        'season': ApiConstants.fifaWorldCupSeason.toString(),
      });
      final data = response.data['response'] as List<dynamic>;
      DebugPrint.log('Found ${data.length} matches', tag: 'FIFA2026');
      return data.map((e) => FifaMatchModel.fromApiSports(e as Map<String, dynamic>)).toList();
    } on ApiQuotaExceededException {
      DebugPrint.log('API-Sports quota exceeded, trying AllSports', tag: 'FIFA2026');
      try {
        final response = await _client.getAllSports('/football/', query: {
          'met': 'Fixtures',
          'leagueId': ApiConstants.fifaWorldCupLeagueId.toString(),
          'from': '2026-06-11',
          'to': '2026-07-19',
        });
        final data = response.data['result'] as List<dynamic>?;
        return data?.map((e) => FifaMatchModel.fromApiSports(e as Map<String, dynamic>)).toList() ?? [];
      } catch (e) {
        DebugPrint.error('AllSports fallback failed', error: e);
        return [];
      }
    }
  }

  @override
  Future<List<FifaGroupModel>> getGroups() async {
    DebugPrint.log('Fetching FIFA 2026 groups', tag: 'FIFA2026');
    try {
      final response = await _client.getApiSports('/standings', query: {
        'league': ApiConstants.fifaWorldCupLeagueId.toString(),
        'season': ApiConstants.fifaWorldCupSeason.toString(),
      });
      final data = response.data['response'] as List<dynamic>;
      DebugPrint.log('Found ${data.length} groups', tag: 'FIFA2026');
      return data.map((e) => FifaGroupModel.fromApiSports(e as Map<String, dynamic>)).toList();
    } on ApiQuotaExceededException {
      return [];
    }
  }

  @override
  Future<List<KnockoutMatchModel>> getKnockouts() async {
    DebugPrint.log('Fetching FIFA 2026 knockouts', tag: 'FIFA2026');
    try {
      final response = await _client.getApiSports('/fixtures', query: {
        'league': ApiConstants.fifaWorldCupLeagueId.toString(),
        'season': ApiConstants.fifaWorldCupSeason.toString(),
        'type': 'cup',
      });
      final data = response.data['response'] as List<dynamic>;
      final knockouts = data
          .where((f) {
            final round = (f['league']?['round'] as String? ?? '').toLowerCase();
            return round.contains('round of 16') ||
                round.contains('quarter') ||
                round.contains('semi') ||
                round.contains('final');
          })
          .map((e) => KnockoutMatchModel.fromApiSports(e as Map<String, dynamic>))
          .toList();
      DebugPrint.log('Found ${knockouts.length} knockout matches', tag: 'FIFA2026');
      return knockouts;
    } on ApiQuotaExceededException {
      return [];
    }
  }

  @override
  Future<List<FifaPlayerModel>> getTopScorers() async {
    DebugPrint.log('Fetching top scorers', tag: 'FIFA2026');
    try {
      final response = await _client.getApiSports('/players/topscorers', query: {
        'league': ApiConstants.fifaWorldCupLeagueId.toString(),
        'season': ApiConstants.fifaWorldCupSeason.toString(),
      });
      final data = response.data['response'] as List<dynamic>;
      DebugPrint.log('Found ${data.length} top scorers', tag: 'FIFA2026');
      return data.map((e) => FifaPlayerModel.fromApiSports(e as Map<String, dynamic>)).toList();
    } on ApiQuotaExceededException {
      return [];
    }
  }

  @override
  Future<List<FifaPlayerModel>> getTopAssists() async {
    DebugPrint.log('Fetching top assists', tag: 'FIFA2026');
    try {
      final response = await _client.getApiSports('/players/topassists', query: {
        'league': ApiConstants.fifaWorldCupLeagueId.toString(),
        'season': ApiConstants.fifaWorldCupSeason.toString(),
      });
      final data = response.data['response'] as List<dynamic>;
      DebugPrint.log('Found ${data.length} top assists', tag: 'FIFA2026');
      return data.map((e) => FifaPlayerModel.fromApiSports(e as Map<String, dynamic>)).toList();
    } on ApiQuotaExceededException {
      return [];
    }
  }
}
