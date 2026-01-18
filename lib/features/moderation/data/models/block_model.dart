import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:json_annotation/json_annotation.dart';

import '../../domain/entities/block_entity.dart';

part 'block_model.g.dart';

/// Modèle Block pour la couche Data (Firestore)
@JsonSerializable()
class BlockModel extends BlockEntity {
  const BlockModel({
    required super.id,
    required super.blockerId,
    required super.blockedId,
    super.reason,
    super.createdAt,
  });

  /// Conversion depuis un document Firestore
  factory BlockModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    data['id'] = doc.id;
    return BlockModel.fromJson(data);
  }

  /// Conversion depuis JSON
  factory BlockModel.fromJson(Map<String, dynamic> json) {
    return _$BlockModelFromJson(json);
  }

  /// Conversion vers JSON
  Map<String, dynamic> toJson() => _$BlockModelToJson(this);

  /// Conversion depuis une entité BlockEntity
  factory BlockModel.fromEntity(BlockEntity block) {
    return BlockModel(
      id: block.id,
      blockerId: block.blockerId,
      blockedId: block.blockedId,
      reason: block.reason,
      createdAt: block.createdAt,
    );
  }

  /// Conversion vers une entité BlockEntity
  BlockEntity toEntity() {
    return BlockEntity(
      id: id,
      blockerId: blockerId,
      blockedId: blockedId,
      reason: reason,
      createdAt: createdAt,
    );
  }
}
