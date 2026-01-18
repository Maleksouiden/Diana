import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/errors/exceptions.dart';
import '../models/favorite_model.dart';

/// Interface de la source de données distante pour les favoris
abstract class FavoriteRemoteDataSource {
  Future<FavoriteModel> addFavorite({required String userId, required String animalId});
  Future<void> removeFavorite({required String userId, required String animalId});
  Future<bool> isFavorite({required String userId, required String animalId});
  Future<List<FavoriteModel>> getFavoritesByUserId(String userId);
  Stream<List<FavoriteModel>> watchFavoritesByUserId(String userId);
}

/// Implémentation avec Firestore
class FavoriteRemoteDataSourceImpl implements FavoriteRemoteDataSource {
  FavoriteRemoteDataSourceImpl(
    this._firestore,
    this._firebaseAuth,
  );

  final FirebaseFirestore _firestore;
  final FirebaseAuth _firebaseAuth;

  CollectionReference<Map<String, dynamic>> get _favoritesCollection =>
      _firestore.collection(AppConstants.favoritesCollection);

  @override
  Future<FavoriteModel> addFavorite({
    required String userId,
    required String animalId,
  }) async {
    try {
      final currentUser = _firebaseAuth.currentUser;
      if (currentUser == null || currentUser.uid != userId) {
        throw const ServerException('Not authorized');
      }

      // Vérifier si déjà en favoris
      final exists = await isFavorite(userId: userId, animalId: animalId);
      if (exists) {
        // Retourner l'existant
        final query = await _favoritesCollection
            .where('userId', isEqualTo: userId)
            .where('animalId', isEqualTo: animalId)
            .limit(1)
            .get();
        return FavoriteModel.fromFirestore(query.docs.first);
      }

      final data = {
        'userId': userId,
        'animalId': animalId,
        'createdAt': FieldValue.serverTimestamp(),
      };

      final docRef = await _favoritesCollection.add(data);
      final doc = await docRef.get();
      return FavoriteModel.fromFirestore(doc);
    } on FirebaseException catch (e) {
      throw ServerException('Failed to add favorite: ${e.message}');
    } catch (e) {
      if (e is ServerException) rethrow;
      throw ServerException(e.toString());
    }
  }

  @override
  Future<void> removeFavorite({
    required String userId,
    required String animalId,
  }) async {
    try {
      final currentUser = _firebaseAuth.currentUser;
      if (currentUser == null || currentUser.uid != userId) {
        throw const ServerException('Not authorized');
      }

      final query = await _favoritesCollection
          .where('userId', isEqualTo: userId)
          .where('animalId', isEqualTo: animalId)
          .limit(1)
          .get();

      if (query.docs.isEmpty) {
        throw const ServerException('Favorite not found');
      }

      await _favoritesCollection.doc(query.docs.first.id).delete();
    } on FirebaseException catch (e) {
      throw ServerException('Failed to remove favorite: ${e.message}');
    } catch (e) {
      if (e is ServerException) rethrow;
      throw ServerException(e.toString());
    }
  }

  @override
  Future<bool> isFavorite({
    required String userId,
    required String animalId,
  }) async {
    try {
      final query = await _favoritesCollection
          .where('userId', isEqualTo: userId)
          .where('animalId', isEqualTo: animalId)
          .limit(1)
          .get();

      return query.docs.isNotEmpty;
    } on FirebaseException catch (e) {
      throw ServerException('Failed to check favorite: ${e.message}');
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<List<FavoriteModel>> getFavoritesByUserId(String userId) async {
    try {
      final querySnapshot = await _favoritesCollection
          .where('userId', isEqualTo: userId)
          .orderBy('createdAt', descending: true)
          .get();

      return querySnapshot.docs
          .map((doc) => FavoriteModel.fromFirestore(doc))
          .toList();
    } on FirebaseException catch (e) {
      throw ServerException('Failed to get favorites: ${e.message}');
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Stream<List<FavoriteModel>> watchFavoritesByUserId(String userId) {
    try {
      return _favoritesCollection
          .where('userId', isEqualTo: userId)
          .orderBy('createdAt', descending: true)
          .snapshots()
          .map((snapshot) => snapshot.docs
              .map((doc) => FavoriteModel.fromFirestore(doc))
              .toList());
    } catch (e) {
      throw ServerException('Failed to watch favorites: $e');
    }
  }
}
