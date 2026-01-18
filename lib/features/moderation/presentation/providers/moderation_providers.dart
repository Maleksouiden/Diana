import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/injection_container.dart' as di;
import '../../domain/usecases/block_usecase.dart';
import '../../domain/usecases/report_usecase.dart';
import '../controllers/moderation_controller.dart';

/// Providers pour les use cases de signalement
final createReportUseCaseProvider = Provider<CreateReportUseCase>((ref) {
  return di.sl<CreateReportUseCase>();
});

final getAllReportsUseCaseProvider = Provider<GetAllReportsUseCase>((ref) {
  return di.sl<GetAllReportsUseCase>();
});

final updateReportStatusUseCaseProvider =
    Provider<UpdateReportStatusUseCase>((ref) {
  return di.sl<UpdateReportStatusUseCase>();
});

/// Providers pour les use cases de blocage
final blockUserUseCaseProvider = Provider<BlockUserUseCase>((ref) {
  return di.sl<BlockUserUseCase>();
});

final unblockUserUseCaseProvider = Provider<UnblockUserUseCase>((ref) {
  return di.sl<UnblockUserUseCase>();
});

/// Provider pour ModerationController
final moderationControllerProvider =
    StateNotifierProvider<ModerationController, ModerationState>((ref) {
  return ModerationController(
    ref.read(getAllReportsUseCaseProvider),
    ref.read(updateReportStatusUseCaseProvider),
  );
});
