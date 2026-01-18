import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../repositories/animal_repository.dart';

/// Use case pour supprimer un animal
class DeleteAnimalUseCase {
  DeleteAnimalUseCase(this._repository);

  final AnimalRepository _repository;

  Future<Either<Failure, void>> call(String animalId) {
    return _repository.deleteAnimal(animalId);
  }
}
