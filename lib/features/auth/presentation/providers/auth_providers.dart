import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/injection_container.dart' as di;
import '../../domain/usecases/get_current_user_usecase.dart';
import '../../domain/usecases/sign_in_with_apple_usecase.dart';
import '../../domain/usecases/sign_in_with_email_usecase.dart';
import '../../domain/usecases/sign_in_with_facebook_usecase.dart';
import '../../domain/usecases/sign_in_with_google_usecase.dart';
import '../../domain/usecases/sign_out_usecase.dart';
import '../../domain/usecases/sign_up_with_email_usecase.dart';
import '../controllers/auth_controller.dart';

/// Provider pour SignInWithEmailUseCase
final signInWithEmailUseCaseProvider = Provider<SignInWithEmailUseCase>((ref) {
  return di.sl<SignInWithEmailUseCase>();
});

/// Provider pour SignUpWithEmailUseCase
final signUpWithEmailUseCaseProvider = Provider<SignUpWithEmailUseCase>((ref) {
  return di.sl<SignUpWithEmailUseCase>();
});

/// Provider pour SignInWithGoogleUseCase
final signInWithGoogleUseCaseProvider = Provider<SignInWithGoogleUseCase>((ref) {
  return di.sl<SignInWithGoogleUseCase>();
});

/// Provider pour SignInWithFacebookUseCase
final signInWithFacebookUseCaseProvider =
    Provider<SignInWithFacebookUseCase>((ref) {
  return di.sl<SignInWithFacebookUseCase>();
});

/// Provider pour SignInWithAppleUseCase
final signInWithAppleUseCaseProvider = Provider<SignInWithAppleUseCase>((ref) {
  return di.sl<SignInWithAppleUseCase>();
});

/// Provider pour SignOutUseCase
final signOutUseCaseProvider = Provider<SignOutUseCase>((ref) {
  return di.sl<SignOutUseCase>();
});

/// Provider pour GetCurrentUserUseCase
final getCurrentUserUseCaseProvider = Provider<GetCurrentUserUseCase>((ref) {
  return di.sl<GetCurrentUserUseCase>();
});

/// Provider pour AuthController
final authControllerProvider =
    StateNotifierProvider<AuthController, AuthState>((ref) {
  return AuthController(
    ref.read(signInWithEmailUseCaseProvider),
    ref.read(signUpWithEmailUseCaseProvider),
    ref.read(signInWithGoogleUseCaseProvider),
    ref.read(signInWithFacebookUseCaseProvider),
    ref.read(signInWithAppleUseCaseProvider),
    ref.read(signOutUseCaseProvider),
    ref.read(getCurrentUserUseCaseProvider),
  );
});
