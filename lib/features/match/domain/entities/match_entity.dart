import 'package:equatable/equatable.dart';

/// Type de swipe
enum SwipeType {
  like,
  pass,
}

/// Entité Match
class MatchEntity extends Equatable {
  const MatchEntity({
    required this.id,
    required this.userId,
    required this.animalId,
    required this.targetUserId,
    required this.targetAnimalId,
    required this.swipeType,
    this.matchedAt,
    this.createdAt,
  });

  final String id;
  final String userId; // Utilisateur qui fait le swipe
  final String animalId; // Animal de l'utilisateur qui swipe
  final String targetUserId; // Utilisateur cible
  final String targetAnimalId; // Animal cible
  final SwipeType swipeType;
  final DateTime? matchedAt; // Date du match (si like mutuel)
  final DateTime? createdAt;

  @override
  List<Object?> get props => [
        id,
        userId,
        animalId,
        targetUserId,
        targetAnimalId,
        swipeType,
        matchedAt,
        createdAt,
      ];
}

/// Entité pour les préférences de filtrage
class MatchFilter extends Equatable {
  const MatchFilter({
    this.species,
    this.minAge,
    this.maxAge,
    this.maxDistance,
    this.status,
  });

  final List<String>? species; // Espèces recherchées
  final int? minAge; // Âge minimum (en mois)
  final int? maxAge; // Âge maximum (en mois)
  final double? maxDistance; // Distance max en km
  final List<String>? status; // Statuts recherchés (adoption, meeting, etc.)

  @override
  List<Object?> get props => [species, minAge, maxAge, maxDistance, status];
}
