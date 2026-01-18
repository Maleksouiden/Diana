import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/like_entity.dart';
import '../repositories/like_repository.dart';

/// Use case pour ajouter un like
class AddLikeUseCase {
  AddLikeUseCase(this._repository);

  final LikeRepository _repository;

  Future<Either<Failure, LikeEntity>> call({
    required String animalId,
    required String userId,
  }) {
    return _repository.addLike(animalId: animalId, userId: userId);
  }
}

/// Use case pour retirer un like
class RemoveLikeUseCase {
  RemoveLikeUseCase(this._repository);

  final LikeRepository _repository;

  Future<Either<Failure, void>> call({
    required String animalId,
    required String userId,
  }) {
    return _repository.removeLike(animalId: animalId, userId: userId);
  }
}

/// Use case pour vérifier si un utilisateur a liké
class HasLikedUseCase {
  HasLikedUseCase(this._repository);

  final LikeRepository _repository;

  Future<Either<Failure, bool>> call({
    required String animalId,
    required String userId,
  }) {
    return _repository.hasLiked(animalId: animalId, userId: userId);
  }
}

/// Use case pour récupérer le nombre de likes
class GetLikeCountUseCase {
  GetLikeCountUseCase(this._repository);

  final LikeRepository _repository;

  Future<Either<Failure, int>> call(String animalId) {
    return _repository.getLikeCount(animalId);
  }
}

/// Use case pour récupérer les animaux populaires
class GetPopularAnimalIdsUseCase {
  GetPopularAnimalIdsUseCase(this._repository);

  final LikeRepository _repository;

  Future<Either<Failure, List<String>>> call({int limit = 10}) {
    return _repository.getPopularAnimalIds(limit: limit);
  }
}
