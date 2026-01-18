import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/injection_container.dart' as di;
import '../../domain/usecases/comment_usecase.dart';

/// Providers pour les use cases de commentaires
final addCommentUseCaseProvider = Provider<AddCommentUseCase>((ref) {
  return di.sl<AddCommentUseCase>();
});

final updateCommentUseCaseProvider = Provider<UpdateCommentUseCase>((ref) {
  return di.sl<UpdateCommentUseCase>();
});

final deleteCommentUseCaseProvider = Provider<DeleteCommentUseCase>((ref) {
  return di.sl<DeleteCommentUseCase>();
});

final getCommentsByAnimalIdUseCaseProvider =
    Provider<GetCommentsByAnimalIdUseCase>((ref) {
  return di.sl<GetCommentsByAnimalIdUseCase>();
});

final getCommentCountUseCaseProvider = Provider<GetCommentCountUseCase>((ref) {
  return di.sl<GetCommentCountUseCase>();
});
