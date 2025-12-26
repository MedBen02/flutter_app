import 'package:shared_preferences/shared_preferences.dart';

class UserRepository {
  final SharedPreferences preferences;

  UserRepository({required this.preferences});

  Future<void> setWelcomeViewed(bool viewed) async {
    await preferences.setBool('welcomeViewed', viewed);
  }

  bool get isViewed => preferences.getBool('welcomeViewed') ?? false;

  Future<void> setLanguage(String languageCode) async {
    await preferences.setString('language', languageCode);
  }

  String get language => preferences.getString('language') ?? 'en';
}

