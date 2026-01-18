import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/injection_container.dart' as di;
import '../../domain/usecases/favorite_usecase.dart';
import '../controllers/favorite_controller.dart';

/// Providers pour les use cases
final addFavoriteUseCaseProvider = Provider<AddFavoriteUseCase>((ref) {
  return di.sl<AddFavoriteUseCase>();
});

final removeFavoriteUseCaseProvider = Provider<RemoveFavoriteUseCase>((ref) {
  return di.sl<RemoveFavoriteUseCase>();
});

final getFavoritesByUserIdUseCaseProvider =
    Provider<GetFavoritesByUserIdUseCase>((ref) {
  return di.sl<GetFavoritesByUserIdUseCase>();
});

/// Provider pour FavoriteController
final favoriteControllerProvider =
    StateNotifierProvider<FavoriteController, FavoriteState>((ref) {
  return FavoriteController(
    ref.read(addFavoriteUseCaseProvider),
    ref.read(removeFavoriteUseCaseProvider),
    ref.read(getFavoritesByUserIdUseCaseProvider),
  );
});
