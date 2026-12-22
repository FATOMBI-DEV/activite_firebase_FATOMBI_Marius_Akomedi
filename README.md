# Magazine Infos

Application Flutter de présentation d'un magazine numérique et de gestion de ses rédacteurs. Les données des rédacteurs sont stockées dans Cloud Firestore.

## Fonctionnalités

- Page d'accueil illustrée avec les rubriques Rédaction et Édition.
- Ajout, consultation, modification et suppression de rédacteurs.
- Synchronisation des rédacteurs avec la collection Firestore `redacteurs`.

## Prérequis

- Flutter et le SDK Dart compatibles avec la contrainte `^3.14.3` déclarée dans `pubspec.yaml`.
- Android Studio ou un appareil/émulateur Android pour lancer la version Android.
- Un projet Firebase avec Cloud Firestore activé.
- Pour Android, un JDK 17 (utilisé par la configuration Gradle du projet).

Vérifiez l'installation de Flutter et les outils disponibles :

```bash
flutter doctor
```

## Installation

Depuis la racine du projet :

```bash
flutter pub get
```

### Configuration Firebase

L'application initialise Firebase au démarrage. La configuration native doit donc correspondre à votre projet Firebase :

- **Android** : téléchargez `google-services.json` depuis les paramètres de votre application Android Firebase, puis placez-le dans `android/app/google-services.json`. L'identifiant d'application Android doit correspondre à `com.example.activite_firebase` dans `android/app/build.gradle.kts` ; sinon, adaptez cet identifiant et enregistrez l'application Android correspondante dans Firebase.
- **iOS** : enregistrez l'application iOS dans Firebase et ajoutez son fichier `GoogleService-Info.plist` dans le projet Runner avec Xcode.
- **Web et autres plateformes** : ajoutez la configuration Firebase propre à la plateforme avant de lancer l'application. À ce stade, seule la configuration Android est présente dans le dépôt.

Activez **Cloud Firestore** dans la console Firebase. L'application lit et écrit dans la collection `redacteurs`, avec les champs texte `nom` et `specialite`. Configurez les règles Firestore selon les besoins de votre application ; n'utilisez pas de règles ouvertes en production.

## Lancer l'application

Affichez les appareils disponibles, puis lancez l'application :

```bash
flutter devices
flutter run
```

Pour cibler un appareil précis :

```bash
flutter run -d <identifiant_appareil>
```

Dans le menu latéral, utilisez **Ajouter un Rédacteur** pour créer une fiche et **Informations des Rédacteurs** pour consulter ou gérer les fiches existantes.

## Tests et analyse

Exécutez les tests automatisés :

```bash
flutter test
```

Vérifiez les erreurs et les avertissements statiques :

```bash
flutter analyze
```

Le test widget vérifie l'affichage de la page d'accueil. Il initialise Firebase avec des mocks, sans nécessiter de connexion à un projet Firebase réel.

## Générer une version Android

Pour générer un APK de release :

```bash
flutter build apk --release
```

Le fichier généré se trouve dans `build/app/outputs/flutter-apk/app-release.apk`. La configuration actuelle utilise la signature de débogage pour le build release ; configurez une clé de signature dédiée avant toute distribution.

## Structure du projet

```text
lib/
  main.dart
  controllers/   Accès aux données Firestore
  models/        Modèle Rédacteur
  views/         Écrans de l'application
  widgets/       Composants d'interface réutilisables
assets/          Images et icônes
test/            Tests Flutter
```

## Ressources

- [Documentation Flutter](https://docs.flutter.dev/)
- [Documentation Firebase pour Flutter](https://firebase.google.com/docs/flutter/setup)
- [Documentation Cloud Firestore](https://firebase.google.com/docs/firestore)
