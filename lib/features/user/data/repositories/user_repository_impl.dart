import 'package:dartz/dartz.dart';

import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/user_repository.dart';
import '../datasources/user_remote_datasource.dart';
import '../models/user_model.dart';

/// Implémentation du repository utilisateur
class UserRepositoryImpl implements UserRepository {
  UserRepositoryImpl(this._remoteDataSource);

  final UserRemoteDataSource _remoteDataSource;

  @override
  Future<Either<Failure, UserEntity>> getUserById(String userId) async {
    try {
      final userModel = await _remoteDataSource.getUserById(userId);
      return Right(userModel.toEntity());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, UserEntity>> getCurrentUserProfile() async {
    try {
      final userModel = await _remoteDataSource.getCurrentUserProfile();
      return Right(userModel.toEntity());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, UserEntity>> updateUserProfile(UserEntity user) async {
    try {
      final userModel = UserModel.fromEntity(user);
      final updatedModel = await _remoteDataSource.updateUserProfile(userModel);
      return Right(updatedModel.toEntity());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, UserEntity>> updateUserProfilePartial({
    String? name,
    String? bio,
    String? location,
    String? photoUrl,
    List<String>? preferences,
    List<String>? animalIds,
  }) async {
    try {
      final updates = <String, dynamic>{};

      if (name != null) updates['name'] = name;
      if (bio != null) updates['bio'] = bio;
      if (location != null) updates['location'] = location;
      if (photoUrl != null) updates['photoUrl'] = photoUrl;
      if (preferences != null) updates['preferences'] = preferences;
      if (animalIds != null) updates['animalIds'] = animalIds;

      final userModel = await _remoteDataSource.updateUserProfilePartial(updates);
      return Right(userModel.toEntity());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Stream<Either<Failure, UserEntity?>> watchUserProfile(String userId) {
    return _remoteDataSource.watchUserProfile(userId).map<Either<Failure, UserEntity?>>(
      (userModel) {
        if (userModel == null) {
          return const Right(null);
        }
        return Right(userModel.toEntity());
      },
    ).handleError(
      (error) {
        if (error is ServerException) {
          return Left<Failure, UserEntity?>(ServerFailure(error.message));
        }
        return Left<Failure, UserEntity?>(ServerFailure(error.toString()));
      },
    ).cast<Either<Failure, UserEntity?>>();
  }
}
