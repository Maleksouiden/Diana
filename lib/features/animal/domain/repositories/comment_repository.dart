import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/comment_entity.dart';

/// Interface du repository des commentaires
abstract class CommentRepository {
  /// Ajoute un commentaire à un animal
  Future<Either<Failure, CommentEntity>> addComment({
    required String animalId,
    required String userId,
    required String content,
    String? userName,
    String? userPhotoUrl,
  });

  /// Met à jour un commentaire
  Future<Either<Failure, CommentEntity>> updateComment({
    required String commentId,
    required String content,
  });

  /// Supprime un commentaire
  Future<Either<Failure, void>> deleteComment(String commentId);

  /// Récupère les commentaires d'un animal
  Future<Either<Failure, List<CommentEntity>>> getCommentsByAnimalId(
    String animalId,
  );

  /// Stream des commentaires d'un animal (temps réel)
  Stream<Either<Failure, List<CommentEntity>>> watchCommentsByAnimalId(
    String animalId,
  );

  /// Récupère le nombre de commentaires d'un animal
  Future<Either<Failure, int>> getCommentCount(String animalId);
}
