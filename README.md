# Animal Match App

Application Flutter pour le matching et l'adoption d'animaux.

## Architecture

L'application suit une architecture **Feature-Based** organisée par fonctionnalités :

```
lib/
 ├── core/                    # Éléments partagés
 │   ├── constants/          # Constantes
 │   ├── theme/              # Thème Material 3
 │   ├── utils/              # Utilitaires
 │   ├── widgets/            # Widgets réutilisables
 │   ├── routing/            # Configuration GoRouter
 │   └── error/              # Gestion d'erreurs globale
 ├── features/               # Fonctionnalités
 │   ├── auth/              # Authentification
 │   ├── user/              # Profil utilisateur
 │   ├── animal/            # Gestion des animaux
 │   ├── match/             # Système de matching
 │   ├── chat/              # Messagerie
 │   ├── adoption/          # Processus d'adoption
 │   ├── favorites/         # Favoris
 │   ├── moderation/        # Modération
 │   └── admin/             # Administration
 ├── app.dart               # Widget racine
 └── main.dart              # Point d'entrée
```

## Technologies

- **Flutter** (stable)
- **Riverpod** - State management
- **GoRouter** - Navigation déclarative
- **Material 3** - Design System

## Installation

```bash
# Installer les dépendances
flutter pub get

# Lancer l'application
flutter run
```

## Structure des Features

Chaque feature suit une structure cohérente :

```
feature/
 ├── data/              # Modèles et sources de données
 ├── domain/            # Logique métier (entities, usecases)
 └── presentation/      # Interface utilisateur
     ├── pages/        # Pages/écrans
     ├── widgets/      # Widgets spécifiques à la feature
     └── providers/    # Providers Riverpod
```

## Navigation

La navigation est gérée par **GoRouter** dans `lib/core/routing/app_router.dart`.

## Gestion des erreurs

- `ErrorHandler` : Gestionnaire d'erreurs avec SnackBar
- `GlobalErrorWidgetConfig` : Configuration des erreurs non gérées
- Widgets d'erreur réutilisables dans `core/widgets/`

## Thème

Le thème Material 3 est configuré dans `lib/core/theme/app_theme.dart` avec support du mode sombre.
