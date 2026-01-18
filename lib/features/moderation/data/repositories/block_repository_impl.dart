import 'package:dartz/dartz.dart';

import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/block_entity.dart';
import '../../domain/repositories/block_repository.dart';
import '../datasources/block_remote_datasource.dart';
import '../models/block_model.dart';

/// Implémentation du repository des blocages
class BlockRepositoryImpl implements BlockRepository {
  BlockRepositoryImpl(this._remoteDataSource);

  final BlockRemoteDataSource _remoteDataSource;

  @override
  Future<Either<Failure, BlockEntity>> blockUser({
    required String blockerId,
    required String blockedId,
    String? reason,
  }) async {
    try {
      final blockModel = await _remoteDataSource.blockUser(
        blockerId: blockerId,
        blockedId: blockedId,
        reason: reason,
      );
      return Right(blockModel.toEntity());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> unblockUser({
    required String blockerId,
    required String blockedId,
  }) async {
    try {
      await _remoteDataSource.unblockUser(
        blockerId: blockerId,
        blockedId: blockedId,
      );
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> isBlocked({
    required String blockerId,
    required String blockedId,
  }) async {
    try {
      final result = await _remoteDataSource.isBlocked(
        blockerId: blockerId,
        blockedId: blockedId,
      );
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<BlockEntity>>> getBlockedUsers(
    String blockerId,
  ) async {
    try {
      final blockModels = await _remoteDataSource.getBlockedUsers(blockerId);
      return Right(blockModels.map((model) => model.toEntity()).toList());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> areMutuallyBlocked({
    required String userId1,
    required String userId2,
  }) async {
    try {
      final result = await _remoteDataSource.areMutuallyBlocked(
        userId1: userId1,
        userId2: userId2,
      );
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
