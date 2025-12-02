import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class ProfilePrefsService {
  static const String KEY_PROFILE_DATA = "profile_data";

  /// Save Data
  static Future<void> saveProfile(Map<String, dynamic> data) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(KEY_PROFILE_DATA, jsonEncode(data));
  }

  /// Load Data
  static Future<Map<String, dynamic>?> loadProfile() async {
    final prefs = await SharedPreferences.getInstance();
    final String? jsonString = prefs.getString(KEY_PROFILE_DATA);

    if (jsonString == null) return null;

    return jsonDecode(jsonString);
  }

  /// Clear Data
  static Future<void> clearProfile() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(KEY_PROFILE_DATA);
  }
}
