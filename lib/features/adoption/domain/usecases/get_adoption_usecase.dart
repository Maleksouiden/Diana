import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/adoption_entity.dart';
import '../repositories/adoption_repository.dart';

/// Use case pour récupérer une annonce par ID
class GetAdoptionByIdUseCase {
  GetAdoptionByIdUseCase(this._repository);

  final AdoptionRepository _repository;

  Future<Either<Failure, AdoptionEntity>> call(String adoptionId) {
    return _repository.getAdoptionById(adoptionId);
  }
}

/// Use case pour récupérer toutes les annonces ouvertes
class GetOpenAdoptionsUseCase {
  GetOpenAdoptionsUseCase(this._repository);

  final AdoptionRepository _repository;

  Future<Either<Failure, List<AdoptionEntity>>> call() {
    return _repository.getOpenAdoptions();
  }
}

/// Use case pour récupérer les annonces d'un propriétaire
class GetAdoptionsByOwnerIdUseCase {
  GetAdoptionsByOwnerIdUseCase(this._repository);

  final AdoptionRepository _repository;

  Future<Either<Failure, List<AdoptionEntity>>> call(String ownerId) {
    return _repository.getAdoptionsByOwnerId(ownerId);
  }
}
