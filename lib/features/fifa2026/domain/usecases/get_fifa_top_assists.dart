import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/fifa_player.dart';
import '../repositories/fifa2026_repository.dart';

class GetFifaTopAssists {
  final Fifa2026Repository repository;
  GetFifaTopAssists(this.repository);
  Future<Either<Failure, List<FifaPlayer>>> call() => repository.getTopAssists();
}
