import 'package:dartz/dartz.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/network/network_info.dart';
import '../../../../core/utils/debug_print.dart';
import '../../../../shared/services/cache_service.dart';
import '../../domain/entities/fifa_match.dart';
import '../../domain/entities/fifa_group.dart';
import '../../domain/entities/knockout_match.dart';
import '../../domain/entities/fifa_player.dart';
import '../../domain/repositories/fifa2026_repository.dart';
import '../datasources/fifa2026_remote_datasource.dart';
import '../models/fifa_match_model.dart';
import '../models/fifa_group_model.dart';
import '../models/knockout_match_model.dart';
import '../models/fifa_player_model.dart';

class Fifa2026RepositoryImpl implements Fifa2026Repository {
  final Fifa2026RemoteDataSource remote;
  final NetworkInfo networkInfo;
  final CacheService cache;

  Fifa2026RepositoryImpl({
    required this.remote,
    required this.networkInfo,
    required this.cache,
  });

  @override
  Future<Either<Failure, List<FifaMatch>>> getMatches() async {
    const key = 'fifa2026_matches';
    final cached = cache.get<List<dynamic>>(key);
    if (cached != null) {
      DebugPrint.log('Returning cached matches', tag: 'FIFA2026_REPO');
      _fetchFreshInBackground(key, () => remote.getMatches());
      return Right(cached.map((e) => FifaMatchModel.fromJson(e as Map<String, dynamic>)).toList());
    }

    if (!await networkInfo.isConnected) {
      return const Left(NetworkFailure('No internet connection'));
    }

    try {
      final matches = await remote.getMatches();
      await cache.set(key, matches.map((m) => m.toJson()).toList(),
          ttl: const Duration(minutes: 5));
      return Right(matches);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<FifaGroup>>> getGroups() async {
    const key = 'fifa2026_groups';
    final cached = cache.get<List<dynamic>>(key);
    if (cached != null) {
      _fetchFreshInBackground(key, () => remote.getGroups());
      return Right(cached.map((e) => FifaGroupModel.fromJson(e as Map<String, dynamic>)).toList());
    }

    if (!await networkInfo.isConnected) {
      return const Left(NetworkFailure('No internet connection'));
    }

    try {
      final groups = await remote.getGroups();
      await cache.set(key, groups.map((g) => g.toJson()).toList(),
          ttl: const Duration(hours: 6));
      return Right(groups);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<KnockoutMatch>>> getKnockouts() async {
    const key = 'fifa2026_knockouts';
    final cached = cache.get<List<dynamic>>(key);
    if (cached != null) {
      _fetchFreshInBackground(key, () => remote.getKnockouts());
      return Right(cached.map((e) => KnockoutMatchModel.fromJson(e as Map<String, dynamic>)).toList());
    }

    if (!await networkInfo.isConnected) {
      return const Left(NetworkFailure('No internet connection'));
    }

    try {
      final knockouts = await remote.getKnockouts();
      await cache.set(key, knockouts.map((k) => k.toJson()).toList(),
          ttl: const Duration(hours: 6));
      return Right(knockouts);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<FifaPlayer>>> getTopScorers() async {
    const key = 'fifa2026_scorers';
    final cached = cache.get<List<dynamic>>(key);
    if (cached != null) {
      _fetchFreshInBackground(key, () => remote.getTopScorers());
      return Right(cached.map((e) => FifaPlayerModel.fromJson(e as Map<String, dynamic>)).toList());
    }

    if (!await networkInfo.isConnected) {
      return const Left(NetworkFailure('No internet connection'));
    }

    try {
      final players = await remote.getTopScorers();
      await cache.set(key, players.map((p) => p.toJson()).toList(),
          ttl: const Duration(hours: 6));
      return Right(players);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<FifaPlayer>>> getTopAssists() async {
    const key = 'fifa2026_assists';
    final cached = cache.get<List<dynamic>>(key);
    if (cached != null) {
      _fetchFreshInBackground(key, () => remote.getTopAssists());
      return Right(cached.map((e) => FifaPlayerModel.fromJson(e as Map<String, dynamic>)).toList());
    }

    if (!await networkInfo.isConnected) {
      return const Left(NetworkFailure('No internet connection'));
    }

    try {
      final players = await remote.getTopAssists();
      await cache.set(key, players.map((p) => p.toJson()).toList(),
          ttl: const Duration(hours: 6));
      return Right(players);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  void _fetchFreshInBackground(String key, Future<dynamic> Function() fetch) async {
    try {
      final data = await fetch();
      if (data is List<FifaMatchModel>) {
        await cache.set(key, data.map((m) => m.toJson()).toList(), ttl: const Duration(minutes: 5));
      } else if (data is List<FifaGroupModel>) {
        await cache.set(key, data.map((g) => g.toJson()).toList(), ttl: const Duration(hours: 6));
      } else if (data is List<KnockoutMatchModel>) {
        await cache.set(key, data.map((k) => k.toJson()).toList(), ttl: const Duration(hours: 6));
      } else if (data is List<FifaPlayerModel>) {
        await cache.set(key, data.map((p) => p.toJson()).toList(), ttl: const Duration(hours: 6));
      }
      DebugPrint.log('Background refresh complete: $key', tag: 'FIFA2026_REPO');
    } catch (_) {}
  }
}
