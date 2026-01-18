import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/message_entity.dart';
import '../repositories/chat_repository.dart';

/// Use case pour envoyer un message texte
class SendTextMessageUseCase {
  SendTextMessageUseCase(this._repository);

  final ChatRepository _repository;

  Future<Either<Failure, MessageEntity>> call({
    required String chatId,
    required String senderId,
    required String content,
  }) {
    return _repository.sendTextMessage(
      chatId: chatId,
      senderId: senderId,
      content: content,
    );
  }
}

/// Use case pour envoyer un message image
class SendImageMessageUseCase {
  SendImageMessageUseCase(this._repository);

  final ChatRepository _repository;

  Future<Either<Failure, MessageEntity>> call({
    required String chatId,
    required String senderId,
    required String imageUrl,
  }) {
    return _repository.sendImageMessage(
      chatId: chatId,
      senderId: senderId,
      imageUrl: imageUrl,
    );
  }
}
