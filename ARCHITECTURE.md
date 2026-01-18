# Architecture du Projet Diana

Ce document explique l'architecture Clean Architecture + MVVM utilisée dans l'application.

## Vue d'ensemble

L'application suit une architecture en couches séparées, garantissant la séparation des responsabilités et la maintenabilité du code.

```
┌─────────────────────────────────────────┐
│         Presentation Layer              │
│  (Views, ViewModels, Providers)         │
└─────────────────┬───────────────────────┘
                  │
┌─────────────────▼───────────────────────┐
│          Domain Layer                   │
│  (Entities, Use Cases, Repositories)    │
└─────────────────┬───────────────────────┘
                  │
┌─────────────────▼───────────────────────┐
│           Data Layer                    │
│  (Models, DataSources, Repositories)    │
└─────────────────────────────────────────┘
```

## Structure des couches

### 1. Core Layer (`lib/core/`)

Contient les éléments partagés utilisés par toutes les couches :

- **constants/** : Constantes globales de l'application
- **errors/** : Classes d'erreurs et exceptions personnalisées
- **network/** : Configuration réseau (NetworkInfo)
- **routes/** : Définition des routes
- **theme/** : Configuration du thème Material 3
- **di/** : Injection de dépendances (GetIt)
- **utils/** : Utilitaires partagés (validators, etc.)
- **firebase/** : Configuration Firebase

### 2. Domain Layer (`lib/domain/`)

**Couche métier** - Indépendante de Flutter et des frameworks externes :

- **entities/** : Entités métier (User, etc.)
- **repositories/** : Interfaces des repositories (contracts)
- **usecases/** : Cas d'usage métier (SignInUseCase, SignUpUseCase)

**Principe** : Cette couche ne dépend d'aucune autre couche.

### 3. Data Layer (`lib/data/`)

**Couche de données** - Implémente les interfaces du Domain :

- **models/** : Modèles de données (UserModel avec sérialisation JSON)
- **datasources/** : Sources de données (Remote, Local)
- **repositories/** : Implémentations concrètes des repositories

**Responsabilités** :
- Gérer la communication avec Firebase/API
- Convertir les modèles en entités
- Gérer le cache local si nécessaire

### 4. Presentation Layer (`lib/presentation/`)

**Couche d'interface utilisateur** - Utilise Riverpod pour la gestion d'état :

- **views/** : Écrans de l'application (LoginView, HomeView, etc.)
- **viewmodels/** : ViewModels (AuthViewModel) - Logique de présentation
- **providers/** : Providers Riverpod pour l'injection
- **widgets/** : Widgets réutilisables

**Pattern MVVM** :
- **Model** : Entities du Domain
- **View** : Widgets Flutter (Views)
- **ViewModel** : StateNotifier avec Riverpod

## Flux de données

### Exemple : Connexion utilisateur

```
1. LoginView (UI)
   ↓ (appel)
2. AuthViewModel.signIn()
   ↓ (appel)
3. SignInUseCase()
   ↓ (appel)
4. AuthRepository.signInWithEmailAndPassword()
   ↓ (implémentation)
5. AuthRepositoryImpl
   ↓ (appel)
6. AuthRemoteDataSource (Firebase)
   ↓ (retour)
7. UserModel → User Entity
   ↓ (retour via Either<Failure, User>)
8. AuthViewModel (update state)
   ↓ (notify listeners)
9. LoginView (rebuild UI)
```

## Gestion d'erreurs

Utilisation de **Either<Failure, Success>** (dartz) :

```dart
Future<Either<Failure, User>> signIn(...) {
  // En cas de succès : Right(User)
  // En cas d'erreur : Left(Failure)
}
```

Types de `Failure` :
- `ServerFailure` : Erreur serveur
- `NetworkFailure` : Problème de connexion
- `AuthFailure` : Erreur d'authentification
- `CacheFailure` : Erreur de cache
- `ValidationFailure` : Erreur de validation

## State Management (Riverpod)

### Providers

Les providers Riverpod sont définis dans `presentation/providers/` :

```dart
final authViewModelProvider = StateNotifierProvider<AuthViewModel, AuthState>((ref) {
  return AuthViewModel(...);
});
```

### ViewModels

Les ViewModels étendent `StateNotifier` et gèrent l'état :

```dart
class AuthViewModel extends StateNotifier<AuthState> {
  // Logique métier pour l'UI
}
```

## Injection de dépendances

Utilisation de **GetIt** dans `core/di/injection_container.dart` :

```dart
sl.registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl(...));
```

Les providers Riverpod récupèrent les dépendances via GetIt.

## Firebase Integration

Firebase est intégré dans la couche Data :

- **AuthRemoteDataSource** : Utilise `FirebaseAuth`
- Configuration via `firebase_options.dart` (généré par FlutterFire CLI)

## Bonnes pratiques

1. **Séparation des couches** : Chaque couche ne dépend que des couches inférieures
2. **Immutabilité** : Utilisation de classes immutables (Equatable)
3. **Type Safety** : Utilisation de Either pour gérer les erreurs de manière type-safe
4. **Testabilité** : Architecture facilitant les tests unitaires
5. **Code généré** : Utilisation de `json_serializable` pour les modèles

## Prochaines étapes

Pour ajouter une nouvelle fonctionnalité :

1. Créer l'**Entity** dans `domain/entities/`
2. Créer l'**interface Repository** dans `domain/repositories/`
3. Créer les **Use Cases** dans `domain/usecases/`
4. Créer le **Model** dans `data/models/`
5. Créer le **DataSource** dans `data/datasources/`
6. Implémenter le **Repository** dans `data/repositories/`
7. Créer le **ViewModel** dans `presentation/viewmodels/`
8. Créer les **Providers** dans `presentation/providers/`
9. Créer la **View** dans `presentation/views/`
