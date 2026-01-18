# Guide - Ajouter les Apps sur Firebase Console

Ce guide vous explique comment ajouter Android, iOS et Web dans votre projet Firebase.

---

## 📋 Prérequis

1. **Compte Firebase** : Avoir un compte Google/Firebase
2. **Projet Firebase** : Projet créé sur [Firebase Console](https://console.firebase.google.com/)
3. **Informations du projet** :
   - **Android** : `applicationId` (package name)
   - **iOS** : `Bundle Identifier`
   - **Web** : Domaine (optionnel)

---

## 🚀 ÉTAPE 1 : Créer/Accéder au Projet Firebase

1. Allez sur [Firebase Console](https://console.firebase.google.com/)
2. **Créer un projet** (ou sélectionner un projet existant)
   - Nom du projet : `Animal Match` (ou autre)
   - Acceptez les conditions
   - Désactivez Google Analytics si non nécessaire (ou activez-le)
   - Cliquez sur **Créer le projet**

---

## 🤖 ÉTAPE 2 : Ajouter l'App ANDROID

### 2.1 Sur Firebase Console

1. Dans le tableau de bord du projet, cliquez sur **l'icône Android** (📱)
2. Remplissez le formulaire :
   - **Nom du package Android** : `com.yourcompany.animalmatch` 
     - ⚠️ **IMPORTANT** : Vérifiez dans `android/app/build.gradle` la valeur de `applicationId`
   - **Alias d'application (optionnel)** : `Animal Match Android`
   - **Certificat de signature SHA-1 (optionnel)** : Laissez vide pour l'instant
3. Cliquez sur **Enregistrer l'application**

### 2.2 Télécharger google-services.json

1. Téléchargez le fichier `google-services.json`
2. **Placez-le** dans : `android/app/google-services.json`
   - ⚠️ **Ne placez PAS** dans `android/` mais bien dans `android/app/`

### 2.3 Configurer build.gradle

#### `android/build.gradle` (niveau projet) :

Assurez-vous d'avoir dans `dependencies` :

```gradle
dependencies {
    classpath 'com.android.tools.build:gradle:7.3.0'  // ou version supérieure
    classpath 'com.google.gms:google-services:4.4.0'  // ✅ Ajouter cette ligne
}
```

#### `android/app/build.gradle` (niveau app) :

En **bas du fichier**, ajoutez :

```gradle
// En haut du fichier, dans les plugins
plugins {
    id 'com.android.application'
    id 'kotlin-android'
    id 'com.google.gms.google-services'  // ✅ Ajouter cette ligne
}

// OU si vous utilisez l'ancienne syntaxe, en bas du fichier :
apply plugin: 'com.google.gms.google-services'
```

### 2.4 Vérifier le package name

Dans `android/app/build.gradle`, vérifiez :

```gradle
android {
    namespace "com.yourcompany.animalmatch"  // Doit correspondre à Firebase
    defaultConfig {
        applicationId "com.yourcompany.animalmatch"  // ✅ Même valeur
    }
}
```

---

## 🍎 ÉTAPE 3 : Ajouter l'App iOS

### 3.1 Sur Firebase Console

1. Dans le tableau de bord, cliquez sur **l'icône iOS** (🍎)
2. Remplissez le formulaire :
   - **Bundle ID** : `com.yourcompany.animalmatch`
     - ⚠️ **IMPORTANT** : Vérifiez dans Xcode (`ios/Runner.xcworkspace`) le Bundle Identifier
   - **Alias d'application (optionnel)** : `Animal Match iOS`
   - **App Store ID (optionnel)** : Laissez vide
3. Cliquez sur **Enregistrer l'application**

### 3.2 Télécharger GoogleService-Info.plist

1. Téléchargez le fichier `GoogleService-Info.plist`
2. **Ouvrez Xcode** : `ios/Runner.xcworkspace`
3. **Glisser-déposer** le fichier dans le projet Runner (dans le dossier `Runner`)
4. ⚠️ **IMPORTANT** : Cochez :
   - ✅ **Copy items if needed**
   - ✅ Cible **Runner**
   - ✅ **Ne PAS cocher** "Add to targets"

### 3.3 Vérifier le Bundle ID dans Xcode

1. Dans Xcode, sélectionnez le projet **Runner**
2. Onglet **Signing & Capabilities**
3. Vérifiez que **Bundle Identifier** correspond à celui dans Firebase
   - Exemple : `com.yourcompany.animalmatch`

### 3.4 Installer les Pods

Exécutez dans le terminal :

```bash
cd ios
pod install
cd ..
```

---

## 🌐 ÉTAPE 4 : Ajouter l'App WEB

### 4.1 Sur Firebase Console

1. Dans le tableau de bord, cliquez sur **l'icône Web** (</>)
2. Remplissez le formulaire :
   - **Alias d'application** : `Animal Match Web`
   - **Cochez** : ✅ Configurer Firebase Hosting (optionnel)
3. Cliquez sur **Enregistrer l'application**

### 4.2 Configuration Firebase pour Web

Vous obtiendrez un objet de configuration comme :

```javascript
const firebaseConfig = {
  apiKey: "AIza...",
  authDomain: "your-project.firebaseapp.com",
  projectId: "your-project-id",
  storageBucket: "your-project.appspot.com",
  messagingSenderId: "123456789",
  appId: "1:123456789:web:abc123"
};
```

### 4.3 Utiliser dans Flutter

Flutter utilise automatiquement la configuration via `firebase_options.dart` (généré).

---

## ⚙️ ÉTAPE 5 : Générer firebase_options.dart

### 5.1 Installer FlutterFire CLI

```bash
dart pub global activate flutterfire_cli
```

### 5.2 Configurer Firebase dans le projet

Dans le répertoire racine du projet :

```bash
flutterfire configure
```

**Ce script va :**
- Vous demander de sélectionner le projet Firebase
- Vous demander les plateformes (Android, iOS, Web)
- Générer automatiquement `lib/core/firebase/firebase_options.dart`

---

## 📁 Structure des Fichiers Après Configuration

```
Diana/
├── android/
│   └── app/
│       └── google-services.json  ✅ (Android)
├── ios/
│   └── Runner/
│       └── GoogleService-Info.plist  ✅ (iOS - dans Xcode)
└── lib/
    └── core/
        └── firebase/
            └── firebase_options.dart  ✅ (Généré par flutterfire configure)
```

---

## ✅ ÉTAPE 6 : Activer les Services Firebase

Dans Firebase Console, activez les services nécessaires :

### 6.1 Authentication
1. Allez dans **Authentication** → **Get started**
2. Activez les méthodes de connexion :
   - ✅ **Email/Password**
   - ✅ **Google** (nécessite configuration supplémentaire)
   - ✅ **Facebook** (nécessite configuration supplémentaire)
   - ✅ **Apple** (pour iOS)

### 6.2 Cloud Firestore
1. Allez dans **Firestore Database** → **Create database**
2. Choisir le mode :
   - **Test mode** (développement - règles permissives)
   - **Production mode** (règles strictes)
3. Choisir une région (ex: `europe-west1`)

### 6.3 Firebase Storage (pour les images)
1. Allez dans **Storage** → **Get started**
2. Utiliser les mêmes règles que Firestore pour commencer

### 6.4 Cloud Messaging (pour notifications push)
1. Allez dans **Cloud Messaging**
2. Pas de configuration supplémentaire nécessaire pour commencer

---

## 🔧 ÉTAPE 7 : Mettre à Jour main.dart

Une fois `firebase_options.dart` généré, décommentez dans `lib/main.dart` :

```dart
import 'package:firebase_core/firebase_core.dart';
import 'core/firebase/firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // ✅ Décommenter ces lignes
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // ... reste du code
}
```

---

## 🧪 ÉTAPE 8 : Tester la Configuration

### Test Android
```bash
flutter run -d android
```

### Test iOS
```bash
flutter run -d ios
```

### Test Web
```bash
flutter run -d chrome
```

Vérifiez dans les logs qu'il n'y a pas d'erreur Firebase.

---

## 📝 Checklist Finale

- [ ] Projet Firebase créé
- [ ] App Android ajoutée dans Firebase Console
- [ ] `google-services.json` placé dans `android/app/`
- [ ] `build.gradle` configuré avec Google Services
- [ ] App iOS ajoutée dans Firebase Console
- [ ] `GoogleService-Info.plist` ajouté dans Xcode
- [ ] Bundle ID vérifié dans Xcode
- [ ] App Web ajoutée dans Firebase Console
- [ ] `flutterfire configure` exécuté
- [ ] `firebase_options.dart` généré
- [ ] Firebase initialisé dans `main.dart`
- [ ] Authentication activée
- [ ] Firestore créé
- [ ] Storage activé (si nécessaire)

---

## ⚠️ Problèmes Courants

### Erreur : "google-services.json not found"
- Vérifiez que le fichier est bien dans `android/app/` et non `android/`

### Erreur : "DefaultFirebaseOptions not found"
- Exécutez `flutterfire configure`
- Vérifiez que `firebase_options.dart` existe

### Erreur iOS : "GoogleService-Info.plist not found"
- Vérifiez que le fichier est ajouté dans Xcode (pas juste copié)
- Réinstallez les pods : `cd ios && pod install && cd ..`

### Erreur : "Package name mismatch"
- Vérifiez que `applicationId` (Android) correspond à Firebase Console
- Vérifiez que `Bundle ID` (iOS) correspond à Firebase Console

---

## 🔐 Sécurité - Règles Firestore (Important!)

Une fois en production, configurez les règles Firestore dans **Firestore Database → Rules** :

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /{document=**} {
      allow read, write: if request.auth != null;
    }
  }
}
```

⚠️ **Cette règle est PERMISSIVE** - adaptez-la selon vos besoins. Voir `FIRESTORE_STRUCTURE.md` pour des règles plus sécurisées.

---

## 📚 Ressources

- [Documentation Firebase Flutter](https://firebase.flutter.dev/)
- [Firebase Console](https://console.firebase.google.com/)
- [FlutterFire CLI](https://firebase.flutter.dev/docs/cli/)

---

Une fois ces étapes terminées, votre application sera configurée sur les 3 plateformes ! 🎉
