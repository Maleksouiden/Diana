import '../../../../features/animal/domain/entities/animal_entity.dart';
import '../../domain/entities/match_entity.dart';

/// Algorithme de matching et filtrage
class MatchingAlgorithm {
  MatchingAlgorithm._();

  /// Filtre les animaux selon les critères
  static List<AnimalEntity> filterAnimals({
    required List<AnimalEntity> animals,
    required MatchFilter filter,
    required String currentUserId,
    required List<MatchEntity> previousSwipes, // Animaux déjà swipés
  }) {
    // Extraire les IDs des animaux déjà swipés
    final swipedAnimalIds = previousSwipes
        .where((swipe) => swipe.userId == currentUserId)
        .map((swipe) => swipe.targetAnimalId)
        .toSet();

    // Filtrer
    return animals.where((animal) {
      // Exclure les animaux déjà swipés
      if (swipedAnimalIds.contains(animal.id)) return false;

      // Exclure les animaux du propriétaire actuel
      if (animal.ownerId == currentUserId) return false;

      // Filtrer par espèce
      if (filter.species != null &&
          filter.species!.isNotEmpty &&
          !filter.species!.contains(_speciesToString(animal.species))) {
        return false;
      }

      // Filtrer par âge
      if (animal.age != null) {
        if (filter.minAge != null && animal.age! < filter.minAge!) {
          return false;
        }
        if (filter.maxAge != null && animal.age! > filter.maxAge!) {
          return false;
        }
      }

      // Filtrer par statut (objectif)
      if (filter.status != null &&
          filter.status!.isNotEmpty &&
          animal.status.isNotEmpty) {
        final hasMatchingStatus = animal.status.any((status) =>
            filter.status!.contains(_statusToString(status)));
        if (!hasMatchingStatus) return false;
      }

      // TODO: Filtrer par distance (nécessite géolocalisation)

      return true;
    }).toList();
  }

  static String _speciesToString(AnimalSpecies species) {
    switch (species) {
      case AnimalSpecies.dog:
        return 'dog';
      case AnimalSpecies.cat:
        return 'cat';
      case AnimalSpecies.rabbit:
        return 'rabbit';
      case AnimalSpecies.bird:
        return 'bird';
      case AnimalSpecies.rodent:
        return 'rodent';
      case AnimalSpecies.reptile:
        return 'reptile';
      case AnimalSpecies.other:
        return 'other';
    }
  }

  static String _statusToString(AnimalStatus status) {
    switch (status) {
      case AnimalStatus.adoption:
        return 'adoption';
      case AnimalStatus.meeting:
        return 'meeting';
      case AnimalStatus.walk:
        return 'walk';
      case AnimalStatus.reproduction:
        return 'reproduction';
    }
  }
}
