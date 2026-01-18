import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/errors/failures.dart';
import '../../domain/entities/adoption_entity.dart';
import '../../domain/usecases/adoption_request_usecase.dart';
import '../../domain/usecases/create_adoption_usecase.dart';
import '../../domain/usecases/get_adoption_usecase.dart';

/// État de la gestion des adoptions
class AdoptionState {
  const AdoptionState({
    this.adoptions = const [],
    this.currentAdoption,
    this.requests = const [],
    this.isLoading = false,
    this.isCreating = false,
    this.isSendingRequest = false,
    this.error,
  });

  final List<AdoptionEntity> adoptions;
  final AdoptionEntity? currentAdoption;
  final List<AdoptionRequestEntity> requests;
  final bool isLoading;
  final bool isCreating;
  final bool isSendingRequest;
  final String? error;

  AdoptionState copyWith({
    List<AdoptionEntity>? adoptions,
    AdoptionEntity? currentAdoption,
    List<AdoptionRequestEntity>? requests,
    bool? isLoading,
    bool? isCreating,
    bool? isSendingRequest,
    String? error,
    bool clearError = false,
  }) {
    return AdoptionState(
      adoptions: adoptions ?? this.adoptions,
      currentAdoption: currentAdoption ?? this.currentAdoption,
      requests: requests ?? this.requests,
      isLoading: isLoading ?? this.isLoading,
      isCreating: isCreating ?? this.isCreating,
      isSendingRequest: isSendingRequest ?? this.isSendingRequest,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

/// Controller pour la gestion des adoptions
class AdoptionController extends StateNotifier<AdoptionState> {
  AdoptionController(
    this._getOpenAdoptionsUseCase,
    this._getAdoptionByIdUseCase,
    this._createAdoptionUseCase,
    this._createAdoptionRequestUseCase,
    this._getRequestsByAdoptionIdUseCase,
  ) : super(const AdoptionState());

  final GetOpenAdoptionsUseCase _getOpenAdoptionsUseCase;
  final GetAdoptionByIdUseCase _getAdoptionByIdUseCase;
  final CreateAdoptionUseCase _createAdoptionUseCase;
  final CreateAdoptionRequestUseCase _createAdoptionRequestUseCase;
  final GetRequestsByAdoptionIdUseCase _getRequestsByAdoptionIdUseCase;

  /// Charge toutes les annonces ouvertes
  Future<void> loadOpenAdoptions() async {
    state = state.copyWith(isLoading: true, clearError: true);

    final result = await _getOpenAdoptionsUseCase();

    result.fold(
      (failure) {
        state = state.copyWith(
          isLoading: false,
          error: _getErrorMessage(failure),
        );
      },
      (adoptions) {
        state = state.copyWith(
          adoptions: adoptions,
          isLoading: false,
          error: null,
        );
      },
    );
  }

  /// Charge une annonce par ID
  Future<void> loadAdoption(String adoptionId) async {
    state = state.copyWith(isLoading: true, clearError: true);

    final result = await _getAdoptionByIdUseCase(adoptionId);

    result.fold(
      (failure) {
        state = state.copyWith(
          isLoading: false,
          error: _getErrorMessage(failure),
        );
      },
      (adoption) {
        state = state.copyWith(
          currentAdoption: adoption,
          isLoading: false,
          error: null,
        );
        // Charger les demandes pour cette annonce
        _loadRequests(adoptionId);
      },
    );
  }

  /// Charge les demandes d'une annonce
  Future<void> _loadRequests(String adoptionId) async {
    final result = await _getRequestsByAdoptionIdUseCase(adoptionId);

    result.fold(
      (failure) {
        // Ne pas bloquer si erreur sur les demandes
      },
      (requests) {
        state = state.copyWith(requests: requests);
      },
    );
  }

  /// Crée une annonce d'adoption
  Future<void> createAdoption(AdoptionEntity adoption) async {
    state = state.copyWith(isCreating: true, clearError: true);

    final result = await _createAdoptionUseCase(adoption);

    result.fold(
      (failure) {
        state = state.copyWith(
          isCreating: false,
          error: _getErrorMessage(failure),
        );
      },
      (createdAdoption) {
        final updatedAdoptions = [...state.adoptions, createdAdoption];
        state = state.copyWith(
          adoptions: updatedAdoptions,
          isCreating: false,
          error: null,
        );
      },
    );
  }

  /// Envoie une demande d'adoption
  Future<void> sendAdoptionRequest(AdoptionRequestEntity request) async {
    state = state.copyWith(isSendingRequest: true, clearError: true);

    final result = await _createAdoptionRequestUseCase(request);

    result.fold(
      (failure) {
        state = state.copyWith(
          isSendingRequest: false,
          error: _getErrorMessage(failure),
        );
      },
      (createdRequest) {
        final updatedRequests = [...state.requests, createdRequest];
        state = state.copyWith(
          requests: updatedRequests,
          isSendingRequest: false,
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
