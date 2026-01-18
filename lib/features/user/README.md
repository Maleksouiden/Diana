# Module User Profile - Documentation

## Architecture

Le module User Profile suit Clean Architecture avec 3 couches :

```
user/
├── domain/                    # Couche métier
│   ├── entities/             # UserEntity avec préférences et animalIds
│   ├── repositories/         # UserRepository (interface)
│   └── usecases/            # Cas d'usage (get, update profile)
├── data/                     # Couche données
│   ├── models/              # UserModel (sérialisation Firestore)
│   ├── datasources/         # UserRemoteDataSource (Firestore)
│   └── repositories/        # UserRepositoryImpl
└── presentation/            # Couche présentation
    ├── controllers/         # UserProfileController (StateNotifier)
    ├── providers/          # Providers Riverpod
    └── pages/             # ProfileScreen, EditProfileScreen
```

## Structure Firestore

### Collection: `users`

Document ID = `userId` (UID Firebase Auth)

```json
{
  "id": "user123",
  "email": "user@example.com",
  "name": "John Doe",
  "bio": "Passionné d'animaux",
  "location": "Paris, France",
  "photoUrl": "https://...",
  "phoneNumber": "+33123456789",
  "preferences": ["adoption", "meeting", "walk"],
  "animalIds": ["animal1", "animal2"],
  "createdAt": "2024-01-01T00:00:00Z",
  "updatedAt": "2024-01-01T00:00:00Z"
}
```

## Fonctionnalités

### ✅ Implémentées

- **Voir le profil** : Affichage complet du profil utilisateur
- **Modifier le profil** : Mise à jour de nom, bio, localisation
- **Gérer les préférences** : Adoption, Rencontre, Balade (multi-sélection)
- **Liste des animaux** : Affichage des IDs des animaux de l'utilisateur
- **Gestion d'état** : Loading, Success, Error avec Riverpod
- **Firestore** : Intégration complète avec synchronisation temps réel

## UserEntity

L'entité User contient :

```dart
class UserEntity {
  final String id;
  final String email;
  final String? name;
  final String? bio;
  final String? location;
  final String? photoUrl;
  final String? phoneNumber;
  final List<UserPreference> preferences;
  final List<String> animalIds;
  final DateTime? createdAt;
  final DateTime? updatedAt;
}
```

### Préférences utilisateur

- `adoption` : Intéressé par l'adoption
- `meeting` : Recherche de rencontres avec d'autres propriétaires
- `walk` : Recherche de partenaires pour balades

## Use Cases

### GetCurrentUserProfileUseCase
Récupère le profil de l'utilisateur actuellement connecté.

### UpdateUserProfilePartialUseCase
Met à jour partiellement le profil (seulement les champs fournis).

## Écrans

### ProfileScreen
- Affichage complet du profil
- Photo de profil
- Informations (nom, email, bio, localisation)
- Préférences affichées en chips
- Liste des animaux (par ID pour l'instant)
- Bouton d'édition

### EditProfileScreen
- Formulaire d'édition
- Champs : nom, bio, localisation
- Sélection multi-préférences (FilterChips)
- Bouton d'upload photo (structure prête, TODO)
- Validation et sauvegarde

## Flux de données

### Chargement du profil

```
ProfileScreen (initState)
  ↓
UserProfileController.loadCurrentUserProfile()
  ↓
GetCurrentUserProfileUseCase()
  ↓
UserRepository.getCurrentUserProfile()
  ↓
UserRemoteDataSource.getCurrentUserProfile() (Firestore)
  ↓
UserModel.fromFirestore() → UserEntity
  ↓
UserProfileState (update)
  ↓
ProfileScreen (rebuild UI)
```

### Mise à jour du profil

```
EditProfileScreen (form submit)
  ↓
UserProfileController.updateProfile()
  ↓
UpdateUserProfilePartialUseCase()
  ↓
UserRepository.updateUserProfilePartial()
  ↓
UserRemoteDataSource.updateUserProfilePartial() (Firestore)
  ↓
UserModel.toFirestore() → Update Firestore
  ↓
UserProfileState (update)
  ↓
EditProfileScreen (pop + success message)
```

## Gestion des erreurs

- **ServerFailure** : Erreurs Firestore
- Affichage via `ErrorHandler` avec SnackBar
- Messages d'erreur traduits en français

## Firestore Security Rules (Recommandé)

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /users/{userId} {
      // Lecture : utilisateur authentifié peut lire son propre profil
      allow read: if request.auth != null && request.auth.uid == userId;
      
      // Écriture : utilisateur authentifié peut modifier son propre profil
      allow write: if request.auth != null && request.auth.uid == userId;
    }
  }
}
```

## Prochaines étapes

### TODO
- [ ] Upload de photo de profil (Firebase Storage)
- [ ] Navigation vers détail d'un animal depuis la liste
- [ ] Ajout/suppression d'animaux depuis le profil
- [ ] Validation des champs (bio max length, etc.)
- [ ] Avatar par défaut avec initiales

### Intégration avec module Animal
Quand le module Animal sera créé, remplacer l'affichage des IDs par des cartes d'animaux avec photos et noms.

## Génération de code

Pour régénérer `user_model.g.dart` :

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

## Tests

Tests recommandés :
- Unit tests : Use cases, Repository
- Widget tests : ProfileScreen, EditProfileScreen
- Integration tests : Flow complet de mise à jour du profil
