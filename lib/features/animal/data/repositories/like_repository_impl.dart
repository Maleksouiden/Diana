import 'package:dartz/dartz.dart';

import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/like_entity.dart';
import '../../domain/repositories/like_repository.dart';
import '../datasources/like_remote_datasource.dart';
import '../models/like_model.dart';

/// Implémentation du repository des likes
class LikeRepositoryImpl implements LikeRepository {
  LikeRepositoryImpl(this._remoteDataSource);

  final LikeRemoteDataSource _remoteDataSource;

  @override
  Future<Either<Failure, LikeEntity>> addLike({
    required String animalId,
    required String userId,
  }) async {
    try {
      final likeModel = await _remoteDataSource.addLike(
        animalId: animalId,
        userId: userId,
      );
      return Right(likeModel.toEntity());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> removeLike({
    required String animalId,
    required String userId,
  }) async {
    try {
      await _remoteDataSource.removeLike(animalId: animalId, userId: userId);
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> hasLiked({
    required String animalId,
    required String userId,
  }) async {
    try {
      final result = await _remoteDataSource.hasLiked(
        animalId: animalId,
        userId: userId,
      );
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, int>> getLikeCount(String animalId) async {
    try {
      final count = await _remoteDataSource.getLikeCount(animalId);
      return Right(count);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Stream<Either<Failure, int>> watchLikeCount(String animalId) {
    return _remoteDataSource.watchLikeCount(animalId).map<Either<Failure, int>>(
      (count) => Right(count),
    ).handleError(
      (error) {
        if (error is ServerException) {
          return Left<Failure, int>(ServerFailure(error.message));
        }
        return Left<Failure, int>(ServerFailure(error.toString()));
      },
    ).cast<Either<Failure, int>>();
  }

  @override
  Future<Either<Failure, List<String>>> getPopularAnimalIds({int limit = 10}) async {
    try {
      final animalIds = await _remoteDataSource.getPopularAnimalIds(limit: limit);
      return Right(animalIds);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
