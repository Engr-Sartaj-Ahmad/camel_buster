import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/league.dart';

abstract class LeaguesRepository {
  Future<Either<Failure, List<League>>> getLeagues();
}
