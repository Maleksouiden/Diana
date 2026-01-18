import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:json_annotation/json_annotation.dart';

import '../../domain/entities/adoption_entity.dart';

part 'adoption_model.g.dart';

/// Modèle Adoption pour la couche Data (Firestore)
@JsonSerializable()
class AdoptionModel extends AdoptionEntity {
  const AdoptionModel({
    required super.id,
    required super.ownerId,
    required super.animalId,
    required super.title,
    required super.description,
    super.status,
    super.requirements,
    super.location,
    super.photos,
    super.createdAt,
    super.updatedAt,
  });

  /// Conversion depuis un document Firestore
  factory AdoptionModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    data['id'] = doc.id;
    return AdoptionModel.fromJson(data);
  }

  /// Conversion depuis JSON
  factory AdoptionModel.fromJson(Map<String, dynamic> json) {
    return _$AdoptionModelFromJson(json);
  }

  /// Conversion vers JSON
  Map<String, dynamic> toJson() => _$AdoptionModelToJson(this);

  /// Conversion vers un Map pour Firestore (sans id)
  Map<String, dynamic> toFirestore() {
    final json = toJson();
    json.remove('id');
    return json;
  }

  /// Conversion depuis une entité AdoptionEntity
  factory AdoptionModel.fromEntity(AdoptionEntity adoption) {
    return AdoptionModel(
      id: adoption.id,
      ownerId: adoption.ownerId,
      animalId: adoption.animalId,
      title: adoption.title,
      description: adoption.description,
      status: adoption.status,
      requirements: adoption.requirements,
      location: adoption.location,
      photos: adoption.photos,
      createdAt: adoption.createdAt,
      updatedAt: adoption.updatedAt,
    );
  }

  /// Conversion vers une entité AdoptionEntity
  AdoptionEntity toEntity() {
    return AdoptionEntity(
      id: id,
      ownerId: ownerId,
      animalId: animalId,
      title: title,
      description: description,
      status: status,
      requirements: requirements,
      location: location,
      photos: photos,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
