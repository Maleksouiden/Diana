import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:json_annotation/json_annotation.dart';

import '../../domain/entities/report_entity.dart';

part 'report_model.g.dart';

/// Modèle Report pour la couche Data (Firestore)
@JsonSerializable()
class ReportModel extends ReportEntity {
  const ReportModel({
    required super.id,
    required super.reporterId,
    required super.reportType,
    required super.reportReason,
    super.targetUserId,
    super.targetAnimalId,
    super.targetMessageId,
    super.targetAdoptionId,
    super.description,
    super.status,
    super.adminNotes,
    super.resolvedBy,
    super.createdAt,
    super.updatedAt,
    super.resolvedAt,
  });

  /// Conversion depuis un document Firestore
  factory ReportModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    data['id'] = doc.id;
    return ReportModel.fromJson(data);
  }

  /// Conversion depuis JSON
  factory ReportModel.fromJson(Map<String, dynamic> json) {
    return _$ReportModelFromJson(json);
  }

  /// Conversion vers JSON
  Map<String, dynamic> toJson() => _$ReportModelToJson(this);

  /// Conversion vers un Map pour Firestore (sans id)
  Map<String, dynamic> toFirestore() {
    final json = toJson();
    json.remove('id');
    return json;
  }

  /// Conversion depuis une entité ReportEntity
  factory ReportModel.fromEntity(ReportEntity report) {
    return ReportModel(
      id: report.id,
      reporterId: report.reporterId,
      reportType: report.reportType,
      reportReason: report.reportReason,
      targetUserId: report.targetUserId,
      targetAnimalId: report.targetAnimalId,
      targetMessageId: report.targetMessageId,
      targetAdoptionId: report.targetAdoptionId,
      description: report.description,
      status: report.status,
      adminNotes: report.adminNotes,
      resolvedBy: report.resolvedBy,
      createdAt: report.createdAt,
      updatedAt: report.updatedAt,
      resolvedAt: report.resolvedAt,
    );
  }

  /// Conversion vers une entité ReportEntity
  ReportEntity toEntity() {
    return ReportEntity(
      id: id,
      reporterId: reporterId,
      reportType: reportType,
      reportReason: reportReason,
      targetUserId: targetUserId,
      targetAnimalId: targetAnimalId,
      targetMessageId: targetMessageId,
      targetAdoptionId: targetAdoptionId,
      description: description,
      status: status,
      adminNotes: adminNotes,
      resolvedBy: resolvedBy,
      createdAt: createdAt,
      updatedAt: updatedAt,
      resolvedAt: resolvedAt,
    );
  }
}
