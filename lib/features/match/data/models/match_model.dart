import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:json_annotation/json_annotation.dart';

import '../../domain/entities/match_entity.dart';

part 'match_model.g.dart';

/// Modèle Match pour la couche Data (Firestore)
@JsonSerializable()
class MatchModel extends MatchEntity {
  const MatchModel({
    required super.id,
    required super.userId,
    required super.animalId,
    required super.targetUserId,
    required super.targetAnimalId,
    required super.swipeType,
    super.matchedAt,
    super.createdAt,
  });

  /// Conversion depuis un document Firestore
  factory MatchModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    data['id'] = doc.id;
    return MatchModel.fromJson(data);
  }

  /// Conversion depuis JSON
  factory MatchModel.fromJson(Map<String, dynamic> json) {
    return _$MatchModelFromJson(json);
  }

  /// Conversion vers JSON
  Map<String, dynamic> toJson() => _$MatchModelToJson(this);

  /// Conversion vers un Map pour Firestore (sans id)
  Map<String, dynamic> toFirestore() {
    final json = toJson();
    json.remove('id');
    return json;
  }

  /// Conversion depuis une entité MatchEntity
  factory MatchModel.fromEntity(MatchEntity match) {
    return MatchModel(
      id: match.id,
      userId: match.userId,
      animalId: match.animalId,
      targetUserId: match.targetUserId,
      targetAnimalId: match.targetAnimalId,
      swipeType: match.swipeType,
      matchedAt: match.matchedAt,
      createdAt: match.createdAt,
    );
  }

  /// Conversion vers une entité MatchEntity
  MatchEntity toEntity() {
    return MatchEntity(
      id: id,
      userId: userId,
      animalId: animalId,
      targetUserId: targetUserId,
      targetAnimalId: targetAnimalId,
      swipeType: swipeType,
      matchedAt: matchedAt,
      createdAt: createdAt,
    );
  }
}
