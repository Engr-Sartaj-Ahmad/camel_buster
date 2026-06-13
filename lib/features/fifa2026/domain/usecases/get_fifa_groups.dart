import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/fifa_group.dart';
import '../repositories/fifa2026_repository.dart';

class GetFifaGroups {
  final Fifa2026Repository repository;
  GetFifaGroups(this.repository);
  Future<Either<Failure, List<FifaGroup>>> call() => repository.getGroups();
}
