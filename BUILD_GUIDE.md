# Guide de Build - Animal Match App

Ce guide détaille les étapes pour créer les builds Android et iOS.

## 📱 Android

### Prérequis
- Android Studio installé
- Flutter SDK configuré
- Java JDK installé
- Keystore pour la signature

### Configuration du Keystore

1. **Créer un keystore** (si vous n'en avez pas déjà un) :
```bash
keytool -genkey -v -keystore ~/animal-match-keystore.jks -keyalg RSA -keysize 2048 -validity 10000 -alias animal-match
```

2. **Créer `android/key.properties`** (à ajouter dans `.gitignore`) :
```properties
storePassword=<votre-mot-de-passe-keystore>
keyPassword=<votre-mot-de-passe-cle>
keyAlias=animal-match
storeFile=<chemin-vers-keystore>/animal-match-keystore.jks
```

3. **Configurer `android/app/build.gradle`** :
```gradle
def keystoreProperties = new Properties()
def keystorePropertiesFile = rootProject.file('key.properties')
if (keystorePropertiesFile.exists()) {
    keystoreProperties.load(new FileInputStream(keystorePropertiesFile))
}

android {
    ...
    signingConfigs {
        release {
            keyAlias keystoreProperties['keyAlias']
            keyPassword keystoreProperties['keyPassword']
            storeFile keystoreProperties['storeFile'] ? file(keystoreProperties['storeFile']) : null
            storePassword keystoreProperties['storePassword']
        }
    }
    buildTypes {
        release {
            signingConfig signingConfigs.release
            ...
        }
    }
}
```

### Build Release

```bash
# Nettoyer le projet
flutter clean

# Obtenir les dépendances
flutter pub get

# Build APK (pour test)
flutter build apk --release

# Build App Bundle (pour Play Store) - RECOMMANDÉ
flutter build appbundle --release
```

L'APK sera dans : `build/app/outputs/flutter-apk/app-release.apk`
L'AAB sera dans : `build/app/outputs/bundle/release/app-release.aab`

### Upload sur Play Store

1. Se connecter à [Google Play Console](https://play.google.com/console)
2. Créer une nouvelle app ou sélectionner une existante
3. Aller dans **Production** > **Créer une nouvelle version**
4. Uploader le fichier `.aab`
5. Remplir les informations requises
6. Soumettre pour review

---

## 🍎 iOS

### Prérequis
- macOS avec Xcode installé
- Compte développeur Apple
- Certificats et provisioning profiles configurés

### Configuration Xcode

1. **Ouvrir le workspace** :
```bash
open ios/Runner.xcworkspace
```

2. **Configurer le Bundle Identifier** :
   - Dans Xcode, sélectionner le projet `Runner`
   - Onglet **Signing & Capabilities**
   - Définir un Bundle Identifier unique (ex: `com.yourcompany.animalmatch`)
   - Sélectionner votre Team

3. **Configurer les Capabilities** :
   - Push Notifications (si nécessaire)
   - Sign in with Apple (si nécessaire)

### Installer les Pods

```bash
cd ios
pod install
cd ..
```

### Build Release

```bash
# Nettoyer le projet
flutter clean

# Obtenir les dépendances
flutter pub get

# Installer les pods
cd ios && pod install && cd ..

# Build iOS (Xcode)
flutter build ios --release
```

Ou directement dans Xcode :
1. Ouvrir `ios/Runner.xcworkspace` dans Xcode
2. Sélectionner **Product** > **Archive**
3. Attendre la fin de l'archive
4. Organisateur s'ouvre automatiquement

### Upload sur App Store

1. Dans Xcode Organizer, sélectionner l'archive
2. Cliquer sur **Distribute App**
3. Sélectionner **App Store Connect**
4. Suivre les étapes de l'assistant
5. Attendre la validation et le traitement
6. Dans [App Store Connect](https://appstoreconnect.apple.com), finaliser la soumission

---

## 🔧 Configuration Firebase pour Production

### Android

1. **Télécharger `google-services.json`** depuis Firebase Console
2. Placer dans `android/app/google-services.json`
3. Vérifier que `android/build.gradle` inclut :
```gradle
dependencies {
    classpath 'com.google.gms:google-services:4.4.0'
}
```
4. Vérifier que `android/app/build.gradle` inclut :
```gradle
apply plugin: 'com.google.gms.google-services'
```

### iOS

1. **Télécharger `GoogleService-Info.plist`** depuis Firebase Console
2. Ouvrir `ios/Runner.xcworkspace` dans Xcode
3. Glisser-déposer `GoogleService-Info.plist` dans le projet Runner
4. Cocher **Copy items if needed** et sélectionner **Runner**

---

## 📦 Optimisations Build

### Android

Dans `android/app/build.gradle`, activer le R8/ProGuard pour réduire la taille :
```gradle
buildTypes {
    release {
        minifyEnabled true
        shrinkResources true
        proguardFiles getDefaultProguardFile('proguard-android-optimize.txt'), 'proguard-rules.pro'
    }
}
```

Créer `android/app/proguard-rules.pro` :
```proguard
# Flutter
-keep class io.flutter.app.** { *; }
-keep class io.flutter.plugin.**  { *; }
-keep class io.flutter.util.**  { *; }
-keep class io.flutter.view.**  { *; }
-keep class io.flutter.**  { *; }

# Firebase
-keep class com.google.firebase.** { *; }
-keep class com.google.android.gms.** { *; }
```

### iOS

Dans Xcode, activer les optimisations :
- Build Settings > Optimization Level > Release : `-Os` (Optimize for Size)

---

## 🧪 Tests Avant Publication

### Checklist de Test

- [ ] Tester l'app sur un appareil réel (Android/iOS)
- [ ] Vérifier toutes les fonctionnalités principales
- [ ] Tester sans connexion Internet (gestion d'erreurs)
- [ ] Vérifier les notifications push (si implémentées)
- [ ] Tester l'authentification (toutes les méthodes)
- [ ] Vérifier les permissions (camera, storage, etc.)
- [ ] Tester sur différentes versions d'OS

### Test de Performance

```bash
# Profiler Android
flutter build apk --profile
flutter run --profile

# Profiler iOS
flutter build ios --profile
flutter run --profile
```

---

## 📊 Taille de l'App

### Réduire la taille

**Android :**
- Utiliser des images optimisées
- Activer `shrinkResources` dans `build.gradle`
- Utiliser App Bundle au lieu d'APK

**iOS :**
- Optimiser les images
- Activer Bitcode (si nécessaire)
- Vérifier les assets non utilisés

Vérifier la taille :
```bash
# Android
flutter build appbundle --release --analyze-size

# iOS
# Dans Xcode : Product > Archive > Distribute App > App Store > Export
```

---

## 🆘 Résolution de Problèmes

### Android

**Erreur de signature :**
- Vérifier que `key.properties` existe et est correct
- Vérifier les mots de passe du keystore

**Erreur de build :**
```bash
flutter clean
cd android && ./gradlew clean && cd ..
flutter pub get
flutter build appbundle --release
```

### iOS

**Erreur de pods :**
```bash
cd ios
rm -rf Pods Podfile.lock
pod install
cd ..
```

**Erreur de code signing :**
- Vérifier le Bundle Identifier dans Xcode
- Vérifier les certificats dans Apple Developer Portal
- Nettoyer le build : Product > Clean Build Folder (Shift+Cmd+K)

---

## 📝 Notes

- Toujours tester sur un appareil réel avant de publier
- Sauvegarder les keystores/certificats de manière sécurisée
- Garder une trace des versions (versionCode/versionName)
- Documenter tout changement de configuration
