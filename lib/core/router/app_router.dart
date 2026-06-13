import 'package:flutter/material.dart';
// import '../../features/fifa2026/presentation/screens/fifa2026_screen.dart';
import '../../features/leagues/presentation/screens/leagues_screen.dart';
import '../../features/news/presentation/screens/news_screen.dart';
import '../../features/settings/presentation/screens/settings_screen.dart';
import '../../features/fifa2026/presentation/screens/match_detail_screen.dart';

class AppRouter {
  AppRouter._();

  static const String home = '/';
  static const String matchDetail = '/match';
  static const String leagues = '/leagues';
  static const String news = '/news';
  static const String settings = '/settings';

  static Route<dynamic> onGenerateRoute(RouteSettings routeSettings) {
    switch (routeSettings.name) {
      case home:
        // return MaterialPageRoute(builder: (_) => const Fifa2026Screen());
      case matchDetail:
        final args = routeSettings.arguments as Map<String, dynamic>;
        return MaterialPageRoute(
          builder: (_) => MatchDetailScreen(
            fixtureId: args['fixtureId'] as int,
            homeTeam: args['homeTeam'] as String,
            awayTeam: args['awayTeam'] as String,
            leagueName: args['leagueName'] as String? ?? 'FIFA 2026',
          ),
        );
      case leagues:
        return MaterialPageRoute(builder: (_) => const LeaguesScreen());
      case news:
        return MaterialPageRoute(builder: (_) => const NewsScreen());
      case settings:
        return MaterialPageRoute(builder: (_) => const SettingsScreen());
      default:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(child: Text('Page not found')),
          ),
        );
    }
  }
}
