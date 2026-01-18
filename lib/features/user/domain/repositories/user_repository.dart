import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/user_entity.dart';

/// Interface du repository utilisateur
abstract class UserRepository {
  /// Récupère le profil d'un utilisateur par ID
  Future<Either<Failure, UserEntity>> getUserById(String userId);

  /// Récupère le profil de l'utilisateur actuel
  Future<Either<Failure, UserEntity>> getCurrentUserProfile();

  /// Met à jour le profil utilisateur
  Future<Either<Failure, UserEntity>> updateUserProfile(UserEntity user);

  /// Met à jour uniquement certaines informations
  Future<Either<Failure, UserEntity>> updateUserProfilePartial({
    String? name,
    String? bio,
    String? location,
    String? photoUrl,
    List<String>? preferences,
    List<String>? animalIds,
  });

  /// Stream du profil utilisateur (mise à jour en temps réel)
  Stream<Either<Failure, UserEntity?>> watchUserProfile(String userId);
}
