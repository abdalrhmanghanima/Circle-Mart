import 'package:circle_mart_app/data/auth/model/user_model.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
class PrefHelper {
  static SharedPreferences? _prefs;

  static const String userKey = 'user';
  static const String tokenKey = 'token';
  static const String firebaseTokenKey = 'firebase_token';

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

  static Future<void> saveUser(UserModel user) async {
    await setString(
      userKey,
      jsonEncode(user.toJson()),
    );
  }

  static UserModel? getUser() {
    final userJson = getString(userKey);

    if (userJson == null) return null;

    return UserModel.fromJson(
      jsonDecode(userJson),
    );
  }

  static Future<void> removeUser() async {
    await remove(userKey);
  }
  static Future<void> clearUserData() async {
    await remove(userKey);
    await remove(tokenKey);
    await remove(firebaseTokenKey);
  }
}