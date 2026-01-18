# 🍎 Configuration Firebase iOS - Guide Complet

## 📋 Étape 1 : Ajouter GoogleService-Info.plist

### Option A : Fichier déjà copié (automatique)
Si le fichier `GoogleService-Info.plist` a été trouvé dans Downloads, il a été copié vers `ios/Runner/`

### Option B : Ajout manuel dans Xcode (Recommandé)

1. **Ouvrir Xcode** : `ios/Runner.xcworkspace` (⚠️ **.xcworkspace**, pas .xcodeproj)
2. **Trouver le fichier** `GoogleService-Info.plist` dans Downloads
3. **Glisser-déposer** le fichier dans Xcode :
   - Dans le panneau de gauche, cliquer sur le dossier **Runner**
   - Glisser `GoogleService-Info.plist` depuis Downloads vers le dossier Runner
4. **Vérifier les options** lors du drop :
   - ✅ **Copy items if needed** (important !)
   - ✅ **Add to targets: Runner** (cocher)
   - ❌ Ne PAS cocher d'autres targets
5. Cliquer sur **Finish**

---

## 📦 Étape 2 : Ajouter les Packages Firebase via Xcode

### Dans Xcode :

1. **Ouvrir** : `File` > `Add Packages...` (Fichier > Ajouter des packages)

2. **Saisir l'URL** du dépôt Firebase :
   ```
   https://github.com/firebase/firebase-ios-sdk
   ```

3. **Sélectionner la version** :
   - **Recommandé** : Version par défaut (la plus récente)
   - Ou choisir une version spécifique si nécessaire

4. **Choisir les bibliothèques Firebase** :
   
   **⚠️ Obligatoire :**
   - ✅ **FirebaseAnalytics** (ou FirebaseAnalyticsWithoutAdId si pas de collecte IDFA)

   **Recommandé pour votre app :**
   - ✅ **FirebaseAuth** (authentification)
   - ✅ **FirebaseFirestore** (base de données)
   - ✅ **FirebaseStorage** (stockage d'images)
   - ✅ **FirebaseMessaging** (notifications push - optionnel)

5. Cliquer sur **Add Package** (Ajouter le package)

6. **Sélectionner le target** : ✅ **Runner**
   - Vérifier que Runner est sélectionné
   - Cliquer sur **Add Package**

---

## ✅ Vérification

### Vérifier que les packages sont ajoutés :

1. Dans Xcode, dans le panneau de gauche
2. Ouvrir le projet **Runner**
3. Sélectionner **Runner** (target bleu)
4. Onglet **General** ou **Package Dependencies**
5. Vous devriez voir les packages Firebase listés

### Vérifier GoogleService-Info.plist :

1. Le fichier doit apparaître dans le dossier **Runner**
2. Cliquer dessus
3. Vérifier qu'il contient vos informations Firebase (project_id, api_key, etc.)

---

## 🔧 Étape 3 : Installer les Pods (si nécessaire)

Si vous utilisez CocoaPods (anciennes versions Flutter) :

```bash
cd ios
pod install
cd ..
```

**Note** : Les nouvelles versions de Flutter utilisent les Swift Package Manager, donc cette étape peut ne pas être nécessaire.

---

## 📝 Configuration dans Podfile (si CocoaPods)

Si vous avez un `Podfile`, vérifiez qu'il contient :

```ruby
platform :ios, '12.0'  # ou version supérieure
```

Puis :
```bash
cd ios
pod install
cd ..
```

---

## ✅ Checklist iOS

- [ ] `GoogleService-Info.plist` ajouté dans Xcode
- [ ] Fichier copié avec "Copy items if needed"
- [ ] Fichier ajouté au target Runner
- [ ] Packages Firebase ajoutés via Xcode (Add Packages)
- [ ] FirebaseAnalytics ajouté (obligatoire)
- [ ] FirebaseAuth ajouté (recommandé)
- [ ] FirebaseFirestore ajouté (recommandé)
- [ ] Pods installés (si CocoaPods utilisé)

---

## 🧪 Tester la Configuration

```bash
cd ios
pod install  # Si CocoaPods utilisé
cd ..

flutter clean
flutter pub get
flutter run -d ios
```

---

## ⚠️ Points Importants

### 1. Utiliser .xcworkspace
⚠️ **TOUJOURS** ouvrir `Runner.xcworkspace` et **PAS** `Runner.xcodeproj`

### 2. Bundle ID
Vérifier que le **Bundle Identifier** dans Xcode correspond à celui dans Firebase Console :
- Xcode : Projet → Runner → Signing & Capabilities → Bundle Identifier
- Firebase : Doit correspondre exactement

### 3. Target
S'assurer que les packages Firebase sont ajoutés au target **Runner** et non à un autre target.

### 4. Version iOS minimale
Vérifier `platform :ios, '12.0'` (ou supérieur) dans Podfile ou dans les paramètres du projet Xcode.

---

## 🆘 Résolution de Problèmes

### Erreur : "GoogleService-Info.plist not found"
- Vérifier que le fichier est dans le dossier Runner dans Xcode
- Vérifier "Copy items if needed" était coché
- Vérifier que le fichier est ajouté au target Runner

### Erreur : Packages non trouvés
- Vérifier la connexion Internet
- Réessayer "Add Packages" dans Xcode
- Vérifier l'URL : `https://github.com/firebase/firebase-ios-sdk`

### Erreur : Build failed
- `flutter clean`
- `cd ios && pod install && cd ..`
- `flutter pub get`
- Réessayer `flutter run -d ios`

---

## 📚 Ressources

- [Firebase iOS Setup](https://firebase.google.com/docs/ios/setup)
- [Swift Package Manager](https://www.swift.org/package-manager/)
- [Firebase iOS SDK GitHub](https://github.com/firebase/firebase-ios-sdk)

---

Une fois ces étapes terminées, iOS sera configuré pour Firebase ! 🎉
