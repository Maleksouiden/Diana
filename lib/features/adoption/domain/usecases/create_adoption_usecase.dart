import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/adoption_entity.dart';
import '../repositories/adoption_repository.dart';

/// Use case pour créer une annonce d'adoption
class CreateAdoptionUseCase {
  CreateAdoptionUseCase(this._repository);

  final AdoptionRepository _repository;

  Future<Either<Failure, AdoptionEntity>> call(AdoptionEntity adoption) {
    return _repository.createAdoption(adoption);
  }
}
