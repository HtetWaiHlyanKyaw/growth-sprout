import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class AppUserStorageService {
  // final SharedPreferences prefs;
  //
  // AppUserStorageService(this.prefs);

  Future<void> saveUserPreferences(
    String userId,
    bool notifications,
    bool darkMode,
    bool downloadWithWifi,
  ) async {
    final prefs = await SharedPreferences.getInstance();
    final userPrefs = {
      'notifications': notifications,
      'dark_mode': darkMode,
      'download_with_wifi': downloadWithWifi,
    };
    await prefs.setString(userId, jsonEncode(userPrefs));
  }

  Future<Map<String, bool>> getUserPreferences(String userId) async {
    final prefs = await SharedPreferences.getInstance();

    final userPreferences = await prefs.getString(userId);
    if (userPreferences != null) {
      final userPreferencesMap =
          jsonDecode(userPreferences) as Map<String, dynamic>;
      return userPreferencesMap.map(
        (key, value) => MapEntry(key, value as bool),
      );
    }

    return {
      'notifications': true,
      'dark_mode': true,
      'download_with_wifi': false,
    };
  }
}
