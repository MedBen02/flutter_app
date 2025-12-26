import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:my_flutter_app/app.dart';
import 'package:my_flutter_app/locator/di.dart';
import 'package:my_flutter_app/services/hive_service.dart';
import 'package:my_flutter_app/i18n/strings.g.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  try {
    // Initialize Firebase
    // On web, we need to pass options explicitly
    await Firebase.initializeApp(
      options: const FirebaseOptions(
        apiKey: "AIzaSyCgjiwfrYQJ1sNZESWhe3ApJMciEcH_GUk",
        appId: "1:523923709244:web:18ec78d2a842a7bac25239",
        messagingSenderId: "523923709244",
        projectId: "flutter-a34e7",
        authDomain: "flutter-a34e7.firebaseapp.com",
        storageBucket: "flutter-a34e7.firebasestorage.app",
      ),
    );
    debugPrint('Firebase initialized successfully');
  } on FirebaseException catch (e) {
    // If Firebase is already initialized, that's okay
    if (e.code == 'duplicate-app') {
      debugPrint('Firebase app already initialized');
    } else {
      debugPrint('Firebase initialization error: ${e.message}');
    }
  } catch (e) {
    debugPrint('Firebase initialization error: $e');
    // Try to check if Firebase app exists
    try {
      Firebase.app();
      debugPrint('Firebase app exists');
    } catch (_) {
      debugPrint('Firebase not initialized, app may not work correctly');
    }
  }
  
  // Initialize Hive (may not work on web, but we'll try)
  try {
    await HiveService.init();
  } catch (e) {
    debugPrint('Hive initialization error: $e');
    // Continue even if Hive fails on web
  }
  
  // Initialize localization
  LocaleSettings.useDeviceLocale();
  
  // Initialize SharedPreferences
  final preferences = await SharedPreferences.getInstance();
  
  // Setup dependency injection
  await setupLocator(preferences: preferences);
  
  runApp(TranslationProvider(child: MyApp()));
}
