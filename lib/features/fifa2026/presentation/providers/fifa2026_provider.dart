import 'dart:async';
import 'package:flutter/foundation.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/utils/debug_print.dart';
import '../../domain/entities/fifa_match.dart';
import '../../domain/entities/fifa_group.dart';
import '../../domain/entities/knockout_match.dart';
import '../../domain/entities/fifa_player.dart';
import '../../domain/usecases/get_fifa_matches.dart';
import '../../domain/usecases/get_fifa_groups.dart';
import '../../domain/usecases/get_fifa_knockouts.dart';
import '../../domain/usecases/get_fifa_top_scorers.dart';
import '../../domain/usecases/get_fifa_top_assists.dart';

class Fifa2026Provider extends ChangeNotifier {
  final GetFifaMatches getMatches;
  final GetFifaGroups getGroups;
  final GetFifaKnockouts getKnockouts;
  final GetFifaTopScorers getTopScorers;
  final GetFifaTopAssists getTopAssists;

  Fifa2026Provider({
    required this.getMatches,
    required this.getGroups,
    required this.getKnockouts,
    required this.getTopScorers,
    required this.getTopAssists,
  });

  List<FifaMatch> _matches = [];
  List<FifaMatch> get matches => _matches;

  List<FifaGroup> _groups = [];
  List<FifaGroup> get groups => _groups;

  List<KnockoutMatch> _knockouts = [];
  List<KnockoutMatch> get knockouts => _knockouts;

  List<FifaPlayer> _topScorers = [];
  List<FifaPlayer> get topScorers => _topScorers;

  List<FifaPlayer> _topAssists = [];
  List<FifaPlayer> get topAssists => _topAssists;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _error;
  String? get error => _error;

  int _selectedTab = 0;
  int get selectedTab => _selectedTab;

  Timer? _refreshTimer;

  Future<void> loadAllData() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    DebugPrint.state('Fifa2026Provider', 'loadAllData started');

    await Future.wait([
      _loadMatches(),
      _loadGroups(),
      _loadKnockouts(),
      _loadTopScorers(),
      _loadTopAssists(),
    ]);

    _startAutoRefresh();
    _isLoading = false;
    notifyListeners();
    DebugPrint.state('Fifa2026Provider', 'loadAllData complete', value: 'Matches: ${_matches.length}');
  }

  Future<void> refresh() async {
    DebugPrint.state('Fifa2026Provider', 'refresh');
    await loadAllData();
  }

  Future<void> _loadMatches() async {
    final result = await getMatches();
    result.fold(
      (failure) => _error = _mapFailure(failure),
      (matches) => _matches = matches,
    );
  }

  Future<void> _loadGroups() async {
    final result = await getGroups();
    result.fold(
      (failure) => _error ??= _mapFailure(failure),
      (groups) => _groups = groups,
    );
  }

  Future<void> _loadKnockouts() async {
    final result = await getKnockouts();
    result.fold(
      (failure) => _error ??= _mapFailure(failure),
      (knockouts) => _knockouts = knockouts,
    );
  }

  Future<void> _loadTopScorers() async {
    final result = await getTopScorers();
    result.fold(
      (failure) => _error ??= _mapFailure(failure),
      (players) => _topScorers = players,
    );
  }

  Future<void> _loadTopAssists() async {
    final result = await getTopAssists();
    result.fold(
      (failure) => _error ??= _mapFailure(failure),
      (players) => _topAssists = players,
    );
  }

  void _startAutoRefresh() {
    _refreshTimer?.cancel();
    final hasLive = _matches.any((m) => m.isLive);
    if (hasLive) {
      _refreshTimer = Timer.periodic(const Duration(seconds: 30), (_) {
        _refreshLiveData();
      });
      DebugPrint.log('Auto-refresh started (30s)', tag: 'FIFA2026');
    }
  }

  Future<void> _refreshLiveData() async {
    final result = await getMatches();
    result.fold((_) {}, (matches) {
      _matches = matches;
      notifyListeners();
    });
  }

  void setTab(int index) {
    _selectedTab = index;
    notifyListeners();
  }

  List<FifaMatch> getMatchesByGroup(String group) {
    return _matches.where((m) => m.group.contains(group)).toList();
  }

  List<FifaMatch> getLiveMatches() {
    return _matches.where((m) => m.isLive).toList();
  }

  List<FifaMatch> getUpcomingMatches() {
    return _matches
        .where((m) => !m.isLive && !m.isFinished && m.date.isAfter(DateTime.now()))
        .toList()
      ..sort((a, b) => a.date.compareTo(b.date));
  }

  List<FifaMatch> getFinishedMatches() {
    return _matches.where((m) => m.isFinished).toList()
      ..sort((a, b) => b.date.compareTo(a.date));
  }

  FifaMatch? getNextMatch() {
    final upcoming = getUpcomingMatches();
    return upcoming.isNotEmpty ? upcoming.first : null;
  }

  String _mapFailure(Failure failure) {
    if (failure is NetworkFailure) return 'No internet connection';
    if (failure is ApiQuotaFailure) return 'API limit reached. Using cached data.';
    return failure.message;
  }

  @override
  void dispose() {
    _refreshTimer?.cancel();
    super.dispose();
  }
}
