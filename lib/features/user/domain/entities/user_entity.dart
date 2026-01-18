import 'package:equatable/equatable.dart';

/// Types de préférences utilisateur
enum UserPreference {
  adoption,
  meeting,
  walk,
}

/// Entité User complète du domaine (profil utilisateur)
class UserEntity extends Equatable {
  const UserEntity({
    required this.id,
    required this.email,
    this.name,
    this.bio,
    this.location,
    this.photoUrl,
    this.phoneNumber,
    this.preferences = const [],
    this.animalIds = const [],
    this.createdAt,
    this.updatedAt,
  });

  final String id;
  final String email;
  final String? name;
  final String? bio;
  final String? location;
  final String? photoUrl;
  final String? phoneNumber;
  final List<UserPreference> preferences;
  final List<String> animalIds; // IDs des animaux de l'utilisateur
  final DateTime? createdAt;
  final DateTime? updatedAt;

  /// Crée une copie avec des valeurs modifiées
  UserEntity copyWith({
    String? id,
    String? email,
    String? name,
    String? bio,
    String? location,
    String? photoUrl,
    String? phoneNumber,
    List<UserPreference>? preferences,
    List<String>? animalIds,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return UserEntity(
      id: id ?? this.id,
      email: email ?? this.email,
      name: name ?? this.name,
      bio: bio ?? this.bio,
      location: location ?? this.location,
      photoUrl: photoUrl ?? this.photoUrl,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      preferences: preferences ?? this.preferences,
      animalIds: animalIds ?? this.animalIds,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [
        id,
        email,
        name,
        bio,
        location,
        photoUrl,
        phoneNumber,
        preferences,
        animalIds,
        createdAt,
        updatedAt,
      ];
}
