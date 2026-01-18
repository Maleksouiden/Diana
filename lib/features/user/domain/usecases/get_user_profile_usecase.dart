import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/user_entity.dart';
import '../repositories/user_repository.dart';

/// Use case pour récupérer le profil utilisateur
class GetUserProfileUseCase {
  GetUserProfileUseCase(this._repository);

  final UserRepository _repository;

  Future<Either<Failure, UserEntity>> call(String userId) {
    return _repository.getUserById(userId);
  }
}

/// Use case pour récupérer le profil de l'utilisateur actuel
class GetCurrentUserProfileUseCase {
  GetCurrentUserProfileUseCase(this._repository);

  final UserRepository _repository;

  Future<Either<Failure, UserEntity>> call() {
    return _repository.getCurrentUserProfile();
  }
}
