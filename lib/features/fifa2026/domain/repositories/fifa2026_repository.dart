import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/fifa_match.dart';
import '../entities/fifa_group.dart';
import '../entities/knockout_match.dart';
import '../entities/fifa_player.dart';

abstract class Fifa2026Repository {
  Future<Either<Failure, List<FifaMatch>>> getMatches();
  Future<Either<Failure, List<FifaGroup>>> getGroups();
  Future<Either<Failure, List<KnockoutMatch>>> getKnockouts();
  Future<Either<Failure, List<FifaPlayer>>> getTopScorers();
  Future<Either<Failure, List<FifaPlayer>>> getTopAssists();
}
