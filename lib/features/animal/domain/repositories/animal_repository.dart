import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/animal_entity.dart';

/// Interface du repository animal
abstract class AnimalRepository {
  /// Crée un nouvel animal
  Future<Either<Failure, AnimalEntity>> createAnimal(AnimalEntity animal);

  /// Récupère un animal par ID
  Future<Either<Failure, AnimalEntity>> getAnimalById(String animalId);

  /// Récupère tous les animaux d'un propriétaire
  Future<Either<Failure, List<AnimalEntity>>> getAnimalsByOwnerId(
    String ownerId,
  );

  /// Met à jour un animal
  Future<Either<Failure, AnimalEntity>> updateAnimal(AnimalEntity animal);

  /// Met à jour partiellement un animal
  Future<Either<Failure, AnimalEntity>> updateAnimalPartial(
    String animalId,
    Map<String, dynamic> updates,
  );

  /// Supprime un animal
  Future<Either<Failure, void>> deleteAnimal(String animalId);

  /// Stream des animaux d'un propriétaire (mise à jour en temps réel)
  Stream<Either<Failure, List<AnimalEntity>>> watchAnimalsByOwnerId(
    String ownerId,
  );
}
