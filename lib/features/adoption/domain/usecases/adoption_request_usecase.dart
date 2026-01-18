import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/adoption_entity.dart';
import '../repositories/adoption_repository.dart';

/// Use case pour créer une demande d'adoption
class CreateAdoptionRequestUseCase {
  CreateAdoptionRequestUseCase(this._repository);

  final AdoptionRepository _repository;

  Future<Either<Failure, AdoptionRequestEntity>> call(
    AdoptionRequestEntity request,
  ) {
    return _repository.createAdoptionRequest(request);
  }
}

/// Use case pour récupérer les demandes d'une annonce
class GetRequestsByAdoptionIdUseCase {
  GetRequestsByAdoptionIdUseCase(this._repository);

  final AdoptionRepository _repository;

  Future<Either<Failure, List<AdoptionRequestEntity>>> call(String adoptionId) {
    return _repository.getRequestsByAdoptionId(adoptionId);
  }
}

/// Use case pour récupérer les demandes d'un utilisateur
class GetRequestsByApplicantIdUseCase {
  GetRequestsByApplicantIdUseCase(this._repository);

  final AdoptionRepository _repository;

  Future<Either<Failure, List<AdoptionRequestEntity>>> call(String applicantId) {
    return _repository.getRequestsByApplicantId(applicantId);
  }
}

/// Use case pour mettre à jour le statut d'une demande
class UpdateRequestStatusUseCase {
  UpdateRequestStatusUseCase(this._repository);

  final AdoptionRepository _repository;

  Future<Either<Failure, AdoptionRequestEntity>> call({
    required String requestId,
    required AdoptionRequestStatus status,
  }) {
    return _repository.updateRequestStatus(
      requestId: requestId,
      status: status,
    );
  }
}
