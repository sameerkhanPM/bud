import 'package:key_change_entertainment/core/constants/constants.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CacheManager {
  CacheManager._();
  static CacheManager? _instance;
  static CacheManager get instance {
    _instance ??= CacheManager._();
    return _instance!;
  }

  /// -------------------------------
  /// Helpers
  /// -------------------------------

  Future<SharedPreferences> get _prefs async =>
      await SharedPreferences.getInstance();

  /// -------------------------------
  /// Auth Checks
  /// -------------------------------

  Future<bool> isLoggedIn() async {
    final prefs = await _prefs;
    return prefs.containsKey(AppConstants.accessToken);
  }

  Future<bool> isNewUser() async {
    final prefs = await _prefs;
    return !(prefs.containsKey(AppConstants.isNewUser));
  }

  /// -------------------------------
  /// Generic Data Operations
  /// -------------------------------

  Future<void> saveData(String key, String value) async {
    final prefs = await _prefs;
    await prefs.setString(key, value);
  }

  Future<String?> getData(String key) async {
    final prefs = await _prefs;
    return prefs.getString(key) ?? '';
  }

  Future<void> removeData(String key) async {
    final prefs = await _prefs;
    await prefs.remove(key);
  }

  Future<void> clearAllData() async {
    final prefs = await _prefs;
    await prefs.remove(AppConstants.accessToken);
    await prefs.remove(AppConstants.user);
    await prefs.remove(AppConstants.userId);
    await prefs.remove(AppConstants.username);
    await prefs.remove(AppConstants.email);
  }
}
