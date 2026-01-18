import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/errors/failures.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/usecases/get_user_profile_usecase.dart';
import '../../domain/usecases/update_user_profile_usecase.dart';

/// État du profil utilisateur
class UserProfileState {
  const UserProfileState({
    this.user,
    this.isLoading = false,
    this.error,
    this.isUpdating = false,
  });

  final UserEntity? user;
  final bool isLoading;
  final String? error;
  final bool isUpdating;

  UserProfileState copyWith({
    UserEntity? user,
    bool? isLoading,
    String? error,
    bool? isUpdating,
    bool clearError = false,
  }) {
    return UserProfileState(
      user: user ?? this.user,
      isLoading: isLoading ?? this.isLoading,
      error: clearError ? null : (error ?? this.error),
      isUpdating: isUpdating ?? this.isUpdating,
    );
  }
}

/// Controller pour le profil utilisateur
class UserProfileController extends StateNotifier<UserProfileState> {
  UserProfileController(
    this._getCurrentUserProfileUseCase,
    this._updateUserProfilePartialUseCase,
  ) : super(const UserProfileState());

  final GetCurrentUserProfileUseCase _getCurrentUserProfileUseCase;
  final UpdateUserProfilePartialUseCase _updateUserProfilePartialUseCase;

  /// Charge le profil de l'utilisateur actuel
  Future<void> loadCurrentUserProfile() async {
    state = state.copyWith(isLoading: true, clearError: true);

    final result = await _getCurrentUserProfileUseCase();

    result.fold(
      (failure) {
        state = state.copyWith(
          isLoading: false,
          error: _getErrorMessage(failure),
        );
      },
      (user) {
        state = state.copyWith(
          user: user,
          isLoading: false,
          error: null,
        );
      },
    );
  }

  /// Met à jour le profil partiellement
  Future<void> updateProfile({
    String? name,
    String? bio,
    String? location,
    String? photoUrl,
    List<UserPreference>? preferences,
  }) async {
    state = state.copyWith(isUpdating: true, clearError: true);

    final result = await _updateUserProfilePartialUseCase(
      name: name,
      bio: bio,
      location: location,
      photoUrl: photoUrl,
      preferences: preferences?.map((p) => _preferenceToString(p)).toList(),
    );

    result.fold(
      (failure) {
        state = state.copyWith(
          isUpdating: false,
          error: _getErrorMessage(failure),
        );
      },
      (user) {
        state = state.copyWith(
          user: user,
          isUpdating: false,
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

  /// Conversion UserPreference en String pour Firestore
  String _preferenceToString(UserPreference preference) {
    switch (preference) {
      case UserPreference.adoption:
        return 'adoption';
      case UserPreference.meeting:
        return 'meeting';
      case UserPreference.walk:
        return 'walk';
    }
  }
}
