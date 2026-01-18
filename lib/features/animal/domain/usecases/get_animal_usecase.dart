import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/animal_entity.dart';
import '../repositories/animal_repository.dart';

/// Use case pour récupérer un animal par ID
class GetAnimalByIdUseCase {
  GetAnimalByIdUseCase(this._repository);

  final AnimalRepository _repository;

  Future<Either<Failure, AnimalEntity>> call(String animalId) {
    return _repository.getAnimalById(animalId);
  }
}

/// Use case pour récupérer tous les animaux d'un propriétaire
class GetAnimalsByOwnerIdUseCase {
  GetAnimalsByOwnerIdUseCase(this._repository);

  final AnimalRepository _repository;

  Future<Either<Failure, List<AnimalEntity>>> call(String ownerId) {
    return _repository.getAnimalsByOwnerId(ownerId);
  }
}
