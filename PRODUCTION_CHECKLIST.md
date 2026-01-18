# Checklist de Mise en Production - Animal Match App

## 📋 Pré-requis Généraux

### Firebase
- [ ] Firebase project créé et configuré
- [ ] `google-services.json` ajouté dans `android/app/`
- [ ] `GoogleService-Info.plist` ajouté dans `ios/Runner/`
- [ ] Firebase Authentication activé (Email, Google, Facebook, Apple)
- [ ] Cloud Firestore configuré avec les collections nécessaires
- [ ] Règles de sécurité Firestore configurées
- [ ] Index Firestore créés
- [ ] Firebase Storage configuré (pour les images)
- [ ] Firebase Cloud Messaging configuré (notifications push)
- [ ] Firebase Analytics activé (optionnel)

### Code
- [ ] Tous les imports Firebase décommentés dans `main.dart`
- [ ] `FirebaseOptions` configuré correctement
- [ ] Tous les TODO résolus
- [ ] Code review effectué
- [ ] Tests unitaires écrits et passent
- [ ] Tests d'intégration effectués

---

## 🤖 Android

### Configuration Gradle
- [ ] `android/build.gradle` :
  - [ ] `minSdkVersion >= 21`
  - [ ] `compileSdkVersion >= 34`
  - [ ] `targetSdkVersion >= 34`
  
- [ ] `android/app/build.gradle` :
  - [ ] `applicationId` défini
  - [ ] `versionCode` et `versionName` corrects
  - [ ] ProGuard rules configurées (si activé)

### Permissions
- [ ] `android/app/src/main/AndroidManifest.xml` :
  - [ ] `<uses-permission android:name="android.permission.INTERNET"/>`
  - [ ] `<uses-permission android:name="android.permission.CAMERA"/>` (si nécessaire)
  - [ ] `<uses-permission android:name="android.permission.READ_EXTERNAL_STORAGE"/>` (si nécessaire)
  - [ ] `<uses-permission android:name="android.permission.WRITE_EXTERNAL_STORAGE"/>` (si nécessaire)

### Signing
- [ ] Keystore créé pour la release
- [ ] `key.properties` créé (à ajouter dans `.gitignore`)
- [ ] `android/app/build.gradle` configuré pour signing release
- [ ] Keystore sauvegardé de manière sécurisée

### Build
- [ ] `flutter clean`
- [ ] `flutter pub get`
- [ ] `flutter build appbundle` (pour Play Store)
- [ ] Test de l'APK/AAB sur un appareil réel

