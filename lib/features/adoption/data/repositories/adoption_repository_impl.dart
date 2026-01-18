import 'package:dartz/dartz.dart';

import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/adoption_entity.dart';
import '../../domain/repositories/adoption_repository.dart';
import '../datasources/adoption_remote_datasource.dart';
import '../models/adoption_model.dart';
import '../models/adoption_request_model.dart';

/// Implémentation du repository d'adoption
class AdoptionRepositoryImpl implements AdoptionRepository {
  AdoptionRepositoryImpl(this._remoteDataSource);

  final AdoptionRemoteDataSource _remoteDataSource;

  @override
  Future<Either<Failure, AdoptionEntity>> createAdoption(
    AdoptionEntity adoption,
  ) async {
    try {
      final adoptionModel = AdoptionModel.fromEntity(adoption);
      final createdModel = await _remoteDataSource.createAdoption(adoptionModel);
      return Right(createdModel.toEntity());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, AdoptionEntity>> getAdoptionById(
    String adoptionId,
  ) async {
    try {
      final adoptionModel = await _remoteDataSource.getAdoptionById(adoptionId);
      return Right(adoptionModel.toEntity());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<AdoptionEntity>>> getOpenAdoptions() async {
    try {
      final adoptionModels = await _remoteDataSource.getOpenAdoptions();
      return Right(adoptionModels.map((model) => model.toEntity()).toList());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<AdoptionEntity>>> getPendingAdoptions() async {
    try {
      final adoptionModels = await _remoteDataSource.getPendingAdoptions();
      return Right(adoptionModels.map((model) => model.toEntity()).toList());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<AdoptionEntity>>> getAdoptionsByOwnerId(
    String ownerId,
  ) async {
    try {
      final adoptionModels =
          await _remoteDataSource.getAdoptionsByOwnerId(ownerId);
      return Right(adoptionModels.map((model) => model.toEntity()).toList());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, AdoptionEntity>> updateAdoption(
    AdoptionEntity adoption,
  ) async {
    try {
      final adoptionModel = AdoptionModel.fromEntity(adoption);
      final updatedModel = await _remoteDataSource.updateAdoption(adoptionModel);
      return Right(updatedModel.toEntity());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, AdoptionEntity>> closeAdoption(
    String adoptionId,
  ) async {
    try {
      final adoptionModel = await _remoteDataSource.closeAdoption(adoptionId);
      return Right(adoptionModel.toEntity());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, AdoptionEntity>> approveAdoption({
    required String adoptionId,
    required String adminId,
  }) async {
    try {
      final adoptionModel = await _remoteDataSource.approveAdoption(
        adoptionId: adoptionId,
        adminId: adminId,
      );
      return Right(adoptionModel.toEntity());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, AdoptionEntity>> rejectAdoption({
    required String adoptionId,
    required String adminId,
    String? reason,
  }) async {
    try {
      final adoptionModel = await _remoteDataSource.rejectAdoption(
        adoptionId: adoptionId,
        adminId: adminId,
        reason: reason,
      );
      return Right(adoptionModel.toEntity());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, AdoptionRequestEntity>> createAdoptionRequest(
    AdoptionRequestEntity request,
  ) async {
    try {
      final requestModel = AdoptionRequestModel.fromEntity(request);
      final createdModel =
          await _remoteDataSource.createAdoptionRequest(requestModel);
      return Right(createdModel.toEntity());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<AdoptionRequestEntity>>> getRequestsByAdoptionId(
    String adoptionId,
  ) async {
    try {
      final requestModels =
          await _remoteDataSource.getRequestsByAdoptionId(adoptionId);
      return Right(requestModels.map((model) => model.toEntity()).toList());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<AdoptionRequestEntity>>>
      getRequestsByApplicantId(String applicantId) async {
    try {
      final requestModels =
          await _remoteDataSource.getRequestsByApplicantId(applicantId);
      return Right(requestModels.map((model) => model.toEntity()).toList());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, AdoptionRequestEntity>> updateRequestStatus({
    required String requestId,
    required AdoptionRequestStatus status,
  }) async {
    try {
      final requestModel = await _remoteDataSource.updateRequestStatus(
        requestId: requestId,
        status: status,
      );
      return Right(requestModel.toEntity());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteAdoption(String adoptionId) async {
    try {
      await _remoteDataSource.deleteAdoption(adoptionId);
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
