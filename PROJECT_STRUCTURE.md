# Structure du Projet Animal Match App

## Vue d'ensemble

Le projet suit une architecture **Feature-Based** avec séparation claire des responsabilités.

## Structure des dossiers

```
lib/
├── core/                          # Éléments partagés entre toutes les features
│   ├── constants/
│   │   ├── app_constants.dart    # Constantes globales (URLs, timeouts, etc.)
│   │   └── app_strings.dart      # Chaînes de caractères de l'application
│   ├── theme/
│   │   ├── app_theme.dart        # Configuration Material 3 (light/dark)
│   │   └── app_colors.dart       # Palette de couleurs
│   ├── utils/
│   │   ├── validators.dart       # Validateurs de formulaires
│   │   └── app_logger.dart       # Système de logging
│   ├── widgets/
│   │   ├── loading_widget.dart   # Widget de chargement réutilisable
│   │   ├── error_widget.dart     # Widget d'erreur réutilisable
│   │   └── app_scaffold.dart     # Scaffold personnalisé
│   ├── routing/
│   │   └── app_router.dart       # Configuration GoRouter
│   └── error/
│       ├── error_handler.dart    # Gestionnaire d'erreurs avec SnackBar
│       └── error_widget_global.dart  # Configuration erreurs globales
│
├── features/                      # Fonctionnalités de l'application
│   ├── auth/                     # Authentification
│   │   └── presentation/
│   │       └── pages/
│   │           ├── splash_page.dart
│   │           └── login_page.dart
│   ├── user/                     # Profil utilisateur
│   │   └── presentation/
│   │       └── pages/
│   │           └── user_profile_page.dart
│   ├── animal/                   # Gestion des animaux
│   │   └── presentation/
│   │       └── pages/
│   │           └── animals_list_page.dart
│   ├── match/                    # Système de matching
│   │   └── presentation/
│   │       └── pages/
│   │           └── match_page.dart
│   ├── chat/                     # Messagerie
│   │   └── presentation/
│   │       └── pages/
│   │           └── chat_list_page.dart
│   ├── adoption/                 # Processus d'adoption
│   │   └── presentation/
│   │       └── pages/
│   │           └── adoption_page.dart
│   ├── favorites/                # Favoris
│   │   └── presentation/
│   │       └── pages/
│   │           └── favorites_page.dart
│   ├── moderation/               # Modération
│   │   └── presentation/
│   │       └── pages/
│   │           └── moderation_page.dart
│   └── admin/                    # Administration
│       └── presentation/
│           └── pages/
│               └── admin_dashboard_page.dart
│
├── app.dart                      # Widget racine avec configuration MaterialApp.router
└── main.dart                     # Point d'entrée de l'application
```

## Architecture des Features

Chaque feature devrait idéalement suivre cette structure (à implémenter selon les besoins) :

```
feature/
 ├── data/                        # Couche données
 │   ├── models/                  # Modèles de données
 │   ├── datasources/             # Sources de données (API, Local)
 │   └── repositories/            # Implémentations des repositories
 ├── domain/                      # Couche métier
 │   ├── entities/                # Entités métier
 │   ├── repositories/            # Interfaces des repositories
 │   └── usecases/                # Cas d'usage métier
 └── presentation/                # Couche présentation
     ├── pages/                   # Pages/écrans
     ├── widgets/                 # Widgets spécifiques à la feature
     └── providers/               # Providers Riverpod
```

## Technologies utilisées

- **Riverpod** : State management (providers dans chaque feature)
- **GoRouter** : Navigation déclarative avec routes typées
- **Material 3** : Design system moderne avec thème light/dark

## Prochaines étapes

Pour développer une nouvelle feature :

1. Créer la structure de dossiers dans `features/nom_feature/`
2. Ajouter les pages dans `presentation/pages/`
3. Créer les providers Riverpod dans `presentation/providers/`
4. Ajouter les routes dans `core/routing/app_router.dart`
5. Implémenter la logique métier (domain/data) selon les besoins
