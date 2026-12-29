import 'package:shared_preferences/shared_preferences.dart';

/// Small wrapper around SharedPreferences for onboarding + settings.
class CacheHelper {
  CacheHelper._();

  static late SharedPreferences _prefs;

  static const String _onboardingKey = 'onboarding_completed';
  static const String _darkModeKey = 'dark_mode';
  static const String _languageKey = 'language_code';

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  static bool get onboardingCompleted =>
      _prefs.getBool(_onboardingKey) ?? false;

  static Future<void> setOnboardingCompleted() =>
      _prefs.setBool(_onboardingKey, true);

  static bool get isDarkMode => _prefs.getBool(_darkModeKey) ?? false;

  static Future<void> setDarkMode(bool value) =>
      _prefs.setBool(_darkModeKey, value);

  static String get languageCode => _prefs.getString(_languageKey) ?? 'en';

  static Future<void> setLanguageCode(String code) =>
      _prefs.setString(_languageKey, code);
}
