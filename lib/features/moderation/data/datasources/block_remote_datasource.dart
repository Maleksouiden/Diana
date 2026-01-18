import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/errors/exceptions.dart';
import '../models/block_model.dart';

/// Interface de la source de données distante pour les blocages
abstract class BlockRemoteDataSource {
  Future<BlockModel> blockUser({
    required String blockerId,
    required String blockedId,
    String? reason,
  });
  Future<void> unblockUser({
    required String blockerId,
    required String blockedId,
  });
  Future<bool> isBlocked({
    required String blockerId,
    required String blockedId,
  });
  Future<List<BlockModel>> getBlockedUsers(String blockerId);
  Future<bool> areMutuallyBlocked({
    required String userId1,
    required String userId2,
  });
}

/// Implémentation avec Firestore
class BlockRemoteDataSourceImpl implements BlockRemoteDataSource {
  BlockRemoteDataSourceImpl(
    this._firestore,
    this._firebaseAuth,
  );

  final FirebaseFirestore _firestore;
  final FirebaseAuth _firebaseAuth;

  CollectionReference<Map<String, dynamic>> get _blocksCollection =>
      _firestore.collection(AppConstants.blocksCollection);

  @override
  Future<BlockModel> blockUser({
    required String blockerId,
    required String blockedId,
    String? reason,
  }) async {
    try {
      final currentUser = _firebaseAuth.currentUser;
      if (currentUser == null || currentUser.uid != blockerId) {
        throw const ServerException('Not authorized');
      }

      if (blockerId == blockedId) {
        throw const ServerException('Cannot block yourself');
      }

      // Vérifier si déjà bloqué
      final alreadyBlocked = await isBlocked(
        blockerId: blockerId,
        blockedId: blockedId,
      );

      if (alreadyBlocked) {
        // Retourner l'existant
        final query = await _blocksCollection
            .where('blockerId', isEqualTo: blockerId)
            .where('blockedId', isEqualTo: blockedId)
            .limit(1)
            .get();
        return BlockModel.fromFirestore(query.docs.first);
      }

      final data = {
        'blockerId': blockerId,
        'blockedId': blockedId,
        'reason': reason,
        'createdAt': FieldValue.serverTimestamp(),
      };

      final docRef = await _blocksCollection.add(data);
      final doc = await docRef.get();
      return BlockModel.fromFirestore(doc);
    } on FirebaseException catch (e) {
      throw ServerException('Failed to block user: ${e.message}');
    } catch (e) {
      if (e is ServerException) rethrow;
      throw ServerException(e.toString());
    }
  }

  @override
  Future<void> unblockUser({
    required String blockerId,
    required String blockedId,
  }) async {
    try {
      final currentUser = _firebaseAuth.currentUser;
      if (currentUser == null || currentUser.uid != blockerId) {
        throw const ServerException('Not authorized');
      }

      final query = await _blocksCollection
          .where('blockerId', isEqualTo: blockerId)
          .where('blockedId', isEqualTo: blockedId)
          .limit(1)
          .get();

      if (query.docs.isEmpty) {
        throw const ServerException('Block not found');
      }

      await _blocksCollection.doc(query.docs.first.id).delete();
    } on FirebaseException catch (e) {
      throw ServerException('Failed to unblock user: ${e.message}');
    } catch (e) {
      if (e is ServerException) rethrow;
      throw ServerException(e.toString());
    }
  }

  @override
  Future<bool> isBlocked({
    required String blockerId,
    required String blockedId,
  }) async {
    try {
      final query = await _blocksCollection
          .where('blockerId', isEqualTo: blockerId)
          .where('blockedId', isEqualTo: blockedId)
          .limit(1)
          .get();

      return query.docs.isNotEmpty;
    } on FirebaseException catch (e) {
      throw ServerException('Failed to check block: ${e.message}');
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<List<BlockModel>> getBlockedUsers(String blockerId) async {
    try {
      final querySnapshot = await _blocksCollection
          .where('blockerId', isEqualTo: blockerId)
          .orderBy('createdAt', descending: true)
          .get();

      return querySnapshot.docs
          .map((doc) => BlockModel.fromFirestore(doc))
          .toList();
    } on FirebaseException catch (e) {
      throw ServerException('Failed to get blocked users: ${e.message}');
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<bool> areMutuallyBlocked({
    required String userId1,
    required String userId2,
  }) async {
    try {
      final block1 = await isBlocked(blockerId: userId1, blockedId: userId2);
      final block2 = await isBlocked(blockerId: userId2, blockedId: userId1);
      return block1 && block2;
    } catch (e) {
      throw ServerException(e.toString());
    }
  }
}
