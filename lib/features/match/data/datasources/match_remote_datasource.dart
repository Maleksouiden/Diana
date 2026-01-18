import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/errors/exceptions.dart';
import '../../domain/entities/match_entity.dart';
import '../models/match_model.dart';

/// Interface de la source de données distante pour les matches
abstract class MatchRemoteDataSource {
  Future<MatchModel> swipe({
    required String userId,
    required String animalId,
    required String targetUserId,
    required String targetAnimalId,
    required SwipeType swipeType,
  });

  Future<bool> checkMatch({
    required String userId,
    required String targetUserId,
    required String animalId,
    required String targetAnimalId,
  });

  Future<List<MatchModel>> getMatchesByUserId(String userId);
  Future<List<MatchModel>> getSwipesByUserId(String userId);
  Future<void> deleteMatch(String matchId);
}

/// Implémentation avec Firestore
class MatchRemoteDataSourceImpl implements MatchRemoteDataSource {
  MatchRemoteDataSourceImpl(
    this._firestore,
    this._firebaseAuth,
  );

  final FirebaseFirestore _firestore;
  final FirebaseAuth _firebaseAuth;

  CollectionReference<Map<String, dynamic>> get _matchesCollection =>
      _firestore.collection(AppConstants.matchesCollection);

  @override
  Future<MatchModel> swipe({
    required String userId,
    required String animalId,
    required String targetUserId,
    required String targetAnimalId,
    required SwipeType swipeType,
  }) async {
    try {
      final currentUser = _firebaseAuth.currentUser;
      if (currentUser == null) {
        throw const ServerException('No authenticated user');
      }

      if (userId != currentUser.uid) {
        throw const ServerException('Cannot swipe for another user');
      }

      final data = {
        'userId': userId,
        'animalId': animalId,
        'targetUserId': targetUserId,
        'targetAnimalId': targetAnimalId,
        'swipeType': swipeType == SwipeType.like ? 'like' : 'pass',
        'createdAt': FieldValue.serverTimestamp(),
      };

      final docRef = await _matchesCollection.add(data);

      // Vérifier si c'est un match (like mutuel)
      if (swipeType == SwipeType.like) {
        final isMatch = await checkMatch(
          userId: userId,
          targetUserId: targetUserId,
          animalId: animalId,
          targetAnimalId: targetAnimalId,
        );

        if (isMatch) {
          // Mettre à jour les deux documents avec matchedAt
          await _matchesCollection.doc(docRef.id).update({
            'matchedAt': FieldValue.serverTimestamp(),
          });

          // Trouver et mettre à jour le swipe inverse
          final reverseQuery = await _matchesCollection
              .where('userId', isEqualTo: targetUserId)
              .where('targetUserId', isEqualTo: userId)
              .where('animalId', isEqualTo: targetAnimalId)
              .where('targetAnimalId', isEqualTo: animalId)
              .where('swipeType', isEqualTo: 'like')
              .limit(1)
              .get();

          if (reverseQuery.docs.isNotEmpty) {
            await _matchesCollection
                .doc(reverseQuery.docs.first.id)
                .update({'matchedAt': FieldValue.serverTimestamp()});
          }
        }
      }

      final doc = await _matchesCollection.doc(docRef.id).get();
      return MatchModel.fromFirestore(doc);
    } on FirebaseException catch (e) {
      throw ServerException('Failed to swipe: ${e.message}');
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<bool> checkMatch({
    required String userId,
    required String targetUserId,
    required String animalId,
    required String targetAnimalId,
  }) async {
    try {
      // Vérifier si le target a déjà liké cet animal
      final reverseQuery = await _matchesCollection
          .where('userId', isEqualTo: targetUserId)
          .where('targetUserId', isEqualTo: userId)
          .where('animalId', isEqualTo: targetAnimalId)
          .where('targetAnimalId', isEqualTo: animalId)
          .where('swipeType', isEqualTo: 'like')
          .limit(1)
          .get();

      return reverseQuery.docs.isNotEmpty;
    } on FirebaseException catch (e) {
      throw ServerException('Failed to check match: ${e.message}');
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<List<MatchModel>> getMatchesByUserId(String userId) async {
    try {
      final querySnapshot = await _matchesCollection
          .where('userId', isEqualTo: userId)
          .where('swipeType', isEqualTo: 'like')
          .where('matchedAt', isNotEqualTo: null)
          .get();

      return querySnapshot.docs
          .map((doc) => MatchModel.fromFirestore(doc))
          .toList();
    } on FirebaseException catch (e) {
      throw ServerException('Failed to get matches: ${e.message}');
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<List<MatchModel>> getSwipesByUserId(String userId) async {
    try {
      final querySnapshot =
          await _matchesCollection.where('userId', isEqualTo: userId).get();

      return querySnapshot.docs
          .map((doc) => MatchModel.fromFirestore(doc))
          .toList();
    } on FirebaseException catch (e) {
      throw ServerException('Failed to get swipes: ${e.message}');
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<void> deleteMatch(String matchId) async {
    try {
      await _matchesCollection.doc(matchId).delete();
    } on FirebaseException catch (e) {
      throw ServerException('Failed to delete match: ${e.message}');
    } catch (e) {
      throw ServerException(e.toString());
    }
  }
}
