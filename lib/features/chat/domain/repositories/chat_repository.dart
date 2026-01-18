import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/message_entity.dart';

/// Interface du repository de chat
abstract class ChatRepository {
  /// Crée ou récupère un chat à partir d'un match
  Future<Either<Failure, ChatEntity>> getOrCreateChat({
    required String matchId,
    required String userId1,
    required String userId2,
  });

  /// Récupère tous les chats d'un utilisateur
  Future<Either<Failure, List<ChatEntity>>> getChatsByUserId(String userId);

  /// Stream des chats d'un utilisateur (temps réel)
  Stream<Either<Failure, List<ChatEntity>>> watchChatsByUserId(String userId);

  /// Envoie un message texte
  Future<Either<Failure, MessageEntity>> sendTextMessage({
    required String chatId,
    required String senderId,
    required String content,
  });

  /// Envoie un message image
  Future<Either<Failure, MessageEntity>> sendImageMessage({
    required String chatId,
    required String senderId,
    required String imageUrl,
  });

  /// Récupère les messages d'un chat
  Future<Either<Failure, List<MessageEntity>>> getMessagesByChatId(
    String chatId,
  );

  /// Stream des messages d'un chat (temps réel)
  Stream<Either<Failure, List<MessageEntity>>> watchMessagesByChatId(
    String chatId,
  );

  /// Marque les messages comme lus
  Future<Either<Failure, void>> markMessagesAsRead({
    required String chatId,
    required String userId,
  });

  /// Supprime un message
  Future<Either<Failure, void>> deleteMessage(String messageId);
}
