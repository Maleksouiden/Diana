import 'package:firebase_auth/firebase_auth.dart';

import '../../../../core/errors/exceptions.dart';
import '../models/user_model.dart';

/// Interface de la source de données distante pour l'authentification
abstract class AuthRemoteDataSource {
  Future<UserModel> signInWithEmailAndPassword({
    required String email,
    required String password,
  });

  Future<UserModel> signUpWithEmailAndPassword({
    required String email,
    required String password,
    String? name,
  });

  Future<UserModel> signInWithGoogle();
  Future<UserModel> signInWithFacebook();
  Future<UserModel> signInWithApple();

  Future<void> signOut();
  Future<UserModel?> getCurrentUser();
  Stream<UserModel?> get authStateChanges;

  Future<void> sendEmailVerification();
  Future<void> sendPasswordResetEmail(String email);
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
      throw AuthException(_getFirebaseErrorMessage(e.code));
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
      if (name != null && name.isNotEmpty) {
        await credential.user!.updateDisplayName(name);
        await credential.user!.reload();
        final updatedUser = _firebaseAuth.currentUser;
        if (updatedUser != null) {
          return _firebaseUserToUserModel(updatedUser);
        }
      }

      return _firebaseUserToUserModel(credential.user!);
    } on FirebaseAuthException catch (e) {
      throw AuthException(_getFirebaseErrorMessage(e.code));
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<UserModel> signInWithGoogle() async {
    try {
      // TODO: Implémenter avec google_sign_in package
      // final GoogleSignIn googleSignIn = GoogleSignIn();
      // final GoogleSignInAccount? googleUser = await googleSignIn.signIn();
      // if (googleUser == null) throw const AuthException('Google sign in cancelled');
      // final GoogleSignInAuthentication googleAuth = await googleUser.authentication;
      // final credential = GoogleAuthProvider.credential(
      //   accessToken: googleAuth.accessToken,
      //   idToken: googleAuth.idToken,
      // );
      // final userCredential = await _firebaseAuth.signInWithCredential(credential);
      // if (userCredential.user == null) throw const AuthException('User not found');
      // return _firebaseUserToUserModel(userCredential.user!);
      throw const AuthException('Google sign in not implemented yet');
    } catch (e) {
      if (e is AuthException) rethrow;
      throw AuthException(e.toString());
    }
  }

  @override
  Future<UserModel> signInWithFacebook() async {
    try {
      // TODO: Implémenter avec flutter_facebook_auth package
      // final LoginResult result = await FacebookAuth.instance.login();
      // if (result.status != LoginStatus.success) {
      //   throw const AuthException('Facebook sign in failed');
      // }
      // final OAuthCredential credential = FacebookAuthProvider.credential(
      //   result.accessToken!.tokenString,
      // );
      // final userCredential = await _firebaseAuth.signInWithCredential(credential);
      // if (userCredential.user == null) throw const AuthException('User not found');
      // return _firebaseUserToUserModel(userCredential.user!);
      throw const AuthException('Facebook sign in not implemented yet');
    } catch (e) {
      if (e is AuthException) rethrow;
      throw AuthException(e.toString());
    }
  }

  @override
  Future<UserModel> signInWithApple() async {
    try {
      // TODO: Implémenter avec sign_in_with_apple package
      // final appleCredential = await SignInWithApple.getAppleIDCredential(
      //   scopes: [AppleIDAuthorizationScopes.email, AppleIDAuthorizationScopes.fullName],
      // );
      // final oauthCredential = OAuthProvider("apple.com").credential(
      //   idToken: appleCredential.identityToken,
      //   accessToken: appleCredential.authorizationCode,
      // );
      // final userCredential = await _firebaseAuth.signInWithCredential(oauthCredential);
      // if (userCredential.user == null) throw const AuthException('User not found');
      // return _firebaseUserToUserModel(userCredential.user!);
      throw const AuthException('Apple sign in not implemented yet');
    } catch (e) {
      if (e is AuthException) rethrow;
      throw AuthException(e.toString());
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
  Stream<UserModel?> get authStateChanges {
    return _firebaseAuth.authStateChanges().map((user) {
      if (user == null) return null;
      return _firebaseUserToUserModel(user);
    });
  }

  @override
  Future<void> sendEmailVerification() async {
    try {
      final user = _firebaseAuth.currentUser;
      if (user == null) {
        throw const AuthException('No user logged in');
      }
      await user.sendEmailVerification();
    } on FirebaseAuthException catch (e) {
      throw AuthException(_getFirebaseErrorMessage(e.code));
    } catch (e) {
      throw AuthException(e.toString());
    }
  }

  @override
  Future<void> sendPasswordResetEmail(String email) async {
    try {
      await _firebaseAuth.sendPasswordResetEmail(email: email);
    } on FirebaseAuthException catch (e) {
      throw AuthException(_getFirebaseErrorMessage(e.code));
    } catch (e) {
      throw AuthException(e.toString());
    }
  }

  /// Conversion d'un FirebaseUser vers UserModel
  UserModel _firebaseUserToUserModel(User user) {
    return UserModel(
      id: user.uid,
      email: user.email ?? '',
      name: user.displayName,
      photoUrl: user.photoURL,
      phoneNumber: user.phoneNumber,
      isEmailVerified: user.emailVerified,
    );
  }

  /// Conversion des codes d'erreur Firebase en messages lisibles
  String _getFirebaseErrorMessage(String code) {
    switch (code) {
      case 'user-not-found':
        return 'Aucun utilisateur trouvé avec cet email';
      case 'wrong-password':
        return 'Mot de passe incorrect';
      case 'email-already-in-use':
        return 'Cet email est déjà utilisé';
      case 'weak-password':
        return 'Le mot de passe est trop faible';
      case 'invalid-email':
        return 'Email invalide';
      case 'user-disabled':
        return 'Ce compte utilisateur a été désactivé';
      case 'too-many-requests':
        return 'Trop de tentatives. Réessayez plus tard';
      case 'operation-not-allowed':
        return 'Cette opération n\'est pas autorisée';
      default:
        return 'Une erreur est survenue: $code';
    }
  }
}
