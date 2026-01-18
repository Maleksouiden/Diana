import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/errors/exceptions.dart';
import '../models/comment_model.dart';

/// Interface de la source de données distante pour les commentaires
abstract class CommentRemoteDataSource {
  Future<CommentModel> addComment({
    required String animalId,
    required String userId,
    required String content,
    String? userName,
    String? userPhotoUrl,
  });
  Future<CommentModel> updateComment({
    required String commentId,
    required String content,
  });
  Future<void> deleteComment(String commentId);
  Future<List<CommentModel>> getCommentsByAnimalId(String animalId);
  Stream<List<CommentModel>> watchCommentsByAnimalId(String animalId);
  Future<int> getCommentCount(String animalId);
}

/// Implémentation avec Firestore
class CommentRemoteDataSourceImpl implements CommentRemoteDataSource {
  CommentRemoteDataSourceImpl(
    this._firestore,
    this._firebaseAuth,
  );

  final FirebaseFirestore _firestore;
  final FirebaseAuth _firebaseAuth;

  CollectionReference<Map<String, dynamic>> get _commentsCollection =>
      _firestore.collection(AppConstants.commentsCollection);

  @override
  Future<CommentModel> addComment({
    required String animalId,
    required String userId,
    required String content,
    String? userName,
    String? userPhotoUrl,
  }) async {
    try {
      final currentUser = _firebaseAuth.currentUser;
      if (currentUser == null || currentUser.uid != userId) {
        throw const ServerException('Not authorized');
      }

      final data = {
        'animalId': animalId,
        'userId': userId,
        'content': content,
        'userName': userName,
        'userPhotoUrl': userPhotoUrl,
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      };

      final docRef = await _commentsCollection.add(data);
      final doc = await docRef.get();
      return CommentModel.fromFirestore(doc);
    } on FirebaseException catch (e) {
      throw ServerException('Failed to add comment: ${e.message}');
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<CommentModel> updateComment({
    required String commentId,
    required String content,
  }) async {
    try {
      final commentDoc = await _commentsCollection.doc(commentId).get();
      if (!commentDoc.exists) {
        throw const ServerException('Comment not found');
      }

      final currentUser = _firebaseAuth.currentUser;
      final commentData = commentDoc.data()!;
      if (currentUser == null || commentData['userId'] != currentUser.uid) {
        throw const ServerException('Not authorized to update this comment');
      }

      await _commentsCollection.doc(commentId).update({
        'content': content,
        'updatedAt': FieldValue.serverTimestamp(),
      });

      final updatedDoc = await _commentsCollection.doc(commentId).get();
      return CommentModel.fromFirestore(updatedDoc);
    } on FirebaseException catch (e) {
      throw ServerException('Failed to update comment: ${e.message}');
    } catch (e) {
      if (e is ServerException) rethrow;
      throw ServerException(e.toString());
    }
  }

  @override
  Future<void> deleteComment(String commentId) async {
    try {
      final commentDoc = await _commentsCollection.doc(commentId).get();
      if (!commentDoc.exists) {
        throw const ServerException('Comment not found');
      }

      final currentUser = _firebaseAuth.currentUser;
      final commentData = commentDoc.data()!;
      if (currentUser == null || commentData['userId'] != currentUser.uid) {
        throw const ServerException('Not authorized to delete this comment');
      }

      await _commentsCollection.doc(commentId).delete();
    } on FirebaseException catch (e) {
      throw ServerException('Failed to delete comment: ${e.message}');
    } catch (e) {
      if (e is ServerException) rethrow;
      throw ServerException(e.toString());
    }
  }

  @override
  Future<List<CommentModel>> getCommentsByAnimalId(String animalId) async {
    try {
      final querySnapshot = await _commentsCollection
          .where('animalId', isEqualTo: animalId)
          .orderBy('createdAt', descending: false)
          .get();

      return querySnapshot.docs
          .map((doc) => CommentModel.fromFirestore(doc))
          .toList();
    } on FirebaseException catch (e) {
      throw ServerException('Failed to get comments: ${e.message}');
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Stream<List<CommentModel>> watchCommentsByAnimalId(String animalId) {
    try {
      return _commentsCollection
          .where('animalId', isEqualTo: animalId)
          .orderBy('createdAt', descending: false)
          .snapshots()
          .map((snapshot) => snapshot.docs
              .map((doc) => CommentModel.fromFirestore(doc))
              .toList());
    } catch (e) {
      throw ServerException('Failed to watch comments: $e');
    }
  }

  @override
  Future<int> getCommentCount(String animalId) async {
    try {
      final query = await _commentsCollection
          .where('animalId', isEqualTo: animalId)
          .count()
          .get();

      return query.count ?? 0;
    } on FirebaseException catch (e) {
      throw ServerException('Failed to get comment count: ${e.message}');
    } catch (e) {
      throw ServerException(e.toString());
    }
  }
}
