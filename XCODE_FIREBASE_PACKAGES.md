# 📦 Ajouter les Packages Firebase dans Xcode

## Instructions Étape par Étape

### 1. Ouvrir le Projet dans Xcode

⚠️ **IMPORTANT** : Ouvrir **`ios/Runner.xcworkspace`** (pas .xcodeproj)

```bash
# Double-cliquer sur :
ios/Runner.xcworkspace
```

Ou depuis le terminal :
```bash
open ios/Runner.xcworkspace
```

---

### 2. Ajouter les Packages Firebase

1. Dans Xcode, aller dans le menu :
   - **File** > **Add Packages...**
   - (Français : **Fichier** > **Ajouter des packages...**)

2. **Dans la barre de recherche**, saisir l'URL :
   ```
   https://github.com/firebase/firebase-ios-sdk
   ```

3. **Sélectionner** l'option qui apparaît (Firebase iOS SDK)

4. **Choisir la version** :
   - **Recommandé** : Version par défaut (Up to Next Major Version)
   - Cela utilise automatiquement la version la plus récente

5. Cliquer sur **Add Package**

---

### 3. Sélectionner les Bibliothèques Firebase

Après avoir cliqué sur "Add Package", une fenêtre s'ouvre pour choisir les packages :

#### ✅ Packages Obligatoires :
- [x] **FirebaseAnalytics** 
  - Ou **FirebaseAnalyticsWithoutAdId** (si vous ne voulez pas collecter IDFA)

#### ✅ Packages Recommandés pour votre App :
- [x] **FirebaseAuth** - Pour l'authentification (Email, Google, Facebook, Apple)
- [x] **FirebaseFirestore** - Pour la base de données Firestore
- [x] **FirebaseStorage** - Pour le stockage d'images

#### ⚠️ Packages Optionnels :
- [ ] **FirebaseMessaging** - Pour les notifications push (si vous les utilisez)
- [ ] **FirebaseCrashlytics** - Pour le crash reporting (optionnel)

---

### 4. Ajouter au Target

1. **Sélectionner le target** : ✅ **Runner**
   - Vérifier que seul "Runner" est sélectionné

2. Cliquer sur **Add Package** (en bas à droite)

3. Xcode va télécharger et ajouter les packages

---

### 5. Vérification

Après l'ajout, vous devriez voir :

1. **Dans le panneau de gauche** de Xcode :
   - Un nouveau dossier "Package Dependencies"
   - Avec "firebase-ios-sdk" listé

2. **Dans les paramètres du projet** :
   - Projet Runner → Package Dependencies
   - Les packages Firebase doivent apparaître

---

## 📝 Résumé des Packages à Ajouter

```
✅ FirebaseAnalytics (obligatoire)
✅ FirebaseAuth (recommandé)
✅ FirebaseFirestore (recommandé)
✅ FirebaseStorage (recommandé)
```

---

## 🎯 Après l'Ajout

Une fois les packages ajoutés :

1. **Fermer Xcode** (pas nécessaire mais recommandé)
2. **Exécuter** :
   ```bash
   flutter clean
   flutter pub get
   flutter run -d ios
   ```

---

## ⚠️ Notes Importantes

- **Toujours utiliser .xcworkspace** pour ouvrir le projet
- **Bundle ID** doit correspondre à Firebase Console
- **Version iOS minimale** : iOS 12.0 ou supérieur

---

C'est tout ! Les packages Firebase sont maintenant configurés pour iOS. 🎉
