import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/injection_container.dart' as di;
import '../../domain/usecases/like_usecase.dart';

/// Providers pour les use cases de likes
final addLikeUseCaseProvider = Provider<AddLikeUseCase>((ref) {
  return di.sl<AddLikeUseCase>();
});

final removeLikeUseCaseProvider = Provider<RemoveLikeUseCase>((ref) {
  return di.sl<RemoveLikeUseCase>();
});

final hasLikedUseCaseProvider = Provider<HasLikedUseCase>((ref) {
  return di.sl<HasLikedUseCase>();
});

final getLikeCountUseCaseProvider = Provider<GetLikeCountUseCase>((ref) {
  return di.sl<GetLikeCountUseCase>();
});

final getPopularAnimalIdsUseCaseProvider =
    Provider<GetPopularAnimalIdsUseCase>((ref) {
  return di.sl<GetPopularAnimalIdsUseCase>();
});
