# 🚀 Prochaines Étapes Firebase - Guide Automatisé

## ✅ Ce qui a été fait automatiquement

- ✅ Package name Android mis à jour : `com.diana.animalmatch` (correspond à Firebase)
- ✅ `GoogleService-Info.plist` copié dans `ios/Runner/`
- ✅ Configuration Android complète

---

## 📋 Actions Manuelles Requises

### ÉTAPE 1 : Configuration iOS dans Xcode

#### A. Ouvrir le projet dans Xcode
```bash
# Double-cliquer sur :
ios/Runner.xcworkspace
```

#### B. Ajouter GoogleService-Info.plist au projet
1. Dans Xcode, le fichier `GoogleService-Info.plist` est déjà dans `ios/Runner/`
2. **Glisser-déposer** le fichier depuis le Finder vers le panneau gauche de Xcode (dossier Runner)
3. Lors de la fenêtre de dialogue :
   - ✅ Cocher **"Copy items if needed"**
   - ✅ Cocher **"Add to targets: Runner"**
   - Cliquer **Finish**

#### C. Ajouter les Packages Firebase
1. Dans Xcode : **File** > **Add Packages...**
2. Saisir l'URL : `https://github.com/firebase/firebase-ios-sdk`
3. Sélectionner la version par défaut (recommandé)
4. Cocher les packages :
   - ✅ **FirebaseAnalytics** (obligatoire)
   - ✅ **FirebaseAuth**
   - ✅ **FirebaseFirestore**
   - ✅ **FirebaseStorage**
5. Sélectionner le target : **Runner**
6. Cliquer **Add Package**

---

### ÉTAPE 2 : Générer firebase_options.dart

**Exécuter cette commande** :

```bash
# 1. Installer FlutterFire CLI (si pas déjà fait)
dart pub global activate flutterfire_cli

# 2. Configurer Firebase
flutterfire configure
```

Cette commande va :
- Détecter votre projet Firebase `diana-c7152`
- Générer `firebase_options.dart` avec les bonnes valeurs
- Configurer automatiquement toutes les plateformes

**Note** : Si vous n'êtes pas connecté à Firebase, la commande vous demandera de vous connecter.

---

### ÉTAPE 3 : Activer Firebase dans le Code

**Une fois `firebase_options.dart` généré**, décommenter dans `lib/main.dart` :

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

## 🧪 Tester la Configuration

Après avoir complété toutes les étapes :

```bash
# Nettoyer et reconstruire
flutter clean
flutter pub get

# Tester sur Android
flutter run -d android

# Tester sur iOS (si disponible)
flutter run -d ios
```

---

## 📊 État Actuel

| Élément | Statut |
|---------|--------|
| Android configuré | ✅ 100% |
| iOS - Fichier présent | ✅ 100% |
| iOS - Packages à ajouter | ⚠️ Xcode requis |
| firebase_options.dart | ⚠️ À générer |
| Initialisation code | ⚠️ À décommenter |

**Progression** : ~70% complété

---

## ⚠️ Important

- Le **package name** Android a été mis à jour pour correspondre à Firebase : `com.diana.animalmatch`
- **Vérifier** que le Bundle ID iOS dans Xcode correspond aussi à `com.diana.animalmatch`
- Les **packages Firebase** doivent être ajoutés via Xcode (pas via Podfile pour les nouvelles versions)

---

## ✅ Une fois terminé

Firebase sera complètement configuré et prêt à l'emploi ! 🎉
