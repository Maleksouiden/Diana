import 'package:firebase_auth/firebase_auth.dart';

import '../../core/constants/app_constants.dart';
import '../../core/errors/exceptions.dart';
import '../models/user_model.dart';

/// Source de données distante pour l'authentification (Firebase)
abstract class AuthRemoteDataSource {
  /// Connexion avec email et mot de passe
  Future<UserModel> signInWithEmailAndPassword({
    required String email,
    required String password,
  });

  /// Inscription avec email et mot de passe
  Future<UserModel> signUpWithEmailAndPassword({
    required String email,
    required String password,
    String? name,
  });

  /// Déconnexion
  Future<void> signOut();

  /// Récupération de l'utilisateur actuel
  Future<UserModel?> getCurrentUser();

  /// Stream des changements d'état d'authentification
  Stream<bool> get authStateChanges;
}

/// Implémentation de AuthRemoteDataSource avec Firebase
class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  AuthRemoteDataSourceImpl(this._firebaseAuth);

  final FirebaseAuth _firebaseAuth;

  @override
  Future<UserModel> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      final credential = await _firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      if (credential.user == null) {
        throw const AuthException('User not found after sign in');
      }

      return _firebaseUserToUserModel(credential.user!);
    } on FirebaseAuthException catch (e) {
      throw AuthException(e.message ?? 'Authentication failed');
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<UserModel> signUpWithEmailAndPassword({
    required String email,
    required String password,
    String? name,
  }) async {
    try {
      final credential = await _firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      if (credential.user == null) {
        throw const AuthException('User not created');
      }

      // Mise à jour du nom d'affichage si fourni
      if (name != null) {
        await credential.user!.updateDisplayName(name);
        await credential.user!.reload();
        final updatedUser = _firebaseAuth.currentUser;
        if (updatedUser != null) {
          return _firebaseUserToUserModel(updatedUser);
        }
      }

      return _firebaseUserToUserModel(credential.user!);
    } on FirebaseAuthException catch (e) {
      throw AuthException(e.message ?? 'Registration failed');
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<void> signOut() async {
    try {
      await _firebaseAuth.signOut();
    } catch (e) {
      throw AuthException(e.toString());
    }
  }

  @override
  Future<UserModel?> getCurrentUser() async {
    try {
      final user = _firebaseAuth.currentUser;
      if (user == null) return null;
      return _firebaseUserToUserModel(user);
    } catch (e) {
      throw AuthException(e.toString());
    }
  }

  @override
  Stream<bool> get authStateChanges {
    return _firebaseAuth.authStateChanges().map((user) => user != null);
  }

  /// Conversion d'un FirebaseUser vers UserModel
  UserModel _firebaseUserToUserModel(User user) {
    return UserModel(
      id: user.uid,
      email: user.email ?? '',
      name: user.displayName,
      photoUrl: user.photoURL,
    );
  }
}
