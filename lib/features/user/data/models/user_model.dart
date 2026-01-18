import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:json_annotation/json_annotation.dart';

import '../../domain/entities/user_entity.dart';

part 'user_model.g.dart';

/// Modèle User pour la couche Data (Firestore)
@JsonSerializable()
class UserModel extends UserEntity {
  const UserModel({
    required super.id,
    required super.email,
    super.name,
    super.bio,
    super.location,
    super.photoUrl,
    super.phoneNumber,
    super.preferences,
    super.animalIds,
    super.createdAt,
    super.updatedAt,
  });

  /// Conversion depuis un document Firestore
  factory UserModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    data['id'] = doc.id;
    return UserModel.fromJson(data);
  }

  /// Conversion depuis JSON
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return _$UserModelFromJson(json);
  }

  /// Conversion vers JSON
  Map<String, dynamic> toJson() => _$UserModelToJson(this);

  /// Conversion vers un Map pour Firestore (sans id)
  Map<String, dynamic> toFirestore() {
    final json = toJson();
    json.remove('id'); // Firestore génère l'ID automatiquement
    return json;
  }

  /// Conversion depuis une entité UserEntity
  factory UserModel.fromEntity(UserEntity user) {
    return UserModel(
      id: user.id,
      email: user.email,
      name: user.name,
      bio: user.bio,
      location: user.location,
      photoUrl: user.photoUrl,
      phoneNumber: user.phoneNumber,
      preferences: user.preferences,
      animalIds: user.animalIds,
      createdAt: user.createdAt,
      updatedAt: user.updatedAt,
    );
  }

  /// Conversion vers une entité UserEntity
  UserEntity toEntity() {
    return UserEntity(
      id: id,
      email: email,
      name: name,
      bio: bio,
      location: location,
      photoUrl: photoUrl,
      phoneNumber: phoneNumber,
      preferences: preferences,
      animalIds: animalIds,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
