import 'package:shared_preferences/shared_preferences.dart';

import '../core/constants/app_constants.dart';

/// التخزين المحلي: كل حاجة عايزينها تفضل موجودة بعد ما نقفل التطبيق.
class LocalStorageService {
  const LocalStorageService(this._preferences);

  final SharedPreferences _preferences;

  bool get isLoggedIn => _preferences.getBool(AppConstants.sessionKey) ?? false;

  String? get userEmail => _preferences.getString(AppConstants.userEmailKey);

  Future<void> saveSession({required String email}) async {
    await _preferences.setBool(AppConstants.sessionKey, true);
    await _preferences.setString(AppConstants.userEmailKey, email);
  }

  Future<void> clearSession() async {
    await _preferences.remove(AppConstants.sessionKey);
    await _preferences.remove(AppConstants.userEmailKey);
  }

  bool get isDarkMode => _preferences.getBool(AppConstants.darkModeKey) ?? false;

  String get languageCode =>
      _preferences.getString(AppConstants.languageKey) ?? 'ar';

  Future<void> saveLanguage(String code) {
    return _preferences.setString(AppConstants.languageKey, code);
  }

  Future<void> saveDarkMode(bool value) {
    return _preferences.setBool(AppConstants.darkModeKey, value);
  }

  Set<String> get favoriteIds {
    final List<String> ids =
        _preferences.getStringList(AppConstants.favoritesKey) ?? <String>[];
    return ids.toSet();
  }

  Future<void> saveFavorites(Set<String> ids) {
    return _preferences.setStringList(AppConstants.favoritesKey, ids.toList());
  }
}
