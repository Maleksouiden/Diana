import 'package:dartz/dartz.dart';

import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/match_entity.dart';
import '../../domain/repositories/match_repository.dart';
import '../datasources/match_remote_datasource.dart';
import '../models/match_model.dart';

/// Implémentation du repository de matching
class MatchRepositoryImpl implements MatchRepository {
  MatchRepositoryImpl(this._remoteDataSource);

  final MatchRemoteDataSource _remoteDataSource;

  @override
  Future<Either<Failure, MatchEntity>> swipe({
    required String userId,
    required String animalId,
    required String targetUserId,
    required String targetAnimalId,
    required SwipeType swipeType,
  }) async {
    try {
      final matchModel = await _remoteDataSource.swipe(
        userId: userId,
        animalId: animalId,
        targetUserId: targetUserId,
        targetAnimalId: targetAnimalId,
        swipeType: swipeType,
      );
      return Right(matchModel.toEntity());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> checkMatch({
    required String userId,
    required String targetUserId,
    required String animalId,
    required String targetAnimalId,
  }) async {
    try {
      final isMatch = await _remoteDataSource.checkMatch(
        userId: userId,
        targetUserId: targetUserId,
        animalId: animalId,
        targetAnimalId: targetAnimalId,
      );
      return Right(isMatch);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<MatchEntity>>> getMatchesByUserId(
    String userId,
  ) async {
    try {
      final matchModels = await _remoteDataSource.getMatchesByUserId(userId);
      return Right(matchModels.map((model) => model.toEntity()).toList());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<MatchEntity>>> getSwipesByUserId(
    String userId,
  ) async {
    try {
      final matchModels = await _remoteDataSource.getSwipesByUserId(userId);
      return Right(matchModels.map((model) => model.toEntity()).toList());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteMatch(String matchId) async {
    try {
      await _remoteDataSource.deleteMatch(matchId);
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
