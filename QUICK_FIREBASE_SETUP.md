# 🚀 Configuration Firebase Rapide - Checklist

Guide rapide pour ajouter les apps Android, iOS et Web sur Firebase.

---

## ⚡ Méthode RAPIDE (Recommandée)

### 1. Installer FlutterFire CLI
```bash
dart pub global activate flutterfire_cli
```

### 2. Se connecter à Firebase
```bash
firebase login
```

### 3. Configurer automatiquement
```bash
flutterfire configure
```

**Cette commande fait TOUT automatiquement** :
- Détecte votre projet Firebase
- Génère `firebase_options.dart`
- Configure Android et iOS
- Prépare Web

---

## 📋 Informations Nécessaires AVANT d'ajouter les apps

### Pour Android :
Votre **Package Name** (à trouver dans le projet) :
- Ouvrir : `android/app/build.gradle`
- Chercher : `applicationId` ou `namespace`
- Exemple : `com.yourcompany.animalmatch`

### Pour iOS :
Votre **Bundle Identifier** :
- Ouvrir Xcode : `ios/Runner.xcworkspace`
- Projet → Runner → Signing & Capabilities
- Bundle Identifier : `com.yourcompany.animalmatch`

---

## 🌐 Ajouter Manuellement sur Firebase Console

### URL : [Firebase Console](https://console.firebase.google.com/)

### Étape 1 : Créer le Projet (si pas encore fait)
1. Cliquer sur **"Ajouter un projet"**
2. Nom : `Animal Match` (ou autre)
3. Continuer → Continuer → Créer le projet

### Étape 2 : Ajouter Android 📱
1. Cliquer sur l'icône **Android** (<img src="https://cdn.jsdelivr.net/gh/devicons/devicon/icons/android/android-original.svg" width="16" height="16">)
2. **Package name** : `com.yourcompany.animalmatch` ⚠️ **À modifier selon votre projet**
3. Alias : `Animal Match Android` (optionnel)
4. **Enregistrer**
5. **Télécharger** `google-services.json`
6. **Placer** dans : `android/app/google-services.json`

### Étape 3 : Ajouter iOS 🍎
1. Cliquer sur l'icône **iOS** (<img src="https://cdn.jsdelivr.net/gh/devicons/devicon/icons/apple/apple-original.svg" width="16" height="16">)
2. **Bundle ID** : `com.yourcompany.animalmatch` ⚠️ **À modifier selon votre projet**
3. Alias : `Animal Match iOS` (optionnel)
4. **Enregistrer**
5. **Télécharger** `GoogleService-Info.plist`
6. **Ouvrir** Xcode : `ios/Runner.xcworkspace`
7. **Glisser-déposer** le fichier dans le projet Runner
8. ✅ Cocher "Copy items if needed" et "Runner"

### Étape 4 : Ajouter Web 🌐
1. Cliquer sur l'icône **Web** (</>)
2. Alias : `Animal Match Web`
3. **Enregistrer**
4. (Configuration automatique via `flutterfire configure`)

---

## ⚙️ Configurations à Vérifier

### Android : `android/app/build.gradle`

Vérifier en **bas du fichier** :
```gradle
apply plugin: 'com.google.gms.google-services'
```

Et dans `android/build.gradle` (niveau projet) :
```gradle
dependencies {
    classpath 'com.google.gms:google-services:4.4.0'
}
```

### iOS : Installer les Pods
```bash
cd ios
pod install
cd ..
```

---

## ✅ Activer les Services dans Firebase Console

Après avoir ajouté les apps, activez :

### 1. Authentication
- **Firebase Console** → **Authentication** → **Get started**
- **Sign-in method** → Activer :
  - ✅ Email/Password
  - ✅ Google
  - ✅ Facebook (si nécessaire)
  - ✅ Apple (si nécessaire)

### 2. Firestore Database
- **Firestore Database** → **Create database**
- Mode : **Test mode** (pour développement)
- Région : Choisir (ex: `europe-west1`)

### 3. Storage (optionnel)
- **Storage** → **Get started**
- Utiliser les mêmes règles que Firestore

---

## 🔧 Après Configuration

### Mettre à jour `lib/main.dart`

Décommenter :
```dart
import 'package:firebase_core/firebase_core.dart';
import 'core/firebase/firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // ... reste du code
}
```

---

## 📁 Fichiers à Vérifier Après Configuration

```
✅ android/app/google-services.json
✅ ios/Runner/GoogleService-Info.plist (visible dans Xcode)
✅ lib/core/firebase/firebase_options.dart
```

---

## 🧪 Tester

```bash
# Android
flutter run -d android

# iOS
flutter run -d ios

# Web
flutter run -d chrome
```

---

## ⚠️ Points Importants

1. **Package Name / Bundle ID** doivent être **identiques** entre :
   - Firebase Console
   - `build.gradle` (Android)
   - Xcode (iOS)

2. **Fichiers de configuration** :
   - `google-services.json` → `android/app/` (pas `android/`)
   - `GoogleService-Info.plist` → Ajouté via Xcode (pas juste copié)

3. **FlutterFire CLI** est la méthode la plus simple et recommandée !

---

## 📚 Documentation Complète

Pour plus de détails, voir : `FIREBASE_ADD_APPS_GUIDE.md`
