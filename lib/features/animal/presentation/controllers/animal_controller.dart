import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/errors/failures.dart';
import '../../domain/entities/animal_entity.dart';
import '../../domain/usecases/create_animal_usecase.dart';
import '../../domain/usecases/delete_animal_usecase.dart';
import '../../domain/usecases/get_animal_usecase.dart';
import '../../domain/usecases/update_animal_usecase.dart';

/// État de la gestion des animaux
class AnimalState {
  const AnimalState({
    this.animals = const [],
    this.currentAnimal,
    this.isLoading = false,
    this.isCreating = false,
    this.isUpdating = false,
    this.isDeleting = false,
    this.error,
  });

  final List<AnimalEntity> animals;
  final AnimalEntity? currentAnimal;
  final bool isLoading;
  final bool isCreating;
  final bool isUpdating;
  final bool isDeleting;
  final String? error;

  AnimalState copyWith({
    List<AnimalEntity>? animals,
    AnimalEntity? currentAnimal,
    bool? isLoading,
    bool? isCreating,
    bool? isUpdating,
    bool? isDeleting,
    String? error,
    bool clearError = false,
  }) {
    return AnimalState(
      animals: animals ?? this.animals,
      currentAnimal: currentAnimal ?? this.currentAnimal,
      isLoading: isLoading ?? this.isLoading,
      isCreating: isCreating ?? this.isCreating,
      isUpdating: isUpdating ?? this.isUpdating,
      isDeleting: isDeleting ?? this.isDeleting,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

/// Controller pour la gestion des animaux
class AnimalController extends StateNotifier<AnimalState> {
  AnimalController(
    this._createAnimalUseCase,
    this._getAnimalByIdUseCase,
    this._getAnimalsByOwnerIdUseCase,
    this._updateAnimalUseCase,
    this._deleteAnimalUseCase,
  ) : super(const AnimalState());

  final CreateAnimalUseCase _createAnimalUseCase;
  final GetAnimalByIdUseCase _getAnimalByIdUseCase;
  final GetAnimalsByOwnerIdUseCase _getAnimalsByOwnerIdUseCase;
  final UpdateAnimalUseCase _updateAnimalUseCase;
  final DeleteAnimalUseCase _deleteAnimalUseCase;

  /// Charge un animal par ID
  Future<void> loadAnimal(String animalId) async {
    state = state.copyWith(isLoading: true, clearError: true);

    final result = await _getAnimalByIdUseCase(animalId);

    result.fold(
      (failure) {
        state = state.copyWith(
          isLoading: false,
          error: _getErrorMessage(failure),
        );
      },
      (animal) {
        state = state.copyWith(
          currentAnimal: animal,
          isLoading: false,
          error: null,
        );
      },
    );
  }

  /// Charge tous les animaux d'un propriétaire
  Future<void> loadAnimalsByOwner(String ownerId) async {
    state = state.copyWith(isLoading: true, clearError: true);

    final result = await _getAnimalsByOwnerIdUseCase(ownerId);

    result.fold(
      (failure) {
        state = state.copyWith(
          isLoading: false,
          error: _getErrorMessage(failure),
        );
      },
      (animals) {
        state = state.copyWith(
          animals: animals,
          isLoading: false,
          error: null,
        );
      },
    );
  }

  /// Crée un nouvel animal
  Future<void> createAnimal(AnimalEntity animal) async {
    state = state.copyWith(isCreating: true, clearError: true);

    final result = await _createAnimalUseCase(animal);

    result.fold(
      (failure) {
        state = state.copyWith(
          isCreating: false,
          error: _getErrorMessage(failure),
        );
      },
      (createdAnimal) {
        final updatedAnimals = [...state.animals, createdAnimal];
        state = state.copyWith(
          animals: updatedAnimals,
          currentAnimal: createdAnimal,
          isCreating: false,
          error: null,
        );
      },
    );
  }

  /// Met à jour un animal
  Future<void> updateAnimal(AnimalEntity animal) async {
    state = state.copyWith(isUpdating: true, clearError: true);

    final result = await _updateAnimalUseCase(animal);

    result.fold(
      (failure) {
        state = state.copyWith(
          isUpdating: false,
          error: _getErrorMessage(failure),
        );
      },
      (updatedAnimal) {
        final updatedAnimals = state.animals.map((a) {
          return a.id == updatedAnimal.id ? updatedAnimal : a;
        }).toList();

        state = state.copyWith(
          animals: updatedAnimals,
          currentAnimal: updatedAnimal,
          isUpdating: false,
          error: null,
        );
      },
    );
  }

  /// Supprime un animal
  Future<void> deleteAnimal(String animalId) async {
    state = state.copyWith(isDeleting: true, clearError: true);

    final result = await _deleteAnimalUseCase(animalId);

    result.fold(
      (failure) {
        state = state.copyWith(
          isDeleting: false,
          error: _getErrorMessage(failure),
        );
      },
      (_) {
        final updatedAnimals =
            state.animals.where((a) => a.id != animalId).toList();

        state = state.copyWith(
          animals: updatedAnimals,
          currentAnimal: null,
          isDeleting: false,
          error: null,
        );
      },
    );
  }

  /// Réinitialiser l'erreur
  void clearError() {
    state = state.copyWith(clearError: true);
  }

  String _getErrorMessage(Failure failure) {
    return failure.message ?? 'Une erreur est survenue';
  }
}
