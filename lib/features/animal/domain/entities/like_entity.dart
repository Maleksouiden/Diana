import 'package:equatable/equatable.dart';

/// Entité Like (réaction sur un animal)
class LikeEntity extends Equatable {
  const LikeEntity({
    required this.id,
    required this.animalId,
    required this.userId,
    this.createdAt,
  });

  final String id;
  final String animalId; // Animal liké
  final String userId; // Utilisateur qui a liké
  final DateTime? createdAt;

  @override
  List<Object?> get props => [id, animalId, userId, createdAt];
}
