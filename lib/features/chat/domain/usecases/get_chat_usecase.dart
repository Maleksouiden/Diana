import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/message_entity.dart';
import '../repositories/chat_repository.dart';

/// Use case pour créer ou récupérer un chat
class GetOrCreateChatUseCase {
  GetOrCreateChatUseCase(this._repository);

  final ChatRepository _repository;

  Future<Either<Failure, ChatEntity>> call({
    required String matchId,
    required String userId1,
    required String userId2,
  }) {
    return _repository.getOrCreateChat(
      matchId: matchId,
      userId1: userId1,
      userId2: userId2,
    );
  }
}

/// Use case pour récupérer les chats d'un utilisateur
class GetChatsByUserIdUseCase {
  GetChatsByUserIdUseCase(this._repository);

  final ChatRepository _repository;

  Future<Either<Failure, List<ChatEntity>>> call(String userId) {
    return _repository.getChatsByUserId(userId);
  }
}

/// Use case pour récupérer les messages d'un chat
class GetMessagesByChatIdUseCase {
  GetMessagesByChatIdUseCase(this._repository);

  final ChatRepository _repository;

  Future<Either<Failure, List<MessageEntity>>> call(String chatId) {
    return _repository.getMessagesByChatId(chatId);
  }
}

/// Use case pour marquer les messages comme lus
class MarkMessagesAsReadUseCase {
  MarkMessagesAsReadUseCase(this._repository);

  final ChatRepository _repository;

  Future<Either<Failure, void>> call({
    required String chatId,
    required String userId,
  }) {
    return _repository.markMessagesAsRead(
      chatId: chatId,
      userId: userId,
    );
  }
}
