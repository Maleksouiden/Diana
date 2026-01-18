import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/injection_container.dart' as di;
import '../../domain/usecases/create_animal_usecase.dart';
import '../../domain/usecases/delete_animal_usecase.dart';
import '../../domain/usecases/get_animal_usecase.dart';
import '../../domain/usecases/update_animal_usecase.dart';
import '../controllers/animal_controller.dart';

/// Providers pour les use cases
final createAnimalUseCaseProvider = Provider<CreateAnimalUseCase>((ref) {
  return di.sl<CreateAnimalUseCase>();
});

final getAnimalByIdUseCaseProvider = Provider<GetAnimalByIdUseCase>((ref) {
  return di.sl<GetAnimalByIdUseCase>();
});

final getAnimalsByOwnerIdUseCaseProvider =
    Provider<GetAnimalsByOwnerIdUseCase>((ref) {
  return di.sl<GetAnimalsByOwnerIdUseCase>();
});

final updateAnimalUseCaseProvider = Provider<UpdateAnimalUseCase>((ref) {
  return di.sl<UpdateAnimalUseCase>();
});

final deleteAnimalUseCaseProvider = Provider<DeleteAnimalUseCase>((ref) {
  return di.sl<DeleteAnimalUseCase>();
});

/// Provider pour AnimalController
final animalControllerProvider =
    StateNotifierProvider<AnimalController, AnimalState>((ref) {
  return AnimalController(
    ref.read(createAnimalUseCaseProvider),
    ref.read(getAnimalByIdUseCaseProvider),
    ref.read(getAnimalsByOwnerIdUseCaseProvider),
    ref.read(updateAnimalUseCaseProvider),
    ref.read(deleteAnimalUseCaseProvider),
  );
});
