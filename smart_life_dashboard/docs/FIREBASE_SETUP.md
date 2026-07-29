# Firebase setup

## Prerequisites

Install Flutter, the Firebase CLI, and FlutterFire CLI:

```sh
flutter doctor
npm install -g firebase-tools
dart pub global activate flutterfire_cli
firebase login
```

## Connect the app

From this directory:

```sh
flutter create . --platforms=android,ios,web
flutter pub get
flutterfire configure
```

Choose or create one Firebase project. The command generates
`lib/firebase_options.dart` and platform configuration files. These are ignored
because each environment should use its own Firebase project.

Then initialize Firebase in `main.dart` before `runApp`:

```dart
await FirebaseBootstrap.initialize(
  DefaultFirebaseOptions.currentPlatform,
);
```

Import `firebase_options.dart` and `data/services/firebase_bootstrap.dart`.
Replace `DemoLifeRepository` in `repositoryProvider` with
`FirestoreLifeRepository(FirebaseFirestore.instance, currentUser.uid)`.

## Console configuration

1. Authentication → Sign-in methods: enable Email/Password and Google.
2. Firestore Database: create in production mode.
3. Storage: create the default bucket.
4. Cloud Messaging: enable notifications for the target platforms.
5. For iOS, upload the APNs authentication key.
6. For Android Google sign-in, add SHA-1 and SHA-256 fingerprints.

## Deploy backend rules and functions

```sh
firebase use YOUR_PROJECT_ID
firebase deploy --only firestore:rules,firestore:indexes,storage
cd functions
npm install
npm run build
cd ..
firebase deploy --only functions
```

Never put service-account JSON, API secrets, or privileged credentials in the
Flutter bundle. AI provider keys belong in Secret Manager and are accessed only
from callable Cloud Functions.

