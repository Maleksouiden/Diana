import 'package:dartz/dartz.dart';

import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/favorite_entity.dart';
import '../../domain/repositories/favorite_repository.dart';
import '../datasources/favorite_remote_datasource.dart';
import '../models/favorite_model.dart';

/// Implémentation du repository des favoris
class FavoriteRepositoryImpl implements FavoriteRepository {
  FavoriteRepositoryImpl(this._remoteDataSource);

  final FavoriteRemoteDataSource _remoteDataSource;

  @override
  Future<Either<Failure, FavoriteEntity>> addFavorite({
    required String userId,
    required String animalId,
  }) async {
    try {
      final favoriteModel = await _remoteDataSource.addFavorite(
        userId: userId,
        animalId: animalId,
      );
      return Right(favoriteModel.toEntity());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> removeFavorite({
    required String userId,
    required String animalId,
  }) async {
    try {
      await _remoteDataSource.removeFavorite(
        userId: userId,
        animalId: animalId,
      );
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> isFavorite({
    required String userId,
    required String animalId,
  }) async {
    try {
      final result = await _remoteDataSource.isFavorite(
        userId: userId,
        animalId: animalId,
      );
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<FavoriteEntity>>> getFavoritesByUserId(
    String userId,
  ) async {
    try {
      final favoriteModels = await _remoteDataSource.getFavoritesByUserId(userId);
      return Right(favoriteModels.map((model) => model.toEntity()).toList());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Stream<Either<Failure, List<FavoriteEntity>>> watchFavoritesByUserId(
    String userId,
  ) {
    return _remoteDataSource.watchFavoritesByUserId(userId).map<Either<Failure, List<FavoriteEntity>>>(
      (favoriteModels) => Right(favoriteModels.map((model) => model.toEntity()).toList()),
    ).handleError(
      (error) {
        if (error is ServerException) {
          return Left<Failure, List<FavoriteEntity>>(ServerFailure(error.message));
        }
        return Left<Failure, List<FavoriteEntity>>(ServerFailure(error.toString()));
      },
    ).cast<Either<Failure, List<FavoriteEntity>>>();
  }
}
