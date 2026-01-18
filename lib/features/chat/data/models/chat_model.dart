import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:json_annotation/json_annotation.dart';

import '../../domain/entities/message_entity.dart';

part 'chat_model.g.dart';

/// Modèle Chat pour la couche Data (Firestore)
@JsonSerializable()
class ChatModel extends ChatEntity {
  const ChatModel({
    required super.id,
    required super.participants,
    required super.matchId,
    super.lastMessage,
    super.lastMessageAt,
    super.createdAt,
    super.unreadCount,
  });

  /// Conversion depuis un document Firestore
  factory ChatModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    data['id'] = doc.id;
    return ChatModel.fromJson(data);
  }

  /// Conversion depuis JSON
  factory ChatModel.fromJson(Map<String, dynamic> json) {
    return _$ChatModelFromJson(json);
  }

  /// Conversion vers JSON
  Map<String, dynamic> toJson() => _$ChatModelToJson(this);

  /// Conversion depuis une entité ChatEntity
  factory ChatModel.fromEntity(ChatEntity chat) {
    return ChatModel(
      id: chat.id,
      participants: chat.participants,
      matchId: chat.matchId,
      lastMessage: chat.lastMessage,
      lastMessageAt: chat.lastMessageAt,
      createdAt: chat.createdAt,
      unreadCount: chat.unreadCount,
    );
  }

  /// Conversion vers une entité ChatEntity
  ChatEntity toEntity() {
    return ChatEntity(
      id: id,
      participants: participants,
      matchId: matchId,
      lastMessage: lastMessage,
      lastMessageAt: lastMessageAt,
      createdAt: createdAt,
      unreadCount: unreadCount,
    );
  }
}
