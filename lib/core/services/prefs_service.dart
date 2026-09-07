import 'package:shared_preferences/shared_preferences.dart';

/// Local key-value storage for login status and theme preference.
class PrefsService {
  static const String _loggedInKey = 'isLoggedIn';
  static const String _darkModeKey = 'isDarkMode';

  /// Saves whether the user is logged in.
  Future<void> setLoggedIn(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_loggedInKey, value);
  }

  /// Returns whether the user is logged in (default: false).
  Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_loggedInKey) ?? false;
  }

  /// Saves the user's dark-mode preference.
  Future<void> setDarkMode(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_darkModeKey, value);
  }

  /// Returns the dark-mode preference (default: true).
  Future<bool> isDarkMode() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_darkModeKey) ?? true;
  }

  /// Clears login status (theme preference is kept).
  Future<void> clear() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_loggedInKey, false);
  }
}
