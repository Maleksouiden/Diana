import 'package:dartz/dartz.dart';

import '../../core/errors/failures.dart';
import '../entities/user.dart';

/// Interface du repository d'authentification
abstract class AuthRepository {
  /// Connexion avec email et mot de passe
  Future<Either<Failure, User>> signInWithEmailAndPassword({
    required String email,
    required String password,
  });

  /// Inscription avec email et mot de passe
  Future<Either<Failure, User>> signUpWithEmailAndPassword({
    required String email,
    required String password,
    String? name,
  });

  /// Déconnexion
  Future<Either<Failure, void>> signOut();

  /// Récupération de l'utilisateur actuel
  Future<Either<Failure, User?>> getCurrentUser();

  /// Vérification si l'utilisateur est connecté
  Stream<bool> get authStateChanges;
}
