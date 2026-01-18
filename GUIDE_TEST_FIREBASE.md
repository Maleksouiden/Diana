# 🧪 Guide de Test - Firebase Application

## ✅ État Actuel de l'Application

### Configuration Code (✅ PRÊT)
- ✅ Firebase initialisé dans `main.dart`
- ✅ `firebase_options.dart` configuré pour Android
- ✅ Package name : `com.diana.animalmatch`
- ✅ Google Services configuré dans Gradle
- ✅ `MainActivity.kt` avec le bon package

---

## 🔥 Configuration Firebase Console (À FAIRE)

### ÉTAPE 1 : Activer Authentication (OBLIGATOIRE)

1. Aller sur [Firebase Console](https://console.firebase.google.com/)
2. Sélectionner le projet **`diana-c7152`**
3. Cliquer sur **Authentication** dans le menu gauche
4. Cliquer sur **Get started** (si première fois)
5. Aller dans l'onglet **Sign-in method**
6. Activer **Email/Password** :
   - Cliquer sur "Email/Password"
   - Activer le toggle "Enable"
   - **Sauvegarder**

### ÉTAPE 2 : Créer Firestore Database (OBLIGATOIRE)

1. Dans Firebase Console, cliquer sur **Firestore Database**
2. Cliquer sur **Create database**
3. Sélectionner **Start in test mode** (pour le développement)
4. Choisir une **région** (ex: `europe-west1` ou `us-central1`)
5. Cliquer sur **Enable**

**Note** : En mode test, la base de données sera accessible pendant 30 jours. Pour la production, configurez les règles de sécurité.

### ÉTAPE 3 : Vérifier les Règles Firestore (RECOMMANDÉ)

Dans **Firestore Database** > **Rules**, vous devriez voir :

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /{document=**} {
      allow read, write: if request.time < timestamp.date(2025, 2, 1);
    }
  }
}
```

⚠️ **Important** : Ces règles expirent après 30 jours. Pour le développement, vous pouvez utiliser :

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

---

## 🧪 Tester l'Application

### Test 1 : Inscription Utilisateur

1. Lancer l'application : `flutter run`
2. L'écran de splash devrait s'afficher
3. La première fois → Onboarding (si pas complété)
4. Après onboarding → Écran de Login
5. Cliquer sur **"S'inscrire"** ou **"Créer un compte"**
6. Remplir le formulaire :
   - **Email** : `test@example.com`
   - **Mot de passe** : `Test123!@#`
   - **Nom** (optionnel) : `Test User`
7. Cliquer sur **"S'inscrire"**
8. ✅ **Résultat attendu** : Redirection vers `/home`

### Test 2 : Connexion Utilisateur

1. Depuis l'écran de Login
2. Entrer :
   - **Email** : `test@example.com`
   - **Mot de passe** : `Test123!@#`
3. Cliquer sur **"Se connecter"**
4. ✅ **Résultat attendu** : Redirection vers `/home`

### Test 3 : Vérifier Firestore

1. Aller dans Firebase Console > **Firestore Database**
2. Vérifier qu'une collection **`users`** a été créée
3. Vous devriez voir un document avec l'ID de l'utilisateur
4. Le document devrait contenir :
   - `id` : UID Firebase
   - `email` : `test@example.com`
   - `name` : `Test User` (si fourni)

---

## 📊 Données de Test à Ajouter Manuellement (Optionnel)

### Créer un Animal de Test via l'App

1. Se connecter à l'application
2. Aller dans le profil ou créer un animal
3. Remplir les informations :
   - **Nom** : `Max`
   - **Espèce** : `Chien`
   - **Race** : `Golden Retriever`
   - **Âge** : `3`
   - **Description** : `Chien très amical et joueur`

### Créer des Données de Test via Firebase Console

1. Dans Firestore, créer une collection **`animals`**
2. Ajouter un document avec ces champs :
   ```json
   {
     "id": "animal_test_001",
     "ownerId": "[USER_ID_FROM_AUTH]",
     "name": "Max",
     "species": "dog",
     "breed": "Golden Retriever",
     "age": 3,
     "description": "Chien très amical",
     "status": "adoption",
     "createdAt": "[TIMESTAMP]"
   }
   ```

---

## ❌ Résolution de Problèmes

### Erreur : "No Firebase App '[DEFAULT]' has been created"

**Solution** : Vérifier que `Firebase.initializeApp()` est appelé dans `main.dart` ✅ (déjà fait)

### Erreur : "MissingPluginException"

**Solution** :
```bash
flutter clean
flutter pub get
flutter run
```

### Erreur : "Permission denied" dans Firestore

**Solution** : 
- Vérifier que Firestore est créé
- Vérifier que les règles permettent `request.auth != null`
- Vérifier que l'utilisateur est connecté

### L'application reste sur le loading screen

**Solution** :
- Vérifier les logs : `flutter run -v`
- Vérifier que Firebase Console est accessible
- Vérifier qu'Authentication est activé

---

## 📋 Checklist Avant Test

- [ ] Authentication activé dans Firebase Console (Email/Password)
- [ ] Firestore Database créé
- [ ] Package name Android : `com.diana.animalmatch` ✅
- [ ] `firebase_options.dart` configuré ✅
- [ ] Firebase initialisé dans `main.dart` ✅
- [ ] Application compile sans erreurs ✅

---

## 🎯 Prochaines Étapes

Une fois les tests de base réussis :

1. **Tester la création d'animaux** : Via l'écran CreateAnimalScreen
2. **Tester les favoris** : Ajouter des animaux en favoris
3. **Tester le matching** : Liker des animaux
4. **Tester les messages** : Après un match

---

**L'application est prête à être testée ! 🚀**

Commencez par activer Authentication et Firestore dans Firebase Console, puis testez l'inscription/connexion.
