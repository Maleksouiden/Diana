import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:json_annotation/json_annotation.dart';

import '../../domain/entities/message_entity.dart';

part 'message_model.g.dart';

/// Modèle Message pour la couche Data (Firestore)
@JsonSerializable()
class MessageModel extends MessageEntity {
  const MessageModel({
    required super.id,
    required super.chatId,
    required super.senderId,
    required super.content,
    required super.type,
    super.imageUrl,
    super.status,
    super.createdAt,
    super.readAt,
  });

  /// Conversion depuis un document Firestore
  factory MessageModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    data['id'] = doc.id;
    return MessageModel.fromJson(data);
  }

  /// Conversion depuis JSON
  factory MessageModel.fromJson(Map<String, dynamic> json) {
    return _$MessageModelFromJson(json);
  }

  /// Conversion vers JSON
  Map<String, dynamic> toJson() => _$MessageModelToJson(this);

  /// Conversion vers un Map pour Firestore (sans id)
  Map<String, dynamic> toFirestore() {
    final json = toJson();
    json.remove('id');
    return json;
  }

  /// Conversion depuis une entité MessageEntity
  factory MessageModel.fromEntity(MessageEntity message) {
    return MessageModel(
      id: message.id,
      chatId: message.chatId,
      senderId: message.senderId,
      content: message.content,
      type: message.type,
      imageUrl: message.imageUrl,
      status: message.status,
      createdAt: message.createdAt,
      readAt: message.readAt,
    );
  }

  /// Conversion vers une entité MessageEntity
  MessageEntity toEntity() {
    return MessageEntity(
      id: id,
      chatId: chatId,
      senderId: senderId,
      content: content,
      type: type,
      imageUrl: imageUrl,
      status: status,
      createdAt: createdAt,
      readAt: readAt,
    );
  }
}
