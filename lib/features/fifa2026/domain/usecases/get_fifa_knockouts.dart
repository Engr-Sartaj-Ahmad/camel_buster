import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/knockout_match.dart';
import '../repositories/fifa2026_repository.dart';

class GetFifaKnockouts {
  final Fifa2026Repository repository;
  GetFifaKnockouts(this.repository);
  Future<Either<Failure, List<KnockoutMatch>>> call() => repository.getKnockouts();
}
