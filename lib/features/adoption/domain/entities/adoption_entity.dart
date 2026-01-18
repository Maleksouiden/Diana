import 'package:equatable/equatable.dart';

/// Statut d'une annonce d'adoption
enum AdoptionStatus {
  open, // Ouverte aux demandes
  pending, // En cours de traitement
  closed, // Fermée (adopté ou annulée)
}

/// Statut d'une demande d'adoption
enum AdoptionRequestStatus {
  pending, // En attente
  accepted, // Acceptée
  rejected, // Refusée
  cancelled, // Annulée
}

/// Entité Annonce d'adoption
class AdoptionEntity extends Equatable {
  const AdoptionEntity({
    required this.id,
    required this.ownerId,
    required this.animalId,
    required this.title,
    required this.description,
    this.status = AdoptionStatus.open,
    this.requirements,
    this.location,
    this.photos = const [],
    this.createdAt,
    this.updatedAt,
  });

  final String id;
  final String ownerId; // Propriétaire qui publie l'annonce
  final String animalId; // Animal à adopter
  final String title;
  final String description;
  final AdoptionStatus status;
  final String? requirements; // Conditions d'adoption
  final String? location; // Localisation
  final List<String> photos; // Photos de l'annonce
  final DateTime? createdAt;
  final DateTime? updatedAt;

  @override
  List<Object?> get props => [
        id,
        ownerId,
        animalId,
        title,
        description,
        status,
        requirements,
        location,
        photos,
        createdAt,
        updatedAt,
      ];
}

/// Entité Demande d'adoption
class AdoptionRequestEntity extends Equatable {
  const AdoptionRequestEntity({
    required this.id,
    required this.adoptionId,
    required this.applicantId, // Personne qui fait la demande
    required this.message,
    this.status = AdoptionRequestStatus.pending,
    this.createdAt,
    this.updatedAt,
  });

  final String id;
  final String adoptionId; // Référence à l'annonce
  final String applicantId; // ID du demandeur
  final String message; // Message de motivation
  final AdoptionRequestStatus status;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  @override
  List<Object?> get props => [
        id,
        adoptionId,
        applicantId,
        message,
        status,
        createdAt,
        updatedAt,
      ];
}
