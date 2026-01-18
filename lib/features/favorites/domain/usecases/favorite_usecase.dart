import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/favorite_entity.dart';
import '../repositories/favorite_repository.dart';

/// Use case pour ajouter un favori
class AddFavoriteUseCase {
  AddFavoriteUseCase(this._repository);

  final FavoriteRepository _repository;

  Future<Either<Failure, FavoriteEntity>> call({
    required String userId,
    required String animalId,
  }) {
    return _repository.addFavorite(userId: userId, animalId: animalId);
  }
}

/// Use case pour retirer un favori
class RemoveFavoriteUseCase {
  RemoveFavoriteUseCase(this._repository);

  final FavoriteRepository _repository;

  Future<Either<Failure, void>> call({
    required String userId,
    required String animalId,
  }) {
    return _repository.removeFavorite(userId: userId, animalId: animalId);
  }
}

/// Use case pour vérifier si un animal est en favoris
class IsFavoriteUseCase {
  IsFavoriteUseCase(this._repository);

  final FavoriteRepository _repository;

  Future<Either<Failure, bool>> call({
    required String userId,
    required String animalId,
  }) {
    return _repository.isFavorite(userId: userId, animalId: animalId);
  }
}

/// Use case pour récupérer les favoris d'un utilisateur
class GetFavoritesByUserIdUseCase {
  GetFavoritesByUserIdUseCase(this._repository);

  final FavoriteRepository _repository;

  Future<Either<Failure, List<FavoriteEntity>>> call(String userId) {
    return _repository.getFavoritesByUserId(userId);
  }
}
