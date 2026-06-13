import 'package:flutter/foundation.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/utils/debug_print.dart';
import '../../domain/entities/news_article.dart';

class NewsProvider extends ChangeNotifier {
  List<NewsArticle> _articles = [];
  List<NewsArticle> get articles => _articles;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _error;
  String? get error => _error;

  Future<void> loadNews() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    DebugPrint.state('NewsProvider', 'loadNews');

    // Mock data for now
    await Future.delayed(const Duration(milliseconds: 500));
    _articles = [
      NewsArticle(
        title: 'FIFA 2026: Stadium Preparations Complete',
        description: 'All 16 stadiums across USA, Canada, and Mexico are ready for the biggest World Cup ever.',
        link: 'https://www.fifa.com',
        pubDate: DateTime.now().subtract(const Duration(hours: 2)),
        source: 'FIFA.com',
      ),
      NewsArticle(
        title: 'Messi Confirms Final World Cup Appearance',
        description: 'Lionel Messi has announced that FIFA 2026 will be his last World Cup tournament.',
        link: 'https://www.espn.com',
        pubDate: DateTime.now().subtract(const Duration(hours: 5)),
        source: 'ESPN',
      ),
      NewsArticle(
        title: 'Premier League: Title Race Heats Up',
        description: 'The battle for the Premier League title is going down to the wire with just 3 games remaining.',
        link: 'https://www.bbc.co.uk/sport',
        pubDate: DateTime.now().subtract(const Duration(hours: 8)),
        source: 'BBC Sport',
      ),
    ];

    _isLoading = false;
    notifyListeners();
    DebugPrint.state('NewsProvider', 'loadNews complete', value: '${_articles.length} articles');
  }
}
