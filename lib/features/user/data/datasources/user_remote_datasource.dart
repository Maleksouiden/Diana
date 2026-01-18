import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/errors/exceptions.dart';
import '../models/user_model.dart';

/// Interface de la source de données distante pour les utilisateurs
abstract class UserRemoteDataSource {
  Future<UserModel> getUserById(String userId);
  Future<UserModel> getCurrentUserProfile();
  Future<UserModel> updateUserProfile(UserModel user);
  Future<UserModel> updateUserProfilePartial(Map<String, dynamic> updates);
  Stream<UserModel?> watchUserProfile(String userId);
}

/// Implémentation avec Firestore
class UserRemoteDataSourceImpl implements UserRemoteDataSource {
  UserRemoteDataSourceImpl(
    this._firestore,
    this._firebaseAuth,
  );

  final FirebaseFirestore _firestore;
  final FirebaseAuth _firebaseAuth;

  CollectionReference<Map<String, dynamic>> get _usersCollection =>
      _firestore.collection(AppConstants.usersCollection);

  @override
  Future<UserModel> getUserById(String userId) async {
    try {
      final doc = await _usersCollection.doc(userId).get();

      if (!doc.exists) {
        throw const ServerException('User not found');
      }

      return UserModel.fromFirestore(doc);
    } on FirebaseException catch (e) {
      throw ServerException('Failed to get user: ${e.message}');
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<UserModel> getCurrentUserProfile() async {
    try {
      final currentUser = _firebaseAuth.currentUser;
      if (currentUser == null) {
        throw const ServerException('No authenticated user');
      }

      return getUserById(currentUser.uid);
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<UserModel> updateUserProfile(UserModel user) async {
    try {
      final currentUser = _firebaseAuth.currentUser;
      if (currentUser == null) {
        throw const ServerException('No authenticated user');
      }

      // Vérifier que l'utilisateur modifie bien son propre profil
      if (user.id != currentUser.uid) {
        throw const ServerException('Cannot update another user profile');
      }

      final updates = user.toFirestore();
      updates['updatedAt'] = FieldValue.serverTimestamp();

      await _usersCollection.doc(user.id).set(
            updates,
            SetOptions(merge: true),
          );

      return getUserById(user.id);
    } on FirebaseException catch (e) {
      throw ServerException('Failed to update user: ${e.message}');
    } catch (e) {
      if (e is ServerException) rethrow;
      throw ServerException(e.toString());
    }
  }

  @override
  Future<UserModel> updateUserProfilePartial(Map<String, dynamic> updates) async {
    try {
      final currentUser = _firebaseAuth.currentUser;
      if (currentUser == null) {
        throw const ServerException('No authenticated user');
      }

      // Ajouter updatedAt
      final updateData = Map<String, dynamic>.from(updates);
      updateData['updatedAt'] = FieldValue.serverTimestamp();

      await _usersCollection.doc(currentUser.uid).update(updateData);

      return getUserById(currentUser.uid);
    } on FirebaseException catch (e) {
      throw ServerException('Failed to update user: ${e.message}');
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Stream<UserModel?> watchUserProfile(String userId) {
    try {
      return _usersCollection.doc(userId).snapshots().map((doc) {
        if (!doc.exists) {
          return null;
        }
        return UserModel.fromFirestore(doc);
      });
    } catch (e) {
      throw ServerException('Failed to watch user: $e');
    }
  }
}
