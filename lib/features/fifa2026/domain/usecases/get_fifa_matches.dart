import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/fifa_match.dart';
import '../repositories/fifa2026_repository.dart';

class GetFifaMatches {
  final Fifa2026Repository repository;
  GetFifaMatches(this.repository);
  Future<Either<Failure, List<FifaMatch>>> call() => repository.getMatches();
}
