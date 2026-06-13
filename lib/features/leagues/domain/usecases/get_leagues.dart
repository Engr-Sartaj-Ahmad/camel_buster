import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/league.dart';
import '../repositories/leagues_repository.dart';

class GetLeagues {
  final LeaguesRepository repository;
  GetLeagues(this.repository);
  Future<Either<Failure, List<League>>> call() => repository.getLeagues();
}
