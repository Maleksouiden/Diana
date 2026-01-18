import 'package:equatable/equatable.dart';

/// Entité Commentaire sur un profil animal
class CommentEntity extends Equatable {
  const CommentEntity({
    required this.id,
    required this.animalId,
    required this.userId,
    required this.content,
    this.userName,
    this.userPhotoUrl,
    this.createdAt,
    this.updatedAt,
  });

  final String id;
  final String animalId; // Animal commenté
  final String userId; // Auteur du commentaire
  final String content; // Contenu du commentaire
  final String? userName; // Nom de l'auteur (denormalisé)
  final String? userPhotoUrl; // Photo de l'auteur (denormalisé)
  final DateTime? createdAt;
  final DateTime? updatedAt;

  @override
  List<Object?> get props => [
        id,
        animalId,
        userId,
        content,
        userName,
        userPhotoUrl,
        createdAt,
        updatedAt,
      ];
}
