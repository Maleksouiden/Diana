import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/errors/failures.dart';
import '../../domain/entities/favorite_entity.dart';
import '../../domain/usecases/favorite_usecase.dart';

/// État de la gestion des favoris
class FavoriteState {
  const FavoriteState({
    this.favorites = const [],
    this.isLoading = false,
    this.error,
  });

  final List<FavoriteEntity> favorites;
  final bool isLoading;
  final String? error;

  FavoriteState copyWith({
    List<FavoriteEntity>? favorites,
    bool? isLoading,
    String? error,
    bool clearError = false,
  }) {
    return FavoriteState(
      favorites: favorites ?? this.favorites,
      isLoading: isLoading ?? this.isLoading,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

/// Controller pour la gestion des favoris
class FavoriteController extends StateNotifier<FavoriteState> {
  FavoriteController(
    this._addFavoriteUseCase,
    this._removeFavoriteUseCase,
    this._getFavoritesByUserIdUseCase,
  ) : super(const FavoriteState());

  final AddFavoriteUseCase _addFavoriteUseCase;
  final RemoveFavoriteUseCase _removeFavoriteUseCase;
  final GetFavoritesByUserIdUseCase _getFavoritesByUserIdUseCase;

  /// Charge les favoris d'un utilisateur
  Future<void> loadFavorites(String userId) async {
    state = state.copyWith(isLoading: true, clearError: true);

    final result = await _getFavoritesByUserIdUseCase(userId);

    result.fold(
      (failure) {
        state = state.copyWith(
          isLoading: false,
          error: _getErrorMessage(failure),
        );
      },
      (favorites) {
        state = state.copyWith(
          favorites: favorites,
          isLoading: false,
          error: null,
        );
      },
    );
  }

  /// Ajoute un favori
  Future<void> addFavorite(String userId, String animalId) async {
    final result = await _addFavoriteUseCase(userId: userId, animalId: animalId);

    result.fold(
      (failure) {
        state = state.copyWith(error: _getErrorMessage(failure));
      },
      (favorite) {
        final updatedFavorites = [...state.favorites, favorite];
        state = state.copyWith(favorites: updatedFavorites, error: null);
      },
    );
  }

  /// Retire un favori
  Future<void> removeFavorite(String userId, String animalId) async {
    final result = await _removeFavoriteUseCase(userId: userId, animalId: animalId);

    result.fold(
      (failure) {
        state = state.copyWith(error: _getErrorMessage(failure));
      },
      (_) {
        final updatedFavorites =
            state.favorites.where((f) => f.animalId != animalId).toList();
        state = state.copyWith(favorites: updatedFavorites, error: null);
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
