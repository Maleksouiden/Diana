import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/errors/failures.dart';
import '../../domain/entities/report_entity.dart';
import '../../domain/usecases/report_usecase.dart';
import '../../domain/usecases/block_usecase.dart';

/// État de la modération
class ModerationState {
  const ModerationState({
    this.reports = const [],
    this.isLoading = false,
    this.error,
  });

  final List<ReportEntity> reports;
  final bool isLoading;
  final String? error;

  ModerationState copyWith({
    List<ReportEntity>? reports,
    bool? isLoading,
    String? error,
    bool clearError = false,
  }) {
    return ModerationState(
      reports: reports ?? this.reports,
      isLoading: isLoading ?? this.isLoading,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

/// Controller pour la modération
class ModerationController extends StateNotifier<ModerationState> {
  ModerationController(
    this._getAllReportsUseCase,
    this._updateReportStatusUseCase,
  ) : super(const ModerationState());

  final GetAllReportsUseCase _getAllReportsUseCase;
  final UpdateReportStatusUseCase _updateReportStatusUseCase;

  /// Charge tous les signalements
  Future<void> loadReports({ReportStatus? status}) async {
    state = state.copyWith(isLoading: true, clearError: true);

    final result = await _getAllReportsUseCase(status: status);

    result.fold(
      (failure) {
        state = state.copyWith(
          isLoading: false,
          error: _getErrorMessage(failure),
        );
      },
      (reports) {
        state = state.copyWith(
          reports: reports,
          isLoading: false,
          error: null,
        );
      },
    );
  }

  /// Met à jour le statut d'un signalement
  Future<void> updateReportStatus({
    required String reportId,
    required ReportStatus status,
    String? adminNotes,
    String? resolvedBy,
  }) async {
    final result = await _updateReportStatusUseCase(
      reportId: reportId,
      status: status,
      adminNotes: adminNotes,
      resolvedBy: resolvedBy,
    );

    result.fold(
      (failure) {
        state = state.copyWith(error: _getErrorMessage(failure));
      },
      (updatedReport) {
        final updatedReports = state.reports.map((report) {
          return report.id == reportId ? updatedReport : report;
        }).toList();
        state = state.copyWith(reports: updatedReports, error: null);
      },
    );
  }

  void clearError() {
    state = state.copyWith(clearError: true);
  }

  String _getErrorMessage(Failure failure) {
    return failure.message ?? 'Une erreur est survenue';
  }
}
