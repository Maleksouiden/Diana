import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:json_annotation/json_annotation.dart';

import '../../domain/entities/adoption_entity.dart';

part 'adoption_request_model.g.dart';

/// Modèle AdoptionRequest pour la couche Data (Firestore)
@JsonSerializable()
class AdoptionRequestModel extends AdoptionRequestEntity {
  const AdoptionRequestModel({
    required super.id,
    required super.adoptionId,
    required super.applicantId,
    required super.message,
    super.status,
    super.createdAt,
    super.updatedAt,
  });

  /// Conversion depuis un document Firestore
  factory AdoptionRequestModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    data['id'] = doc.id;
    return AdoptionRequestModel.fromJson(data);
  }

  /// Conversion depuis JSON
  factory AdoptionRequestModel.fromJson(Map<String, dynamic> json) {
    return _$AdoptionRequestModelFromJson(json);
  }

  /// Conversion vers JSON
  Map<String, dynamic> toJson() => _$AdoptionRequestModelToJson(this);

  /// Conversion depuis une entité AdoptionRequestEntity
  factory AdoptionRequestModel.fromEntity(AdoptionRequestEntity request) {
    return AdoptionRequestModel(
      id: request.id,
      adoptionId: request.adoptionId,
      applicantId: request.applicantId,
      message: request.message,
      status: request.status,
      createdAt: request.createdAt,
      updatedAt: request.updatedAt,
    );
  }

  /// Conversion vers une entité AdoptionRequestEntity
  AdoptionRequestEntity toEntity() {
    return AdoptionRequestEntity(
      id: id,
      adoptionId: adoptionId,
      applicantId: applicantId,
      message: message,
      status: status,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
