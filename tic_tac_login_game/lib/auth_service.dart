import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  static const _kUsername = 'username';
  static const _kPassword = 'password';
  static const _kLoggedIn = 'logged_in';

  /// sign up (stores creds locally) – demo only, not secure for production
  static Future<bool> signUp(String username, String password) async {
    final sp = await SharedPreferences.getInstance();
    // simple rule: prevent overwrite if a user already exists
    if (sp.containsKey(_kUsername)) return false;
    await sp.setString(_kUsername, username.trim());
    await sp.setString(_kPassword, password);
    await sp.setBool(_kLoggedIn, true);
    return true;
  }

  /// login with stored creds
  static Future<bool> login(String username, String password) async {
    final sp = await SharedPreferences.getInstance();
    final u = sp.getString(_kUsername);
    final p = sp.getString(_kPassword);
    final ok = (u != null && p != null && u == username.trim() && p == password);
    if (ok) await sp.setBool(_kLoggedIn, true);
    return ok;
  }

  static Future<void> logout() async {
    final sp = await SharedPreferences.getInstance();
    await sp.setBool(_kLoggedIn, false);
  }

  static Future<bool> isLoggedIn() async {
    final sp = await SharedPreferences.getInstance();
    return sp.getBool(_kLoggedIn) ?? false;
  }

  static Future<String?> currentUser() async {
    final sp = await SharedPreferences.getInstance();
    final logged = sp.getBool(_kLoggedIn) ?? false;
    return logged ? sp.getString(_kUsername) : null;
  }
}
