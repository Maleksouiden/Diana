import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/user_entity.dart';

/// Interface du repository d'authentification
abstract class AuthRepository {
  /// Connexion avec email et mot de passe
  Future<Either<Failure, UserEntity>> signInWithEmailAndPassword({
    required String email,
    required String password,
  });

  /// Inscription avec email et mot de passe
  Future<Either<Failure, UserEntity>> signUpWithEmailAndPassword({
    required String email,
    required String password,
    String? name,
  });

  /// Connexion avec Google
  Future<Either<Failure, UserEntity>> signInWithGoogle();

  /// Connexion avec Facebook
  Future<Either<Failure, UserEntity>> signInWithFacebook();

  /// Connexion avec Apple
  Future<Either<Failure, UserEntity>> signInWithApple();

  /// Déconnexion
  Future<Either<Failure, void>> signOut();

  /// Récupération de l'utilisateur actuel
  Future<Either<Failure, UserEntity?>> getCurrentUser();

  /// Stream des changements d'état d'authentification
  Stream<UserEntity?> get authStateChanges;

  /// Envoi d'un email de vérification
  Future<Either<Failure, void>> sendEmailVerification();

  /// Réinitialisation du mot de passe
  Future<Either<Failure, void>> sendPasswordResetEmail(String email);
}
