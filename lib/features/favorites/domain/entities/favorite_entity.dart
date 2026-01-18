import 'package:equatable/equatable.dart';

/// Entité Favori (animal sauvegardé)
class FavoriteEntity extends Equatable {
  const FavoriteEntity({
    required this.id,
    required this.userId,
    required this.animalId,
    this.createdAt,
  });

  final String id;
  final String userId; // Utilisateur qui a ajouté en favoris
  final String animalId; // Animal favorisé
  final DateTime? createdAt;

  @override
  List<Object?> get props => [id, userId, animalId, createdAt];
}
