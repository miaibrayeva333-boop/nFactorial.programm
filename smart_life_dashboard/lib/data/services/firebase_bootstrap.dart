import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';

/// Call after `flutterfire configure` generates firebase_options.dart.
/// It is intentionally not called in demo mode, so the starter runs before
/// credentials are configured.
abstract final class FirebaseBootstrap {
  static Future<void> initialize(FirebaseOptions options) async {
    await Firebase.initializeApp(options: options);
    FirebaseFirestore.instance.settings = const Settings(
      persistenceEnabled: true,
      cacheSizeBytes: Settings.CACHE_SIZE_UNLIMITED,
    );
  }
}

