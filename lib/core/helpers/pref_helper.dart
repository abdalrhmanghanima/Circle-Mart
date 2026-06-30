import 'package:shared_preferences/shared_preferences.dart';

class PrefHelper {
  static SharedPreferences? _prefs;

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  static Future<bool> setString(String key, String value) async {
    return await _prefs!.setString(key, value);
  }

  static String? getString(String key) {
    return _prefs!.getString(key);
  }

  static Future<bool> remove(String key) async {
    return await _prefs!.remove(key);
  }

  static bool containsKey(String key) {
    return _prefs!.containsKey(key);
  }
}