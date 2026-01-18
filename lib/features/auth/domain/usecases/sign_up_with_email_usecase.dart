import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/user_entity.dart';
import '../repositories/auth_repository.dart';

/// Use case pour l'inscription avec email et mot de passe
class SignUpWithEmailUseCase {
  SignUpWithEmailUseCase(this._repository);

  final AuthRepository _repository;

  Future<Either<Failure, UserEntity>> call({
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
