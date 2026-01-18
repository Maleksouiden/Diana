import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:json_annotation/json_annotation.dart';

import '../../domain/entities/comment_entity.dart';

part 'comment_model.g.dart';

/// Modèle Comment pour la couche Data (Firestore)
@JsonSerializable()
class CommentModel extends CommentEntity {
  const CommentModel({
    required super.id,
    required super.animalId,
    required super.userId,
    required super.content,
    super.userName,
    super.userPhotoUrl,
    super.createdAt,
    super.updatedAt,
  });

  /// Conversion depuis un document Firestore
  factory CommentModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    data['id'] = doc.id;
    return CommentModel.fromJson(data);
  }

  /// Conversion depuis JSON
  factory CommentModel.fromJson(Map<String, dynamic> json) {
    return _$CommentModelFromJson(json);
  }

  /// Conversion vers JSON
  Map<String, dynamic> toJson() => _$CommentModelToJson(this);

  /// Conversion depuis une entité CommentEntity
  factory CommentModel.fromEntity(CommentEntity comment) {
    return CommentModel(
      id: comment.id,
      animalId: comment.animalId,
      userId: comment.userId,
      content: comment.content,
      userName: comment.userName,
      userPhotoUrl: comment.userPhotoUrl,
      createdAt: comment.createdAt,
      updatedAt: comment.updatedAt,
    );
  }

  /// Conversion vers une entité CommentEntity
  CommentEntity toEntity() {
    return CommentEntity(
      id: id,
      animalId: animalId,
      userId: userId,
      content: content,
      userName: userName,
      userPhotoUrl: userPhotoUrl,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
