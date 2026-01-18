import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/injection_container.dart' as di;
import '../../domain/usecases/adoption_request_usecase.dart';
import '../../domain/usecases/create_adoption_usecase.dart';
import '../../domain/usecases/get_adoption_usecase.dart';
import '../controllers/adoption_controller.dart';

/// Providers pour les use cases
final getOpenAdoptionsUseCaseProvider =
    Provider<GetOpenAdoptionsUseCase>((ref) {
  return di.sl<GetOpenAdoptionsUseCase>();
});

final getAdoptionByIdUseCaseProvider = Provider<GetAdoptionByIdUseCase>((ref) {
  return di.sl<GetAdoptionByIdUseCase>();
});

final createAdoptionUseCaseProvider = Provider<CreateAdoptionUseCase>((ref) {
  return di.sl<CreateAdoptionUseCase>();
});

final createAdoptionRequestUseCaseProvider =
    Provider<CreateAdoptionRequestUseCase>((ref) {
  return di.sl<CreateAdoptionRequestUseCase>();
});

final getRequestsByAdoptionIdUseCaseProvider =
    Provider<GetRequestsByAdoptionIdUseCase>((ref) {
  return di.sl<GetRequestsByAdoptionIdUseCase>();
});

/// Provider pour AdoptionController
final adoptionControllerProvider =
    StateNotifierProvider<AdoptionController, AdoptionState>((ref) {
  return AdoptionController(
    ref.read(getOpenAdoptionsUseCaseProvider),
    ref.read(getAdoptionByIdUseCaseProvider),
    ref.read(createAdoptionUseCaseProvider),
    ref.read(createAdoptionRequestUseCaseProvider),
    ref.read(getRequestsByAdoptionIdUseCaseProvider),
  );
});
