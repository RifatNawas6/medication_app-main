import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../models/user_profile.dart';

class SharedPreferencesService {
  static const String _userProfileKey = 'user_profile';
  static const String _userProfilesKey = 'user_profiles';
  static const String _stepGoalKey = 'step_goal';
  static const String _profileImagePathKey = 'profile_image_path';
  static const String _profileNameKey = 'profile_name';

  // 🔥 Language key
  static const String _languageKey = 'app_language';

  // Default step goal
  static const int defaultStepGoal = 10000;

  static SharedPreferencesService? _instance;
  static SharedPreferences? _prefs;

  SharedPreferencesService._();

  static Future<SharedPreferencesService> getInstance() async {
    if (_instance == null) {
      _instance = SharedPreferencesService._();
      _prefs = await SharedPreferences.getInstance();
    }
    return _instance!;
  }

  // ---------------- Save Full Profile Data ----------------
  Future<void> saveProfileSetupData(Map<String, dynamic> data) async {
    await _prefs!.setString('profile_setup_data', jsonEncode(data));
  }

  // ---------------- Load Full Profile Data ----------------
  Future<Map<String, dynamic>?> getProfileSetupData() async {
    final raw = _prefs!.getString('profile_setup_data');
    if (raw == null) return null;
    return jsonDecode(raw);
  }

  // -----------------------------
  // 🔤 LANGUAGE MANAGEMENT
  // -----------------------------

  /// Save selected language ('en' or 'bn')
  Future<void> saveLanguage(String languageCode) async {
    await _prefs?.setString(_languageKey, languageCode);
  }

  /// Load saved language
  Future<String?> getLanguage() async {
    return _prefs?.getString(_languageKey);
  }

  // -----------------------------
  // PROFILE MANAGEMENT
  // -----------------------------

  Future<void> saveUserProfile(UserProfile profile) async {
    await _prefs?.setString(_profileNameKey, profile.name);
    await _prefs?.setString(_profileImagePathKey, profile.imagePath ?? '');
  }

  Future<UserProfile> getUserProfile() async {
    final name = _prefs?.getString(_profileNameKey) ?? 'User';
    final imagePath = _prefs?.getString(_profileImagePathKey);
    return UserProfile(
      name: name,
      imagePath: imagePath?.isNotEmpty == true ? imagePath : null,
    );
  }

  Future<void> saveProfileName(String name) async {
    await _prefs?.setString(_profileNameKey, name);
  }

  Future<void> saveProfileImagePath(String? imagePath) async {
    await _prefs?.setString(_profileImagePathKey, imagePath ?? '');
  }

  Future<String> getProfileName() async {
    return _prefs?.getString(_profileNameKey) ?? 'User';
  }

  Future<String?> getProfileImagePath() async {
    final path = _prefs?.getString(_profileImagePathKey);
    return path?.isNotEmpty == true ? path : null;
  }

  // -----------------------------
  // MULTIPLE PROFILES
  // -----------------------------

  Future<void> saveUserProfiles(List<UserProfile> profiles) async {
    final profilesMap = profiles.map((e) => e.toMap()).toList();
    final jsonStr = jsonEncode(profilesMap);
    await _prefs?.setString(_userProfilesKey, jsonStr);
  }

  Future<List<UserProfile>> getUserProfiles() async {
    final jsonStr = _prefs?.getString(_userProfilesKey);
    if (jsonStr == null || jsonStr.isEmpty) return [];

    try {
      final list = jsonDecode(jsonStr);
      return (list as List)
          .map((e) => UserProfile.fromMap(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      print('Error decoding user profiles: $e');
      return [];
    }
  }

  Future<void> addUserProfile(UserProfile profile) async {
    final profiles = await getUserProfiles();
    profiles.add(profile);
    await saveUserProfiles(profiles);
  }

  Future<void> updateUserProfile(int index, UserProfile profile) async {
    final profiles = await getUserProfiles();
    if (index >= 0 && index < profiles.length) {
      profiles[index] = profile;
      await saveUserProfiles(profiles);
    }
  }

  Future<void> removeUserProfile(int index) async {
    final profiles = await getUserProfiles();
    if (index >= 0 && index < profiles.length) {
      profiles.removeAt(index);
      await saveUserProfiles(profiles);
    }
  }

  // -----------------------------
  // STEP GOAL
  // -----------------------------

  Future<void> saveStepGoal(int stepGoal) async {
    await _prefs?.setInt(_stepGoalKey, stepGoal);
  }

  Future<int> getStepGoal() async {
    return _prefs?.getInt(_stepGoalKey) ?? defaultStepGoal;
  }

  // -----------------------------
  // CLEAR ALL
  // -----------------------------

  Future<void> clearAllData() async {
    await _prefs?.clear();
  }
}
