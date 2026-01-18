import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/report_entity.dart';
import '../repositories/report_repository.dart';

/// Use case pour créer un signalement
class CreateReportUseCase {
  CreateReportUseCase(this._repository);

  final ReportRepository _repository;

  Future<Either<Failure, ReportEntity>> call(ReportEntity report) {
    return _repository.createReport(report);
  }
}

/// Use case pour récupérer tous les signalements (admin)
class GetAllReportsUseCase {
  GetAllReportsUseCase(this._repository);

  final ReportRepository _repository;

  Future<Either<Failure, List<ReportEntity>>> call({
    ReportStatus? status,
    int limit = 50,
  }) {
    return _repository.getAllReports(status: status, limit: limit);
  }
}

/// Use case pour mettre à jour le statut d'un signalement (admin)
class UpdateReportStatusUseCase {
  UpdateReportStatusUseCase(this._repository);

  final ReportRepository _repository;

  Future<Either<Failure, ReportEntity>> call({
    required String reportId,
    required ReportStatus status,
    String? adminNotes,
    String? resolvedBy,
  }) {
    return _repository.updateReportStatus(
      reportId: reportId,
      status: status,
      adminNotes: adminNotes,
      resolvedBy: resolvedBy,
    );
  }
}

/// Use case pour vérifier si un utilisateur a déjà signalé
class HasReportedUseCase {
  HasReportedUseCase(this._repository);

  final ReportRepository _repository;

  Future<Either<Failure, bool>> call({
    required String reporterId,
    required ReportType reportType,
    String? targetUserId,
    String? targetAnimalId,
    String? targetMessageId,
    String? targetAdoptionId,
  }) {
    return _repository.hasReported(
      reporterId: reporterId,
      reportType: reportType,
      targetUserId: targetUserId,
      targetAnimalId: targetAnimalId,
      targetMessageId: targetMessageId,
      targetAdoptionId: targetAdoptionId,
    );
  }
}
