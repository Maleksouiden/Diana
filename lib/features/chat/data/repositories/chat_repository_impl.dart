import 'package:dartz/dartz.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/message_entity.dart';
import '../../domain/repositories/chat_repository.dart';
import '../datasources/chat_remote_datasource.dart';
import '../models/chat_model.dart';
import '../models/message_model.dart';

/// Implémentation du repository de chat
class ChatRepositoryImpl implements ChatRepository {
  ChatRepositoryImpl(this._remoteDataSource);

  final ChatRemoteDataSource _remoteDataSource;

  @override
  Future<Either<Failure, ChatEntity>> getOrCreateChat({
    required String matchId,
    required String userId1,
    required String userId2,
  }) async {
    try {
      final chatModel = await _remoteDataSource.getOrCreateChat(
        matchId: matchId,
        userId1: userId1,
        userId2: userId2,
      );
      return Right(chatModel.toEntity());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<ChatEntity>>> getChatsByUserId(String userId) async {
    try {
      final chatModels = await _remoteDataSource.getChatsByUserId(userId);
      return Right(chatModels.map((model) => model.toEntity()).toList());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Stream<Either<Failure, List<ChatEntity>>> watchChatsByUserId(String userId) {
    return _remoteDataSource.watchChatsByUserId(userId).map<Either<Failure, List<ChatEntity>>>(
      (chatModels) => Right(chatModels.map((model) => model.toEntity()).toList()),
    ).handleError(
      (error) {
        if (error is ServerException) {
          return Left<Failure, List<ChatEntity>>(ServerFailure(error.message));
        }
        return Left<Failure, List<ChatEntity>>(ServerFailure(error.toString()));
      },
    ).cast<Either<Failure, List<ChatEntity>>>();
  }

  @override
  Future<Either<Failure, MessageEntity>> sendTextMessage({
    required String chatId,
    required String senderId,
    required String content,
  }) async {
    try {
      final messageModel = await _remoteDataSource.sendTextMessage(
        chatId: chatId,
        senderId: senderId,
        content: content,
      );
      return Right(messageModel.toEntity());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, MessageEntity>> sendImageMessage({
    required String chatId,
    required String senderId,
    required String imageUrl,
  }) async {
    try {
      final messageModel = await _remoteDataSource.sendImageMessage(
        chatId: chatId,
        senderId: senderId,
        imageUrl: imageUrl,
      );
      return Right(messageModel.toEntity());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<MessageEntity>>> getMessagesByChatId(String chatId) async {
    try {
      final messageModels = await _remoteDataSource.getMessagesByChatId(chatId);
      return Right(messageModels.map((model) => model.toEntity()).toList());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Stream<Either<Failure, List<MessageEntity>>> watchMessagesByChatId(String chatId) {
    return _remoteDataSource.watchMessagesByChatId(chatId).map<Either<Failure, List<MessageEntity>>>(
      (messageModels) => Right(messageModels.map((model) => model.toEntity()).toList()),
    ).handleError(
      (error) {
        if (error is ServerException) {
          return Left<Failure, List<MessageEntity>>(ServerFailure(error.message));
        }
        return Left<Failure, List<MessageEntity>>(ServerFailure(error.toString()));
      },
    ).cast<Either<Failure, List<MessageEntity>>>();
  }

  @override
  Future<Either<Failure, void>> markMessagesAsRead({
    required String chatId,
    required String userId,
  }) async {
    try {
      await _remoteDataSource.markMessagesAsRead(chatId: chatId, userId: userId);
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteMessage(String messageId) async {
    try {
      await _remoteDataSource.deleteMessage(messageId);
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
