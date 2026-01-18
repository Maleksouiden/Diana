import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/like_entity.dart';

/// Interface du repository des likes
abstract class LikeRepository {
  /// Ajoute un like à un animal
  Future<Either<Failure, LikeEntity>> addLike({
    required String animalId,
    required String userId,
  });

  /// Retire un like d'un animal
  Future<Either<Failure, void>> removeLike({
    required String animalId,
    required String userId,
  });

  /// Vérifie si un utilisateur a liké un animal
  Future<Either<Failure, bool>> hasLiked({
    required String animalId,
    required String userId,
  });

  /// Récupère le nombre de likes d'un animal
  Future<Either<Failure, int>> getLikeCount(String animalId);

  /// Stream du nombre de likes (temps réel)
  Stream<Either<Failure, int>> watchLikeCount(String animalId);

  /// Récupère les animaux les plus populaires (par nombre de likes)
  Future<Either<Failure, List<String>>> getPopularAnimalIds({
    int limit = 10,
  });
}
