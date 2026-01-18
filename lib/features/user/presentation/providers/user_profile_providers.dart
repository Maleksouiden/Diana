import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/injection_container.dart' as di;
import '../../domain/usecases/get_user_profile_usecase.dart';
import '../../domain/usecases/update_user_profile_usecase.dart';
import '../controllers/user_profile_controller.dart';

/// Provider pour GetCurrentUserProfileUseCase
final getCurrentUserProfileUseCaseProvider =
    Provider<GetCurrentUserProfileUseCase>((ref) {
  return di.sl<GetCurrentUserProfileUseCase>();
});

/// Provider pour UpdateUserProfilePartialUseCase
final updateUserProfilePartialUseCaseProvider =
    Provider<UpdateUserProfilePartialUseCase>((ref) {
  return di.sl<UpdateUserProfilePartialUseCase>();
});

/// Provider pour UserProfileController
final userProfileControllerProvider =
    StateNotifierProvider<UserProfileController, UserProfileState>((ref) {
  return UserProfileController(
    ref.read(getCurrentUserProfileUseCaseProvider),
    ref.read(updateUserProfilePartialUseCaseProvider),
  );
});
