# 🔥 Commandes Firebase Terminal - Copier/Coller

## Étape 1 : Installer FlutterFire CLI

```bash
dart pub global activate flutterfire_cli
```

---

## Étape 2 : Configurer Firebase (Génère firebase_options.dart)

```bash
flutterfire configure
```

**Note** : Cette commande va :
- Vous demander de sélectionner votre projet Firebase (`diana-c7152`)
- Générer automatiquement `firebase_options.dart` avec les bonnes valeurs
- Configurer toutes les plateformes (Android, iOS, Web)

**Réponses attendues** :
- Sélectionner le projet : `diana-c7152`
- Sélectionner les plateformes : `android`, `ios`, `web` (taper les lettres et Entrée)

---

## Étape 3 : Vérifier que tout fonctionne

```bash
flutter clean
flutter pub get
flutter run
```

---

## ⚠️ IMPORTANT : Configuration Firebase Console (Web)

**Ces étapes doivent être faites MANUELLEMENT dans le navigateur** :

### 1. Activer Authentication
1. Aller sur : https://console.firebase.google.com/
2. Sélectionner le projet : `diana-c7152`
3. Cliquer : **Authentication** > **Get started**
4. Onglet : **Sign-in method**
5. Cliquer : **Email/Password** > **Enable** > **Save**

### 2. Créer Firestore Database
1. Dans Firebase Console : **Firestore Database**
2. Cliquer : **Create database**
3. Sélectionner : **Start in test mode**
4. Choisir une région (ex: `europe-west1`)
5. Cliquer : **Enable**

---

## 🚀 Commandes Complètes (Une seule fois)

```bash
# 1. Installer FlutterFire CLI
dart pub global activate flutterfire_cli

# 2. Configurer Firebase
flutterfire configure

# 3. Nettoyer et relancer
flutter clean
flutter pub get
flutter run
```

---

## 📋 Checklist Rapide

- [ ] Exécuter `dart pub global activate flutterfire_cli`
- [ ] Exécuter `flutterfire configure` (sélectionner projet `diana-c7152`)
- [ ] Dans Firebase Console Web : Activer Authentication (Email/Password)
- [ ] Dans Firebase Console Web : Créer Firestore Database (mode test)
- [ ] Exécuter `flutter clean && flutter pub get && flutter run`

**Après ces étapes, l'application sera 100% fonctionnelle ! 🎉**
