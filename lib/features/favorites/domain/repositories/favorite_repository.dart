import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/favorite_entity.dart';

/// Interface du repository des favoris
abstract class FavoriteRepository {
  /// Ajoute un animal aux favoris
  Future<Either<Failure, FavoriteEntity>> addFavorite({
    required String userId,
    required String animalId,
  });

  /// Retire un animal des favoris
  Future<Either<Failure, void>> removeFavorite({
    required String userId,
    required String animalId,
  });

  /// Vérifie si un animal est en favoris
  Future<Either<Failure, bool>> isFavorite({
    required String userId,
    required String animalId,
  });

  /// Récupère tous les favoris d'un utilisateur
  Future<Either<Failure, List<FavoriteEntity>>> getFavoritesByUserId(
    String userId,
  );

  /// Stream des favoris d'un utilisateur (temps réel)
  Stream<Either<Failure, List<FavoriteEntity>>> watchFavoritesByUserId(
    String userId,
  );
}
