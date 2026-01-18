import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/errors/exceptions.dart';
import '../models/like_model.dart';

/// Interface de la source de données distante pour les likes
abstract class LikeRemoteDataSource {
  Future<LikeModel> addLike({required String animalId, required String userId});
  Future<void> removeLike({required String animalId, required String userId});
  Future<bool> hasLiked({required String animalId, required String userId});
  Future<int> getLikeCount(String animalId);
  Stream<int> watchLikeCount(String animalId);
  Future<List<String>> getPopularAnimalIds({int limit = 10});
}

/// Implémentation avec Firestore
class LikeRemoteDataSourceImpl implements LikeRemoteDataSource {
  LikeRemoteDataSourceImpl(
    this._firestore,
    this._firebaseAuth,
  );

  final FirebaseFirestore _firestore;
  final FirebaseAuth _firebaseAuth;

  CollectionReference<Map<String, dynamic>> get _likesCollection =>
      _firestore.collection(AppConstants.likesCollection);

  @override
  Future<LikeModel> addLike({
    required String animalId,
    required String userId,
  }) async {
    try {
      final currentUser = _firebaseAuth.currentUser;
      if (currentUser == null || currentUser.uid != userId) {
        throw const ServerException('Not authorized');
      }

      // Vérifier si déjà liké
      final hasLiked = await this.hasLiked(animalId: animalId, userId: userId);
      if (hasLiked) {
        final query = await _likesCollection
            .where('animalId', isEqualTo: animalId)
            .where('userId', isEqualTo: userId)
            .limit(1)
            .get();
        return LikeModel.fromFirestore(query.docs.first);
      }

      final data = {
        'animalId': animalId,
        'userId': userId,
        'createdAt': FieldValue.serverTimestamp(),
      };

      final docRef = await _likesCollection.add(data);
      final doc = await docRef.get();
      return LikeModel.fromFirestore(doc);
    } on FirebaseException catch (e) {
      throw ServerException('Failed to add like: ${e.message}');
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<void> removeLike({
    required String animalId,
    required String userId,
  }) async {
    try {
      final currentUser = _firebaseAuth.currentUser;
      if (currentUser == null || currentUser.uid != userId) {
        throw const ServerException('Not authorized');
      }

      final query = await _likesCollection
          .where('animalId', isEqualTo: animalId)
          .where('userId', isEqualTo: userId)
          .limit(1)
          .get();

      if (query.docs.isEmpty) {
        throw const ServerException('Like not found');
      }

      await _likesCollection.doc(query.docs.first.id).delete();
    } on FirebaseException catch (e) {
      throw ServerException('Failed to remove like: ${e.message}');
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<bool> hasLiked({
    required String animalId,
    required String userId,
  }) async {
    try {
      final query = await _likesCollection
          .where('animalId', isEqualTo: animalId)
          .where('userId', isEqualTo: userId)
          .limit(1)
          .get();

      return query.docs.isNotEmpty;
    } on FirebaseException catch (e) {
      throw ServerException('Failed to check like: ${e.message}');
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<int> getLikeCount(String animalId) async {
    try {
      final query = await _likesCollection
          .where('animalId', isEqualTo: animalId)
          .count()
          .get();

      return query.count ?? 0;
    } on FirebaseException catch (e) {
      throw ServerException('Failed to get like count: ${e.message}');
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Stream<int> watchLikeCount(String animalId) {
    try {
      return _likesCollection
          .where('animalId', isEqualTo: animalId)
          .snapshots()
          .map((snapshot) => snapshot.docs.length);
    } catch (e) {
      throw ServerException('Failed to watch like count: $e');
    }
  }

  @override
  Future<List<String>> getPopularAnimalIds({int limit = 10}) async {
    try {
      // Récupérer tous les likes groupés par animalId
      final allLikes = await _likesCollection.get();

      // Compter les likes par animal
      final likeCounts = <String, int>{};
      for (final doc in allLikes.docs) {
        final animalId = doc.data()['animalId'] as String;
        likeCounts[animalId] = (likeCounts[animalId] ?? 0) + 1;
      }

      // Trier par nombre de likes décroissant
      final sortedEntries = likeCounts.entries.toList()
        ..sort((a, b) => b.value.compareTo(a.value));

      // Retourner les IDs des animaux les plus populaires
      return sortedEntries.take(limit).map((e) => e.key).toList();
    } on FirebaseException catch (e) {
      throw ServerException('Failed to get popular animals: ${e.message}');
    } catch (e) {
      throw ServerException(e.toString());
    }
  }
}
