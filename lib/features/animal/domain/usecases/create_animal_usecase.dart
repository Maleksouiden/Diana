import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/animal_entity.dart';
import '../repositories/animal_repository.dart';

/// Use case pour créer un animal
class CreateAnimalUseCase {
  CreateAnimalUseCase(this._repository);

  final AnimalRepository _repository;

  Future<Either<Failure, AnimalEntity>> call(AnimalEntity animal) {
    return _repository.createAnimal(animal);
  }
}
