import 'dart:async';
import 'package:flutter/foundation.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/utils/debug_print.dart';
import '../../domain/entities/match_detail.dart';
import '../../domain/entities/lineup.dart';
import '../../domain/entities/match_event.dart';
import '../../domain/entities/match_statistic.dart';
import '../../domain/entities/stream_source.dart';

enum ViewMode { live, highlights }

class MatchDetailProvider extends ChangeNotifier {
  MatchDetail? _matchDetail;
  MatchDetail? get matchDetail => _matchDetail;

  List<Lineup> _lineups = [];
  List<Lineup> get lineups => _lineups;

  List<MatchEvent> _events = [];
  List<MatchEvent> get events => _events;

  List<MatchStatistic> _statistics = [];
  List<MatchStatistic> get statistics => _statistics;

  List<StreamSource> _streamSources = [];
  List<StreamSource> get streamSources => _streamSources;

  List<StreamSource> _highlightSources = [];
  List<StreamSource> get highlightSources => _highlightSources;

  StreamSource? _selectedStream;
  StreamSource? get selectedStream => _selectedStream;

  ViewMode _viewMode = ViewMode.live;
  ViewMode get viewMode => _viewMode;

  bool _isLoading = true;
  bool get isLoading => _isLoading;

  String? _error;
  String? get error => _error;

  Timer? _refreshTimer;

  Future<void> loadMatchDetail(int fixtureId) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    DebugPrint.state('MatchDetailProvider', 'loadMatchDetail', value: fixtureId);

    // Simulate API call - in real app, inject repository
    await Future.delayed(const Duration(milliseconds: 500));

    // Mock data for now - will be replaced with real API
    _matchDetail = MatchDetail(
      fixtureId: fixtureId,
      leagueId: 1,
      leagueName: 'FIFA World Cup 2026',
      leagueLogo: '',
      homeTeam: 'Argentina',
      awayTeam: 'Brazil',
      homeLogo: 'https://media.api-sports.io/football/teams/26.png',
      awayLogo: 'https://media.api-sports.io/football/teams/6.png',
      homeGoals: 2,
      awayGoals: 1,
      status: 'FT',
      elapsed: 90,
      date: DateTime.now().subtract(const Duration(hours: 2)),
      venue: 'MetLife Stadium',
      referee: 'Pierluigi Collina',
      isLive: false,
      round: 'Final',
    );

    _events = [
      MatchEvent(time: 23, team: 'Argentina', type: 'Goal', detail: 'Goal', player: 'Messi'),
      MatchEvent(time: 45, team: 'Brazil', type: 'Goal', detail: 'Goal', player: 'Neymar'),
      MatchEvent(time: 78, team: 'Argentina', type: 'Goal', detail: 'Goal', player: 'Alvarez'),
    ];

    _streamSources = [
      const StreamSource(
        id: 'stream1',
        name: 'Live Stream 1',
        url: 'https://example.com/stream',
        type: 'embed',
        quality: '1080p',
      ),
    ];

    _highlightSources = [
      const StreamSource(
        id: 'hl1',
        name: 'Match Highlights',
        url: 'https://youtube.com/watch',
        type: 'web',
        quality: '1080p',
      ),
    ];

    if (_streamSources.isNotEmpty) {
      _selectedStream = _streamSources.first;
    }

    _isLoading = false;
    notifyListeners();
    DebugPrint.state('MatchDetailProvider', 'loadMatchDetail complete');
  }

  void selectStream(StreamSource source) {
    _selectedStream = source;
    notifyListeners();
  }

  void switchViewMode(ViewMode mode) {
    _viewMode = mode;
    notifyListeners();
  }

  @override
  void dispose() {
    _refreshTimer?.cancel();
    super.dispose();
  }
}
