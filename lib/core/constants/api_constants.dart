class ApiConstants {
  ApiConstants._();

  static const String footballDataBaseUrl = 'https://api.football-data.org/v4';
  static const String apiSportsBaseUrl = 'https://v3.football.api-sports.io';
  static const String allSportsBaseUrl = 'https://apiv2.allsportsapi.com';

  static const String footballDataToken = '328217ddff1840bcac2ec87b7f49fbe4';
  static const String apiSportsKey = '900128a0c8b5cd075d68aa72fb4a28c4';
  static const String allSportsKey = '7b4623e182f0176775f0d4dbc413b044df2fabe69a8bff0fb2294d980b7ac13e';

  static const int cacheDurationMinutes = 5;
  static const int longCacheDurationHours = 24;

  static const int fifaWorldCupLeagueId = 1;
  static const int fifaWorldCupSeason = 2026;

  static const Map<String, int> featuredLeagues = {
    'Premier League': 39,
    'La Liga': 140,
    'Serie A': 135,
    'Bundesliga': 78,
    'Ligue 1': 61,
    'Champions League': 2,
    'Europa League': 3,
    'Saudi Pro League': 307,
    'MLS': 253,
  };

  static const List<String> newsRssFeeds = [
    'https://www.bbc.co.uk/sport/football/rss.xml',
    'https://www.espn.com/espn/rss/soccer/news',
    'https://feeds.skysports.com/feeds/11095/news.xml',
  ];
}
