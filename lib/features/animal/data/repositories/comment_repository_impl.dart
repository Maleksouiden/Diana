import 'package:dartz/dartz.dart';

import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/comment_entity.dart';
import '../../domain/repositories/comment_repository.dart';
import '../datasources/comment_remote_datasource.dart';
import '../models/comment_model.dart';

/// Implémentation du repository des commentaires
class CommentRepositoryImpl implements CommentRepository {
  CommentRepositoryImpl(this._remoteDataSource);

  final CommentRemoteDataSource _remoteDataSource;

  @override
  Future<Either<Failure, CommentEntity>> addComment({
    required String animalId,
    required String userId,
    required String content,
    String? userName,
    String? userPhotoUrl,
  }) async {
    try {
      final commentModel = await _remoteDataSource.addComment(
        animalId: animalId,
        userId: userId,
        content: content,
        userName: userName,
        userPhotoUrl: userPhotoUrl,
      );
      return Right(commentModel.toEntity());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, CommentEntity>> updateComment({
    required String commentId,
    required String content,
  }) async {
    try {
      final commentModel = await _remoteDataSource.updateComment(
        commentId: commentId,
        content: content,
      );
      return Right(commentModel.toEntity());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteComment(String commentId) async {
    try {
      await _remoteDataSource.deleteComment(commentId);
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<CommentEntity>>> getCommentsByAnimalId(
    String animalId,
  ) async {
    try {
      final commentModels =
          await _remoteDataSource.getCommentsByAnimalId(animalId);
      return Right(commentModels.map((model) => model.toEntity()).toList());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Stream<Either<Failure, List<CommentEntity>>> watchCommentsByAnimalId(
    String animalId,
  ) {
    return _remoteDataSource.watchCommentsByAnimalId(animalId).map<Either<Failure, List<CommentEntity>>>(
      (commentModels) => Right(commentModels.map((model) => model.toEntity()).toList()),
    ).handleError(
      (error) {
        if (error is ServerException) {
          return Left<Failure, List<CommentEntity>>(ServerFailure(error.message));
        }
        return Left<Failure, List<CommentEntity>>(ServerFailure(error.toString()));
      },
    ).cast<Either<Failure, List<CommentEntity>>>();
  }

  @override
  Future<Either<Failure, int>> getCommentCount(String animalId) async {
    try {
      final count = await _remoteDataSource.getCommentCount(animalId);
      return Right(count);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
