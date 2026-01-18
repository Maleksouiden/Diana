import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/animal_entity.dart';
import '../repositories/animal_repository.dart';

/// Use case pour mettre à jour un animal complet
class UpdateAnimalUseCase {
  UpdateAnimalUseCase(this._repository);

  final AnimalRepository _repository;

  Future<Either<Failure, AnimalEntity>> call(AnimalEntity animal) {
    return _repository.updateAnimal(animal);
  }
}

/// Use case pour mettre à jour partiellement un animal
class UpdateAnimalPartialUseCase {
  UpdateAnimalPartialUseCase(this._repository);

  final AnimalRepository _repository;

  Future<Either<Failure, AnimalEntity>> call(
    String animalId,
    Map<String, dynamic> updates,
  ) {
    return _repository.updateAnimalPartial(animalId, updates);
  }
}
