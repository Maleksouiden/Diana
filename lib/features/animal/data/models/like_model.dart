import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:json_annotation/json_annotation.dart';

import '../../domain/entities/like_entity.dart';

part 'like_model.g.dart';

/// Modèle Like pour la couche Data (Firestore)
@JsonSerializable()
class LikeModel extends LikeEntity {
  const LikeModel({
    required super.id,
    required super.animalId,
    required super.userId,
    super.createdAt,
  });

  /// Conversion depuis un document Firestore
  factory LikeModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    data['id'] = doc.id;
    return LikeModel.fromJson(data);
  }

  /// Conversion depuis JSON
  factory LikeModel.fromJson(Map<String, dynamic> json) {
    return _$LikeModelFromJson(json);
  }

  /// Conversion vers JSON
  Map<String, dynamic> toJson() => _$LikeModelToJson(this);

  /// Conversion depuis une entité LikeEntity
  factory LikeModel.fromEntity(LikeEntity like) {
    return LikeModel(
      id: like.id,
      animalId: like.animalId,
      userId: like.userId,
      createdAt: like.createdAt,
    );
  }

  /// Conversion vers une entité LikeEntity
  LikeEntity toEntity() {
    return LikeEntity(
      id: id,
      animalId: animalId,
      userId: userId,
      createdAt: createdAt,
    );
  }
}
