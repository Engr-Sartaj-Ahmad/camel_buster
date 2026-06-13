import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'core/constants/app_theme.dart';
import 'core/network/api_client.dart';
import 'core/network/network_info.dart';
import 'core/router/app_router.dart';
import 'shared/services/cache_service.dart';
import 'shared/services/connectivity_service.dart';
import 'shared/services/notification_service.dart';

import 'features/fifa2026/data/datasources/fifa2026_remote_datasource.dart';
import 'features/fifa2026/data/repositories/fifa2026_repository_impl.dart';
import 'features/fifa2026/domain/usecases/get_fifa_matches.dart';
import 'features/fifa2026/domain/usecases/get_fifa_groups.dart';
import 'features/fifa2026/domain/usecases/get_fifa_knockouts.dart';
import 'features/fifa2026/domain/usecases/get_fifa_top_scorers.dart';
import 'features/fifa2026/domain/usecases/get_fifa_top_assists.dart';
import 'features/fifa2026/presentation/providers/fifa2026_provider.dart';
import 'features/fifa2026/presentation/providers/match_detail_provider.dart';

import 'features/leagues/presentation/providers/leagues_provider.dart';
import 'features/news/presentation/providers/news_provider.dart';
import 'features/settings/presentation/providers/settings_provider.dart';

class CamelBusterApp extends StatefulWidget {
  const CamelBusterApp({super.key});

  @override
  State<CamelBusterApp> createState() => _CamelBusterAppState();
}

class _CamelBusterAppState extends State<CamelBusterApp> {
  late final ApiClient _apiClient;
  late final NetworkInfo _networkInfo;
  late final CacheService _cacheService;
  late final ConnectivityService _connectivityService;
  late final NotificationService _notificationService;
  bool _servicesReady = false;

  @override
  void initState() {
    super.initState();
    _initServices();
  }

  Future<void> _initServices() async {
    _apiClient = ApiClient();
    _networkInfo = NetworkInfo(Connectivity());
    _cacheService = CacheService();
    await _cacheService.init();
    _connectivityService = ConnectivityService(Connectivity());
    _connectivityService.startListening();
    _notificationService = NotificationService();
    await _notificationService.init();

    if (mounted) {
      setState(() => _servicesReady = true);
    }
  }

  @override
  void dispose() {
    _connectivityService.dispose();
    _cacheService.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!_servicesReady) {
      return MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Container(
          color: const Color(0xFF0F0F0F),
          child: const Center(
            child: CircularProgressIndicator(color: Color(0xFF1DB954)),
          ),
        ),
      );
    }

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => Fifa2026Provider(
            getMatches: GetFifaMatches(
              Fifa2026RepositoryImpl(
                remote: Fifa2026RemoteDataSourceImpl(_apiClient),
                networkInfo: _networkInfo,
                cache: _cacheService,
              ),
            ),
            getGroups: GetFifaGroups(
              Fifa2026RepositoryImpl(
                remote: Fifa2026RemoteDataSourceImpl(_apiClient),
                networkInfo: _networkInfo,
                cache: _cacheService,
              ),
            ),
            getKnockouts: GetFifaKnockouts(
              Fifa2026RepositoryImpl(
                remote: Fifa2026RemoteDataSourceImpl(_apiClient),
                networkInfo: _networkInfo,
                cache: _cacheService,
              ),
            ),
            getTopScorers: GetFifaTopScorers(
              Fifa2026RepositoryImpl(
                remote: Fifa2026RemoteDataSourceImpl(_apiClient),
                networkInfo: _networkInfo,
                cache: _cacheService,
              ),
            ),
            getTopAssists: GetFifaTopAssists(
              Fifa2026RepositoryImpl(
                remote: Fifa2026RemoteDataSourceImpl(_apiClient),
                networkInfo: _networkInfo,
                cache: _cacheService,
              ),
            ),
          ),
        ),
        ChangeNotifierProvider(create: (_) => MatchDetailProvider()),
        ChangeNotifierProvider(create: (_) => LeaguesProvider()),
        ChangeNotifierProvider(create: (_) => NewsProvider()),
        ChangeNotifierProvider(create: (_) => SettingsProvider()),
      ],
      child: Consumer<SettingsProvider>(
        builder: (context, settings, _) {
          return MaterialApp(
            title: 'Camel Buster',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.darkTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: settings.themeMode,
            initialRoute: AppRouter.home,
            onGenerateRoute: AppRouter.onGenerateRoute,
          );
        },
      ),
    );
  }
}
