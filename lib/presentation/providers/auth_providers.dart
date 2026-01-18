import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/di/injection_container.dart' as di;
import '../../domain/usecases/sign_in_usecase.dart';
import '../../domain/usecases/sign_up_usecase.dart';
import '../viewmodels/auth_viewmodel.dart';

/// Provider pour SignInUseCase
final signInUseCaseProvider = Provider<SignInUseCase>((ref) {
  return di.sl<SignInUseCase>();
});

/// Provider pour SignUpUseCase
final signUpUseCaseProvider = Provider<SignUpUseCase>((ref) {
  return di.sl<SignUpUseCase>();
});

/// Provider pour AuthViewModel
final authViewModelProvider =
    StateNotifierProvider<AuthViewModel, AuthState>((ref) {
  return AuthViewModel(
    ref.read(signInUseCaseProvider),
    ref.read(signUpUseCaseProvider),
  );
});
