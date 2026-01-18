import 'package:equatable/equatable.dart';

/// Espèces d'animaux
enum AnimalSpecies {
  dog,
  cat,
  rabbit,
  bird,
  rodent,
  reptile,
  other,
}

/// Sexe de l'animal
enum AnimalGender {
  male,
  female,
}

/// Caractères/traits de l'animal
enum AnimalTrait {
  friendly,
  energetic,
  calm,
  playful,
  independent,
  sociable,
  shy,
  protective,
}

/// Statut de l'animal
enum AnimalStatus {
  adoption,
  meeting,
  walk,
  reproduction,
}

/// Entité Animal du domaine
class AnimalEntity extends Equatable {
  const AnimalEntity({
    required this.id,
    required this.ownerId,
    required this.name,
    required this.species,
    this.age,
    this.gender,
    this.breed,
    this.weight,
    this.size,
    this.color,
    this.traits = const [],
    this.status = const [],
    this.isVaccinated,
    this.isSterilized,
    this.description,
    this.photos = const [],
    this.videos = const [],
    this.createdAt,
    this.updatedAt,
  });

  final String id;
  final String ownerId; // ID du propriétaire (User)
  final String name;
  final AnimalSpecies species;
  final int? age; // en mois ou années
  final AnimalGender? gender;
  final String? breed; // race
  final double? weight; // en kg
  final double? size; // en cm
  final String? color;
  final List<AnimalTrait> traits;
  final List<AnimalStatus> status;
  final bool? isVaccinated;
  final bool? isSterilized;
  final String? description;
  final List<String> photos; // URLs des photos
  final List<String> videos; // URLs des vidéos
  final DateTime? createdAt;
  final DateTime? updatedAt;

  /// Crée une copie avec des valeurs modifiées
  AnimalEntity copyWith({
    String? id,
    String? ownerId,
    String? name,
    AnimalSpecies? species,
    int? age,
    AnimalGender? gender,
    String? breed,
    double? weight,
    double? size,
    String? color,
    List<AnimalTrait>? traits,
    List<AnimalStatus>? status,
    bool? isVaccinated,
    bool? isSterilized,
    String? description,
    List<String>? photos,
    List<String>? videos,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return AnimalEntity(
      id: id ?? this.id,
      ownerId: ownerId ?? this.ownerId,
      name: name ?? this.name,
      species: species ?? this.species,
      age: age ?? this.age,
      gender: gender ?? this.gender,
      breed: breed ?? this.breed,
      weight: weight ?? this.weight,
      size: size ?? this.size,
      color: color ?? this.color,
      traits: traits ?? this.traits,
      status: status ?? this.status,
      isVaccinated: isVaccinated ?? this.isVaccinated,
      isSterilized: isSterilized ?? this.isSterilized,
      description: description ?? this.description,
      photos: photos ?? this.photos,
      videos: videos ?? this.videos,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [
        id,
        ownerId,
        name,
        species,
        age,
        gender,
        breed,
        weight,
        size,
        color,
        traits,
        status,
        isVaccinated,
        isSterilized,
        description,
        photos,
        videos,
        createdAt,
        updatedAt,
      ];
}
