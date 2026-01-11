import 'package:shared_preferences/shared_preferences.dart';

class SessionService {
  static const _kIsLoggedIn = 'is_logged_in';
  static const _kUserEmail = 'user_email';
  static const _kUserName = 'user_name';
  static const _kUserToken = "user_token";

  static Future<void> setLoggedIn({required bool value, required String userName, String? email, String? token}) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_kIsLoggedIn, value);
    await prefs.setString(_kUserName, userName);

    if (email != null) {
      await prefs.setString(_kUserEmail, email);
    }

    if (token != null) {
      await prefs.setString(_kUserToken, token);
    }
  }

  static Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_kIsLoggedIn) ?? false;
  }

  static Future<String?> getUserEmail() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_kUserEmail);
  }

  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_kIsLoggedIn, false);
    await prefs.remove(_kUserEmail);
    await prefs.remove(_kUserName);
    await prefs.remove(_kUserToken);
  }

  static Future<String?> getUserName() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_kUserName);
  }
}