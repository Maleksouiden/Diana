import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:json_annotation/json_annotation.dart';

import '../../domain/entities/animal_entity.dart';

part 'animal_model.g.dart';

/// Modèle Animal pour la couche Data (Firestore)
@JsonSerializable()
class AnimalModel extends AnimalEntity {
  const AnimalModel({
    required super.id,
    required super.ownerId,
    required super.name,
    required super.species,
    super.age,
    super.gender,
    super.breed,
    super.weight,
    super.size,
    super.color,
    super.traits,
    super.status,
    super.isVaccinated,
    super.isSterilized,
    super.description,
    super.photos,
    super.videos,
    super.createdAt,
    super.updatedAt,
  });

  /// Conversion depuis un document Firestore
  factory AnimalModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    data['id'] = doc.id;
    return AnimalModel.fromJson(data);
  }

  /// Conversion depuis JSON
  factory AnimalModel.fromJson(Map<String, dynamic> json) {
    return _$AnimalModelFromJson(json);
  }

  /// Conversion vers JSON
  Map<String, dynamic> toJson() => _$AnimalModelToJson(this);

  /// Conversion vers un Map pour Firestore (sans id)
  Map<String, dynamic> toFirestore() {
    final json = toJson();
    json.remove('id'); // Firestore génère l'ID automatiquement
    return json;
  }

  /// Conversion depuis une entité AnimalEntity
  factory AnimalModel.fromEntity(AnimalEntity animal) {
    return AnimalModel(
      id: animal.id,
      ownerId: animal.ownerId,
      name: animal.name,
      species: animal.species,
      age: animal.age,
      gender: animal.gender,
      breed: animal.breed,
      weight: animal.weight,
      size: animal.size,
      color: animal.color,
      traits: animal.traits,
      status: animal.status,
      isVaccinated: animal.isVaccinated,
      isSterilized: animal.isSterilized,
      description: animal.description,
      photos: animal.photos,
      videos: animal.videos,
      createdAt: animal.createdAt,
      updatedAt: animal.updatedAt,
    );
  }

  /// Conversion vers une entité AnimalEntity
  AnimalEntity toEntity() {
    return AnimalEntity(
      id: id,
      ownerId: ownerId,
      name: name,
      species: species,
      age: age,
      gender: gender,
      breed: breed,
      weight: weight,
      size: size,
      color: color,
      traits: traits,
      status: status,
      isVaccinated: isVaccinated,
      isSterilized: isSterilized,
      description: description,
      photos: photos,
      videos: videos,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
