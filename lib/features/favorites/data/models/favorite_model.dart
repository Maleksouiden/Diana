import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:json_annotation/json_annotation.dart';

import '../../domain/entities/favorite_entity.dart';

part 'favorite_model.g.dart';

/// Modèle Favorite pour la couche Data (Firestore)
@JsonSerializable()
class FavoriteModel extends FavoriteEntity {
  const FavoriteModel({
    required super.id,
    required super.userId,
    required super.animalId,
    super.createdAt,
  });

  /// Conversion depuis un document Firestore
  factory FavoriteModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    data['id'] = doc.id;
    return FavoriteModel.fromJson(data);
  }

  /// Conversion depuis JSON
  factory FavoriteModel.fromJson(Map<String, dynamic> json) {
    return _$FavoriteModelFromJson(json);
  }

  /// Conversion vers JSON
  Map<String, dynamic> toJson() => _$FavoriteModelToJson(this);

  /// Conversion vers un Map pour Firestore (sans id)
  Map<String, dynamic> toFirestore() {
    final json = toJson();
    json.remove('id');
    return json;
  }

  /// Conversion depuis une entité FavoriteEntity
  factory FavoriteModel.fromEntity(FavoriteEntity favorite) {
    return FavoriteModel(
      id: favorite.id,
      userId: favorite.userId,
      animalId: favorite.animalId,
      createdAt: favorite.createdAt,
    );
  }

  /// Conversion vers une entité FavoriteEntity
  FavoriteEntity toEntity() {
    return FavoriteEntity(
      id: id,
      userId: userId,
      animalId: animalId,
      createdAt: createdAt,
    );
  }
}