### Play Store
- [ ] Compte développeur Google Play créé
- [ ] Icone d'application (512x512 px)
- [ ] Feature graphic (1024x500 px)
- [ ] Screenshots (au moins 2 par taille d'écran)
- [ ] Description de l'application
- [ ] Catégorie sélectionnée
- [ ] Politique de confidentialité ajoutée
- [ ] Contenu noté (PEGI/ESRB)

---

## 🍎 iOS

### Configuration Xcode
- [ ] `ios/Podfile` :
  - [ ] Version iOS minimale : `platform :ios, '12.0'` (ou supérieur)
  - [ ] CocoaPods à jour : `pod install`

- [ ] `ios/Runner.xcworkspace` :
  - [ ] Bundle Identifier défini (ex: `com.yourcompany.animalmatch`)
  - [ ] Version et Build Number corrects
  - [ ] Team/Code Signing configuré
  - [ ] Capabilities : Push Notifications, Sign in with Apple

### Permissions
- [ ] `ios/Runner/Info.plist` :
  - [ ] `NSPhotoLibraryUsageDescription`
  - [ ] `NSCameraUsageDescription`
  - [ ] `NSLocationWhenInUseUsageDescription` (si nécessaire)

### Signing & Certificates
- [ ] Certificat de développement créé
- [ ] Provisioning Profile créé
- [ ] Certificat de distribution créé
- [ ] Archive Xcode créée avec succès

### Build
- [ ] `flutter clean`
- [ ] `flutter pub get`
- [ ] `cd ios && pod install && cd ..`
- [ ] `flutter build ios --release`
- [ ] Test sur appareil iOS réel

### App Store Connect
- [ ] Compte développeur Apple créé
- [ ] App créée dans App Store Connect
- [ ] Icone d'application (1024x1024 px)
- [ ] Screenshots (pour toutes les tailles d'iPhone/iPad)
- [ ] Description de l'application
- [ ] Mots-clés définis
- [ ] Politique de confidentialité
- [ ] Informations de contact
- [ ] Contenu noté
- [ ] TestFlight configuré (bêta test)

---

## 🔒 Sécurité & Confidentialité

### Données utilisateur
- [ ] Politique de confidentialité rédigée et accessible
- [ ] Conditions d'utilisation définies
- [ ] RGPD/GDPR compliance (si applicable)
- [ ] Cookies/tracking déclarés (si applicable)

### Sécurité
- [ ] Règles Firestore testées
- [ ] Authentification sécurisée
- [ ] Données sensibles cryptées (si nécessaire)
- [ ] API keys/Secrets ne sont pas dans le code source
- [ ] `.gitignore` configuré correctement

---

## 📱 Tests

### Fonctionnalités
- [ ] Inscription/Connexion fonctionnelle
- [ ] Création/Modification de profil utilisateur
- [ ] Création/Modification de profil animal
- [ ] Recherche et filtres
- [ ] Matchs et swipes
- [ ] Messagerie en temps réel
- [ ] Favoris et likes
- [ ] Commentaires
- [ ] Signalements et modération
- [ ] Notifications push (si implémentées)

### Plateformes
- [ ] Test sur Android (versions multiples)
- [ ] Test sur iOS (versions multiples)
- [ ] Test sur différentes tailles d'écran
- [ ] Test en mode portrait et paysage (si applicable)

### Performance
- [ ] Temps de chargement acceptable
- [ ] Pas de fuites mémoire
- [ ] Images optimisées (compression, cache)
- [ ] Requêtes Firestore optimisées

### Erreurs
- [ ] Gestion d'erreurs réseau testée
- [ ] États vides affichés correctement
- [ ] Messages d'erreur utilisateur clairs

---

## 🎨 UI/UX

- [ ] Thème clair et sombre testés
- [ ] Cohérence visuelle sur toutes les pages
- [ ] Animations fluides
- [ ] Feedback utilisateur (loading, success, error)
- [ ] Accessibilité de base (contraste, tailles de texte)

---

## 📚 Documentation

- [ ] README.md à jour
- [ ] Architecture documentée
- [ ] Guide de contribution (si projet open-source)
- [ ] Changelog maintenu

---

## 🚀 Déploiement

### Pré-lancement
- [ ] Version finale taggée dans Git
- [ ] Notes de version préparées
- [ ] Plan de lancement défini

### Lancement
- [ ] Build Android uploadé sur Play Store (bêta ou production)
- [ ] Build iOS uploadé sur App Store Connect (TestFlight ou App Store)
- [ ] Métadonnées complétées
- [ ] Application soumise pour review

### Post-lancement
- [ ] Monitoring des erreurs (Firebase Crashlytics)
- [ ] Analytics configuré (Firebase Analytics)
- [ ] Support utilisateur prêt
- [ ] Plan de mise à jour défini

---

## ⚠️ Points d'Attention

### Android
- Respecter les politiques Play Store (pas de contenu offensant, etc.)
- Vérifier les permissions demandées (justification)
- Tester sur différents appareils (budget, haut de gamme)

### iOS
- Respecter les guidelines Apple Human Interface Guidelines
- Vérifier toutes les déclarations dans Info.plist
- Test sur iPhone et iPad (si supporté)

### Général
- Sauvegarder les credentials (keystore, certificats) de manière sécurisée
- Documenter les processus de build pour les futurs développeurs
- Mettre en place un système de versioning sémantique

---

## 📝 Notes Additionnelles

- Date de création de cette checklist : _____________
- Date prévue de lancement : _____________
- Responsable du déploiement : _____________
- Contact support : _____________
