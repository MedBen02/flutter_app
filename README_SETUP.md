# Instructions de Configuration et Lancement

## Prérequis

- Flutter SDK installé (version 3.9.2 ou supérieure)
- Dart SDK
- Un éditeur de code (VS Code, Android Studio, etc.)
- Un émulateur/device pour tester l'application
- **Firebase project configuré** (voir `FIREBASE_SETUP.md` pour les instructions)

## Étapes de lancement

### 1. Installer les dépendances

```bash
flutter pub get
```

### 2. Générer les fichiers de code

Générer les fichiers de localisation (i18n) et les adapters Hive :

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

Ou en deux étapes :

```bash
# Générer les traductions
dart run slang

# Générer les adapters Hive
flutter pub run build_runner build --delete-conflicting-outputs
```

### 3. Lancer l'application


Ou pour un device spécifique :

```bash
# Voir les devices disponibles
flutter devices

# Lancer sur un device spécifique
flutter run -d <device-id> 
# Exemple fluutter run -d chrome 
```

## Commandes utiles

### Nettoyer le projet

```bash
flutter clean
flutter pub get
```

### Analyser le code

```bash
flutter analyze
```

### Tester l'application

```bash
flutter test
```

## Structure du projet

- `lib/features/` - Écrans de l'application
- `lib/bloc/` - Gestion d'état avec BLoC
- `lib/services/` - Services (API, Hive)
- `lib/domain/` - Modèles et repositories
- `lib/routes/` - Configuration du routing
- `lib/theme/` - Thèmes (clair/sombre)
- `lib/i18n/` - Fichiers de traduction
- `lib/widgets/` - Widgets réutilisables

## Notes importantes

- **Firebase doit être configuré avant de lancer l'application** (voir `FIREBASE_SETUP.md`)
- Les données sont stockées localement avec Hive
- Chaque utilisateur voit uniquement ses propres posts (subscriptions)
- L'application fonctionne hors ligne pour les données locales
- Les traductions sont disponibles en anglais et français
- Le thème s'adapte automatiquement au système (clair/sombre)

## Configuration Firebase

Avant de lancer l'application, vous devez configurer Firebase :

1. Créez un projet Firebase sur [Firebase Console](https://console.firebase.google.com/)
2. Activez l'authentification Email/Password
3. Activez Firestore Database
4. Téléchargez les fichiers de configuration (`google-services.json` pour Android, `GoogleService-Info.plist` pour iOS)
5. Placez-les dans les dossiers appropriés

Voir `FIREBASE_SETUP.md` pour les instructions détaillées.
