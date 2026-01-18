import 'package:dartz/dartz.dart';

import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/animal_entity.dart';
import '../../domain/repositories/animal_repository.dart';
import '../datasources/animal_remote_datasource.dart';
import '../models/animal_model.dart';

/// Implémentation du repository animal
class AnimalRepositoryImpl implements AnimalRepository {
  AnimalRepositoryImpl(this._remoteDataSource);

  final AnimalRemoteDataSource _remoteDataSource;

  @override
  Future<Either<Failure, AnimalEntity>> createAnimal(AnimalEntity animal) async {
    try {
      final animalModel = AnimalModel.fromEntity(animal);
      final createdModel = await _remoteDataSource.createAnimal(animalModel);
      return Right(createdModel.toEntity());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, AnimalEntity>> getAnimalById(String animalId) async {
    try {
      final animalModel = await _remoteDataSource.getAnimalById(animalId);
      return Right(animalModel.toEntity());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<AnimalEntity>>> getAnimalsByOwnerId(
    String ownerId,
  ) async {
    try {
      final animalModels =
          await _remoteDataSource.getAnimalsByOwnerId(ownerId);
      return Right(animalModels.map((model) => model.toEntity()).toList());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, AnimalEntity>> updateAnimal(AnimalEntity animal) async {
    try {
      final animalModel = AnimalModel.fromEntity(animal);
      final updatedModel = await _remoteDataSource.updateAnimal(animalModel);
      return Right(updatedModel.toEntity());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, AnimalEntity>> updateAnimalPartial(
    String animalId,
    Map<String, dynamic> updates,
  ) async {
    try {
      final updatedModel =
          await _remoteDataSource.updateAnimalPartial(animalId, updates);
      return Right(updatedModel.toEntity());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteAnimal(String animalId) async {
    try {
      await _remoteDataSource.deleteAnimal(animalId);
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Stream<Either<Failure, List<AnimalEntity>>> watchAnimalsByOwnerId(
    String ownerId,
  ) {
    return _remoteDataSource.watchAnimalsByOwnerId(ownerId).map<Either<Failure, List<AnimalEntity>>>(
      (animalModels) => Right(
        animalModels.map((model) => model.toEntity()).toList(),
      ),
    ).handleError(
      (error) {
        if (error is ServerException) {
          return Left<Failure, List<AnimalEntity>>(ServerFailure(error.message));
        }
        return Left<Failure, List<AnimalEntity>>(ServerFailure(error.toString()));
      },
    ).cast<Either<Failure, List<AnimalEntity>>>();
  }
}
