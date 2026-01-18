# Module Auth - Documentation

## Architecture

Le module Auth suit une architecture Clean Architecture avec 3 couches principales :

```
auth/
├── domain/                    # Couche métier (indépendante)
│   ├── entities/             # UserEntity
│   ├── repositories/         # Interfaces (AuthRepository)
│   └── usecases/            # Cas d'usage métier
├── data/                     # Couche données
│   ├── models/              # UserModel (sérialisation JSON)
│   ├── datasources/         # AuthRemoteDataSource (Firebase)
│   └── repositories/        # Implémentations (AuthRepositoryImpl)
└── presentation/            # Couche présentation
    ├── controllers/         # AuthController (StateNotifier)
    ├── providers/          # Providers Riverpod
    └── pages/             # LoginScreen, RegisterScreen
```

## Flux de données

### Connexion avec Email/Password

```
LoginScreen
  ↓ (appel)
AuthController.signInWithEmail()
  ↓ (appel)
SignInWithEmailUseCase()
  ↓ (appel)
AuthRepository.signInWithEmailAndPassword()
  ↓ (implémentation)
AuthRepositoryImpl
  ↓ (appel)
AuthRemoteDataSource (Firebase Auth)
  ↓ (retour)
UserModel → UserEntity
  ↓ (retour via Either<Failure, UserEntity>)
AuthController (update state)
  ↓ (notify listeners)
LoginScreen (redirection vers /home)
```

## Fonctionnalités

### ✅ Implémentées

- **Email/Password** : Inscription et connexion complètes
- **Gestion d'états** : Loading, Success, Error avec Riverpod
- **Redirection automatique** : Après connexion réussie
- **Validation** : Champs de formulaire avec messages d'erreur
- **UI** : Écrans modernes avec Material 3

### 🚧 Structure prête (à implémenter)

- **Google Sign In** : Structure en place, code commenté dans `AuthRemoteDataSource`
- **Facebook Sign In** : Structure en place, code commenté
- **Apple Sign In** : Structure en place, code commenté

## Configuration Firebase

### 1. Installer FlutterFire CLI

```bash
dart pub global activate flutterfire_cli
```

### 2. Configurer Firebase

```bash
flutterfire configure
```

### 3. Activer les méthodes d'authentification

Dans Firebase Console > Authentication > Sign-in method :

- ✅ Email/Password : Activer
- 🔄 Google : Configurer (requiert google_sign_in)
- 🔄 Facebook : Configurer (requiert flutter_facebook_auth)
- 🔄 Apple : Configurer (requiert sign_in_with_apple + iOS setup)

### 4. Décommenter Firebase dans main.dart

```dart
await Firebase.initializeApp(
  options: DefaultFirebaseOptions.currentPlatform,
);
```

## Implémentation Google Sign In

Pour activer Google Sign In, décommenter et compléter dans `auth_remote_datasource.dart` :

```dart
@override
Future<UserModel> signInWithGoogle() async {
  final GoogleSignIn googleSignIn = GoogleSignIn();
  final GoogleSignInAccount? googleUser = await googleSignIn.signIn();
  if (googleUser == null) throw const AuthException('Google sign in cancelled');
  
  final GoogleSignInAuthentication googleAuth = await googleUser.authentication;
  final credential = GoogleAuthProvider.credential(
    accessToken: googleAuth.accessToken,
    idToken: googleAuth.idToken,
  );
  
  final userCredential = await _firebaseAuth.signInWithCredential(credential);
  if (userCredential.user == null) throw const AuthException('User not found');
  
  return _firebaseUserToUserModel(userCredential.user!);
}
```

## Implémentation Facebook Sign In

Pour activer Facebook Sign In :

1. Configurer Facebook App dans Facebook Developers
2. Ajouter les IDs dans `android/app/build.gradle` et `ios/Runner/Info.plist`
3. Décommenter le code dans `auth_remote_datasource.dart`

## Implémentation Apple Sign In

Pour activer Apple Sign In :

1. Configurer Apple Sign In dans Apple Developer
2. Activer la capability dans Xcode
3. Décommenter le code dans `auth_remote_datasource.dart`

## Gestion des erreurs

Les erreurs sont gérées via `Either<Failure, T>` :

- **AuthFailure** : Erreurs d'authentification (mauvais mot de passe, email déjà utilisé, etc.)
- **ServerFailure** : Erreurs serveur
- **NetworkFailure** : Problèmes de connexion

Les erreurs sont automatiquement affichées via `ErrorHandler` dans les écrans.

## État d'authentification

L'état est géré par `AuthState` :

```dart
class AuthState {
  final UserEntity? user;
  final bool isLoading;
  final String? error;
  final bool isAuthenticated;
}
```

Le stream `authStateChanges` permet d'écouter les changements d'état d'authentification en temps réel.

## Tests

Pour tester le module :

1. **Test unitaire** : Tester chaque use case individuellement
2. **Test d'intégration** : Tester le flow complet Auth
3. **Test Widget** : Tester les écrans Login/Register

## Génération de code

Pour générer `user_model.g.dart` :

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```
