import 'package:equatable/equatable.dart';

/// Type de message
enum MessageType {
  text,
  image,
  system, // Message système (ex: "Vous avez matché")
}

/// État d'envoi du message
enum MessageStatus {
  sending,
  sent,
  delivered,
  read,
  error,
}

/// Entité Message
class MessageEntity extends Equatable {
  const MessageEntity({
    required this.id,
    required this.chatId,
    required this.senderId,
    required this.content,
    required this.type,
    this.imageUrl,
    this.status = MessageStatus.sent,
    this.createdAt,
    this.readAt,
  });

  final String id;
  final String chatId; // ID de la conversation
  final String senderId; // ID de l'utilisateur qui envoie
  final String content; // Texte ou URL d'image
  final MessageType type;
  final String? imageUrl; // URL si type = image
  final MessageStatus status;
  final DateTime? createdAt;
  final DateTime? readAt;

  @override
  List<Object?> get props => [
        id,
        chatId,
        senderId,
        content,
        type,
        imageUrl,
        status,
        createdAt,
        readAt,
      ];
}

/// Entité Chat (conversation)
class ChatEntity extends Equatable {
  const ChatEntity({
    required this.id,
    required this.participants, // Liste des IDs des participants
    required this.matchId, // ID du match qui a créé ce chat
    this.lastMessage,
    this.lastMessageAt,
    this.createdAt,
    this.unreadCount = 0, // Nombre de messages non lus pour l'utilisateur actuel
  });

  final String id;
  final List<String> participants; // Toujours 2 participants
  final String matchId; // Référence au match
  final String? lastMessage; // Dernier message pour preview
  final DateTime? lastMessageAt;
  final DateTime? createdAt;
  final int unreadCount;

  @override
  List<Object?> get props => [
        id,
        participants,
        matchId,
        lastMessage,
        lastMessageAt,
        createdAt,
        unreadCount,
      ];
}
