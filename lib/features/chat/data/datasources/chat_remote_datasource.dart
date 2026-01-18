import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/errors/exceptions.dart';
import '../../domain/entities/message_entity.dart';
import '../models/chat_model.dart';
import '../models/message_model.dart';

/// Interface de la source de données distante pour le chat
abstract class ChatRemoteDataSource {
  Future<ChatModel> getOrCreateChat({
    required String matchId,
    required String userId1,
    required String userId2,
  });

  Future<List<ChatModel>> getChatsByUserId(String userId);
  Stream<List<ChatModel>> watchChatsByUserId(String userId);

  Future<MessageModel> sendTextMessage({
    required String chatId,
    required String senderId,
    required String content,
  });

  Future<MessageModel> sendImageMessage({
    required String chatId,
    required String senderId,
    required String imageUrl,
  });

  Future<List<MessageModel>> getMessagesByChatId(String chatId);
  Stream<List<MessageModel>> watchMessagesByChatId(String chatId);

  Future<void> markMessagesAsRead({
    required String chatId,
    required String userId,
  });

  Future<void> deleteMessage(String messageId);
}

/// Implémentation avec Firestore
class ChatRemoteDataSourceImpl implements ChatRemoteDataSource {
  ChatRemoteDataSourceImpl(
    this._firestore,
    this._firebaseAuth,
  );

  final FirebaseFirestore _firestore;
  final FirebaseAuth _firebaseAuth;

  CollectionReference<Map<String, dynamic>> get _chatsCollection =>
      _firestore.collection(AppConstants.chatsCollection);

  CollectionReference<Map<String, dynamic>> get _messagesCollection =>
      _firestore.collection(AppConstants.messagesCollection);

  @override
  Future<ChatModel> getOrCreateChat({
    required String matchId,
    required String userId1,
    required String userId2,
  }) async {
    try {
      // Chercher un chat existant entre ces deux utilisateurs avec ce match
      final participants = [userId1, userId2]..sort();
      final querySnapshot = await _chatsCollection
          .where('matchId', isEqualTo: matchId)
          .where('participants', isEqualTo: participants)
          .limit(1)
          .get();

      if (querySnapshot.docs.isNotEmpty) {
        return ChatModel.fromFirestore(querySnapshot.docs.first);
      }

      // Créer un nouveau chat
      final data = {
        'participants': participants,
        'matchId': matchId,
        'createdAt': FieldValue.serverTimestamp(),
      };

      final docRef = await _chatsCollection.add(data);
      final doc = await docRef.get();
      return ChatModel.fromFirestore(doc);
    } on FirebaseException catch (e) {
      throw ServerException('Failed to get/create chat: ${e.message}');
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<List<ChatModel>> getChatsByUserId(String userId) async {
    try {
      final querySnapshot =
          await _chatsCollection.where('participants', arrayContains: userId).get();

      return querySnapshot.docs
          .map((doc) => ChatModel.fromFirestore(doc))
          .toList()
        ..sort((a, b) {
          final aTime = a.lastMessageAt ?? a.createdAt ?? DateTime(1970);
          final bTime = b.lastMessageAt ?? b.createdAt ?? DateTime(1970);
          return bTime.compareTo(aTime); // Plus récent en premier
        });
    } on FirebaseException catch (e) {
      throw ServerException('Failed to get chats: ${e.message}');
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Stream<List<ChatModel>> watchChatsByUserId(String userId) {
    try {
      return _chatsCollection
          .where('participants', arrayContains: userId)
          .snapshots()
          .map((snapshot) {
        final chats = snapshot.docs
            .map((doc) => ChatModel.fromFirestore(doc))
            .toList();
        chats.sort((a, b) {
          final aTime = a.lastMessageAt ?? a.createdAt ?? DateTime(1970);
          final bTime = b.lastMessageAt ?? b.createdAt ?? DateTime(1970);
          return bTime.compareTo(aTime);
        });
        return chats;
      });
    } catch (e) {
      throw ServerException('Failed to watch chats: $e');
    }
  }

  @override
  Future<MessageModel> sendTextMessage({
    required String chatId,
    required String senderId,
    required String content,
  }) async {
    try {
      final data = {
        'chatId': chatId,
        'senderId': senderId,
        'content': content,
        'type': 'text',
        'status': 'sent',
        'createdAt': FieldValue.serverTimestamp(),
      };

      final docRef = await _messagesCollection.add(data);

      // Mettre à jour le chat avec le dernier message
      await _chatsCollection.doc(chatId).update({
        'lastMessage': content,
        'lastMessageAt': FieldValue.serverTimestamp(),
      });

      final doc = await docRef.get();
      return MessageModel.fromFirestore(doc);
    } on FirebaseException catch (e) {
      throw ServerException('Failed to send message: ${e.message}');
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<MessageModel> sendImageMessage({
    required String chatId,
    required String senderId,
    required String imageUrl,
  }) async {
    try {
      final data = {
        'chatId': chatId,
        'senderId': senderId,
        'content': imageUrl,
        'type': 'image',
        'imageUrl': imageUrl,
        'status': 'sent',
        'createdAt': FieldValue.serverTimestamp(),
      };

      final docRef = await _messagesCollection.add(data);

      // Mettre à jour le chat avec le dernier message
      await _chatsCollection.doc(chatId).update({
        'lastMessage': '📷 Photo',
        'lastMessageAt': FieldValue.serverTimestamp(),
      });

      final doc = await docRef.get();
      return MessageModel.fromFirestore(doc);
    } on FirebaseException catch (e) {
      throw ServerException('Failed to send image: ${e.message}');
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<List<MessageModel>> getMessagesByChatId(String chatId) async {
    try {
      final querySnapshot = await _messagesCollection
          .where('chatId', isEqualTo: chatId)
          .orderBy('createdAt', descending: false)
          .get();

      return querySnapshot.docs
          .map((doc) => MessageModel.fromFirestore(doc))
          .toList();
    } on FirebaseException catch (e) {
      throw ServerException('Failed to get messages: ${e.message}');
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Stream<List<MessageModel>> watchMessagesByChatId(String chatId) {
    try {
      return _messagesCollection
          .where('chatId', isEqualTo: chatId)
          .orderBy('createdAt', descending: false)
          .snapshots()
          .map((snapshot) => snapshot.docs
              .map((doc) => MessageModel.fromFirestore(doc))
              .toList());
    } catch (e) {
      throw ServerException('Failed to watch messages: $e');
    }
  }

  @override
  Future<void> markMessagesAsRead({
    required String chatId,
    required String userId,
  }) async {
    try {
      final querySnapshot = await _messagesCollection
          .where('chatId', isEqualTo: chatId)
          .where('senderId', isNotEqualTo: userId)
          .get();

      final batch = _firestore.batch();
      for (final doc in querySnapshot.docs) {
        batch.update(doc.reference, {
          'status': 'read',
          'readAt': FieldValue.serverTimestamp(),
        });
      }

      await batch.commit();
    } on FirebaseException catch (e) {
      throw ServerException('Failed to mark as read: ${e.message}');
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<void> deleteMessage(String messageId) async {
    try {
      await _messagesCollection.doc(messageId).delete();
    } on FirebaseException catch (e) {
      throw ServerException('Failed to delete message: ${e.message}');
    } catch (e) {
      throw ServerException(e.toString());
    }
  }
}
