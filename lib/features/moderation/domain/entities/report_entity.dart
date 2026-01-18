import 'package:equatable/equatable.dart';

/// Types de signalement
enum ReportType {
  profile, // Signalement de profil utilisateur
  message, // Signalement de message
  animal, // Signalement de profil animal
  adoption, // Signalement d'annonce d'adoption
}

/// Raisons de signalement
enum ReportReason {
  spam,
  inappropriateContent,
  harassment,
  fakeProfile,
  other,
}

/// Statut du signalement
enum ReportStatus {
  pending, // En attente de traitement
  reviewed, // Traité
  resolved, // Résolu
  dismissed, // Rejeté
}

/// Entité Signalement
class ReportEntity extends Equatable {
  const ReportEntity({
    required this.id,
    required this.reporterId, // ID de l'utilisateur qui signale
    required this.reportType,
    required this.reportReason,
    this.targetUserId, // ID de l'utilisateur signalé (si type = profile)
    this.targetAnimalId, // ID de l'animal signalé (si type = animal)
    this.targetMessageId, // ID du message signalé (si type = message)
    this.targetAdoptionId, // ID de l'annonce signalée (si type = adoption)
    this.description, // Description détaillée du signalement
    this.status = ReportStatus.pending,
    this.adminNotes, // Notes de l'admin
    this.resolvedBy, // ID de l'admin qui a résolu
    this.createdAt,
    this.updatedAt,
    this.resolvedAt,
  });

  final String id;
  final String reporterId;
  final ReportType reportType;
  final ReportReason reportReason;
  final String? targetUserId;
  final String? targetAnimalId;
  final String? targetMessageId;
  final String? targetAdoptionId;
  final String? description;
  final ReportStatus status;
  final String? adminNotes;
  final String? resolvedBy;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final DateTime? resolvedAt;

  @override
  List<Object?> get props => [
        id,
        reporterId,
        reportType,
        reportReason,
        targetUserId,
        targetAnimalId,
        targetMessageId,
        targetAdoptionId,
        description,
        status,
        adminNotes,
        resolvedBy,
        createdAt,
        updatedAt,
        resolvedAt,
      ];
}
