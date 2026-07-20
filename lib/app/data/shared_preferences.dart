import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefsHelper {
  static SharedPreferences? _prefs;

  // Initialize shared preferences
  static Future<void> init() async {
    _prefs ??= await SharedPreferences.getInstance();
  }

  // Save string
  static Future<bool> setString(String key, String value) async {
    await init();
    return _prefs!.setString(key, value);
  }

  // Get string
  static String? getString(String key) {
    return _prefs?.getString(key);
  }

  // Save boolean
  static Future<bool> setBool(String key, bool value) async {
    await init();
    return _prefs!.setBool(key, value);
  }

  // Get boolean
  static bool getBool(String key, {bool defaultValue = false}) {
    return _prefs?.getBool(key) ?? defaultValue;
  }

  // Save int
  static Future<bool> setInt(String key, int value) async {
    await init();
    return _prefs!.setInt(key, value);
  }

  // Get int
  static int? getInt(String key) {
    return _prefs?.getInt(key);
  }

  // Remove key
  static Future<bool> remove(String key) async {
    await init();
    return _prefs!.remove(key);
  }

  // Clear all keys
  static Future<bool> clearAll() async {
    await init();
    return _prefs!.clear();
  }
}
