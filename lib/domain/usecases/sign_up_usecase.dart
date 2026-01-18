import 'package:dartz/dartz.dart';

import '../../core/errors/failures.dart';
import '../entities/user.dart';
import '../repositories/auth_repository.dart';

/// Use case pour l'inscription d'un utilisateur
class SignUpUseCase {
  SignUpUseCase(this._repository);

  final AuthRepository _repository;

  Future<Either<Failure, User>> call({
    required String email,
    required String password,
    String? name,
  }) {
    return _repository.signUpWithEmailAndPassword(
      email: email,
      password: password,
      name: name,
    );
  }
}
