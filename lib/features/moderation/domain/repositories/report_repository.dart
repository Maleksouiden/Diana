import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/report_entity.dart';

/// Interface du repository des signalements
abstract class ReportRepository {
  /// Crée un signalement
  Future<Either<Failure, ReportEntity>> createReport(ReportEntity report);

  /// Récupère un signalement par ID
  Future<Either<Failure, ReportEntity>> getReportById(String reportId);

  /// Récupère tous les signalements (pour admin)
  Future<Either<Failure, List<ReportEntity>>> getAllReports({
    ReportStatus? status,
    int limit = 50,
  });

  /// Récupère les signalements d'un utilisateur
  Future<Either<Failure, List<ReportEntity>>> getReportsByReporterId(
    String reporterId,
  );

  /// Met à jour le statut d'un signalement (admin)
  Future<Either<Failure, ReportEntity>> updateReportStatus({
    required String reportId,
    required ReportStatus status,
    String? adminNotes,
    String? resolvedBy,
  });

  /// Vérifie si un utilisateur a déjà signalé une cible
  Future<Either<Failure, bool>> hasReported({
    required String reporterId,
    required ReportType reportType,
    String? targetUserId,
    String? targetAnimalId,
    String? targetMessageId,
    String? targetAdoptionId,
  });
}
