# Configuration Firebase

Ce document explique comment configurer Firebase pour l'application Diana.

## Prérequis

- Un compte Firebase
- Flutter CLI installé
- FlutterFire CLI installé

## Étapes de configuration

### 1. Installer FlutterFire CLI

```bash
dart pub global activate flutterfire_cli
```

### 2. Se connecter à Firebase

```bash
firebase login
```

### 3. Configurer Firebase pour le projet

Depuis la racine du projet :

```bash
flutterfire configure
```

Cette commande va :
- Détecter vos projets Firebase
- Vous demander de sélectionner un projet
- Générer automatiquement les fichiers de configuration pour Android et iOS
- Créer le fichier `lib/core/firebase/firebase_options.dart`

### 4. Activer les services Firebase nécessaires

Dans la console Firebase, activer :

#### Authentication
1. Aller dans **Authentication** > **Sign-in method**
2. Activer **Email/Password**

#### Firestore Database
1. Aller dans **Firestore Database**
2. Créer une base de données en mode test (ou production selon vos besoins)
3. Choisir une région

#### Storage
1. Aller dans **Storage**
2. Créer un bucket de stockage

### 5. Activer l'initialisation Firebase dans le code

Une fois la configuration terminée, décommenter les lignes dans `lib/main.dart` :

```dart
await Firebase.initializeApp(
  options: DefaultFirebaseOptions.currentPlatform,
);
```

Et importer le fichier de configuration :

```dart
import 'core/firebase/firebase_options.dart';
```

## Structure des fichiers

Après configuration, vous devriez avoir :

```
android/app/google-services.json          # Configuration Android
ios/Runner/GoogleService-Info.plist      # Configuration iOS
lib/core/firebase/firebase_options.dart  # Options générées
```

## Vérification

Pour vérifier que Firebase est bien configuré :

1. Lancer l'application : `flutter run`
2. Vérifier qu'aucune erreur Firebase n'apparaît dans les logs
3. Tester la connexion/inscription depuis l'écran de login

## Note

Les fichiers `google-services.json` et `GoogleService-Info.plist` contiennent des informations sensibles et ne doivent **jamais** être commités dans un repository public sans configuration appropriée.
