import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/user_entity.dart';
import '../repositories/user_repository.dart';

/// Use case pour mettre à jour le profil utilisateur complet
class UpdateUserProfileUseCase {
  UpdateUserProfileUseCase(this._repository);

  final UserRepository _repository;

  Future<Either<Failure, UserEntity>> call(UserEntity user) {
    return _repository.updateUserProfile(user);
  }
}

/// Use case pour mettre à jour partiellement le profil
class UpdateUserProfilePartialUseCase {
  UpdateUserProfilePartialUseCase(this._repository);

  final UserRepository _repository;

  Future<Either<Failure, UserEntity>> call({
    String? name,
    String? bio,
    String? location,
    String? photoUrl,
    List<String>? preferences,
    List<String>? animalIds,
  }) {
    return _repository.updateUserProfilePartial(
      name: name,
      bio: bio,
      location: location,
      photoUrl: photoUrl,
      preferences: preferences,
      animalIds: animalIds,
    );
  }
}
