import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/comment_entity.dart';
import '../repositories/comment_repository.dart';

/// Use case pour ajouter un commentaire
class AddCommentUseCase {
  AddCommentUseCase(this._repository);

  final CommentRepository _repository;

  Future<Either<Failure, CommentEntity>> call({
    required String animalId,
    required String userId,
    required String content,
    String? userName,
    String? userPhotoUrl,
  }) {
    return _repository.addComment(
      animalId: animalId,
      userId: userId,
      content: content,
      userName: userName,
      userPhotoUrl: userPhotoUrl,
    );
  }
}

/// Use case pour mettre à jour un commentaire
class UpdateCommentUseCase {
  UpdateCommentUseCase(this._repository);

  final CommentRepository _repository;

  Future<Either<Failure, CommentEntity>> call({
    required String commentId,
    required String content,
  }) {
    return _repository.updateComment(
      commentId: commentId,
      content: content,
    );
  }
}

/// Use case pour supprimer un commentaire
class DeleteCommentUseCase {
  DeleteCommentUseCase(this._repository);

  final CommentRepository _repository;

  Future<Either<Failure, void>> call(String commentId) {
    return _repository.deleteComment(commentId);
  }
}

/// Use case pour récupérer les commentaires d'un animal
class GetCommentsByAnimalIdUseCase {
  GetCommentsByAnimalIdUseCase(this._repository);

  final CommentRepository _repository;

  Future<Either<Failure, List<CommentEntity>>> call(String animalId) {
    return _repository.getCommentsByAnimalId(animalId);
  }
}

/// Use case pour récupérer le nombre de commentaires
class GetCommentCountUseCase {
  GetCommentCountUseCase(this._repository);

  final CommentRepository _repository;

  Future<Either<Failure, int>> call(String animalId) {
    return _repository.getCommentCount(animalId);
  }
}
