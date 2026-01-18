import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/adoption_entity.dart';

/// Interface du repository d'adoption
abstract class AdoptionRepository {
  /// Crée une annonce d'adoption
  Future<Either<Failure, AdoptionEntity>> createAdoption(AdoptionEntity adoption);

  /// Récupère une annonce par ID
  Future<Either<Failure, AdoptionEntity>> getAdoptionById(String adoptionId);

  /// Récupère toutes les annonces ouvertes
  Future<Either<Failure, List<AdoptionEntity>>> getOpenAdoptions();

  /// Récupère toutes les annonces en attente de validation (admin)
  Future<Either<Failure, List<AdoptionEntity>>> getPendingAdoptions();

  /// Récupère les annonces d'un propriétaire
  Future<Either<Failure, List<AdoptionEntity>>> getAdoptionsByOwnerId(
    String ownerId,
  );

  /// Met à jour une annonce
  Future<Either<Failure, AdoptionEntity>> updateAdoption(AdoptionEntity adoption);

  /// Ferme une annonce
  Future<Either<Failure, AdoptionEntity>> closeAdoption(String adoptionId);

  /// Valide une annonce (admin)
  Future<Either<Failure, AdoptionEntity>> approveAdoption({
    required String adoptionId,
    required String adminId,
  });

  /// Rejette une annonce (admin)
  Future<Either<Failure, AdoptionEntity>> rejectAdoption({
    required String adoptionId,
    required String adminId,
    String? reason,
  });

  /// Crée une demande d'adoption
  Future<Either<Failure, AdoptionRequestEntity>> createAdoptionRequest(
    AdoptionRequestEntity request,
  );

  /// Récupère les demandes d'une annonce
  Future<Either<Failure, List<AdoptionRequestEntity>>> getRequestsByAdoptionId(
    String adoptionId,
  );

  /// Récupère les demandes d'un utilisateur
  Future<Either<Failure, List<AdoptionRequestEntity>>> getRequestsByApplicantId(
    String applicantId,
  );

  /// Met à jour le statut d'une demande
  Future<Either<Failure, AdoptionRequestEntity>> updateRequestStatus({
    required String requestId,
    required AdoptionRequestStatus status,
  });

  /// Supprime une annonce
  Future<Either<Failure, void>> deleteAdoption(String adoptionId);
}
