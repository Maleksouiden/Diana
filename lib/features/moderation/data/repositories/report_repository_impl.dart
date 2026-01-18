import 'package:dartz/dartz.dart';

import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/report_entity.dart';
import '../../domain/repositories/report_repository.dart';
import '../datasources/report_remote_datasource.dart';
import '../models/report_model.dart';

/// Implémentation du repository des signalements
class ReportRepositoryImpl implements ReportRepository {
  ReportRepositoryImpl(this._remoteDataSource);

  final ReportRemoteDataSource _remoteDataSource;

  @override
  Future<Either<Failure, ReportEntity>> createReport(ReportEntity report) async {
    try {
      final reportModel = ReportModel.fromEntity(report);
      final createdReport = await _remoteDataSource.createReport(reportModel);
      return Right(createdReport.toEntity());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, ReportEntity>> getReportById(String reportId) async {
    try {
      final reportModel = await _remoteDataSource.getReportById(reportId);
      return Right(reportModel.toEntity());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<ReportEntity>>> getAllReports({
    ReportStatus? status,
    int limit = 50,
  }) async {
    try {
      final reportModels = await _remoteDataSource.getAllReports(
        status: status,
        limit: limit,
      );
      return Right(reportModels.map((model) => model.toEntity()).toList());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<ReportEntity>>> getReportsByReporterId(
    String reporterId,
  ) async {
    try {
      final reportModels =
          await _remoteDataSource.getReportsByReporterId(reporterId);
      return Right(reportModels.map((model) => model.toEntity()).toList());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, ReportEntity>> updateReportStatus({
    required String reportId,
    required ReportStatus status,
    String? adminNotes,
    String? resolvedBy,
  }) async {
    try {
      final reportModel = await _remoteDataSource.updateReportStatus(
        reportId: reportId,
        status: status,
        adminNotes: adminNotes,
        resolvedBy: resolvedBy,
      );
      return Right(reportModel.toEntity());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> hasReported({
    required String reporterId,
    required ReportType reportType,
    String? targetUserId,
    String? targetAnimalId,
    String? targetMessageId,
    String? targetAdoptionId,
  }) async {
    try {
      final result = await _remoteDataSource.hasReported(
        reporterId: reporterId,
        reportType: reportType,
        targetUserId: targetUserId,
        targetAnimalId: targetAnimalId,
        targetMessageId: targetMessageId,
        targetAdoptionId: targetAdoptionId,
      );
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
