// ignore_for_file: constant_identifier_names

import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class MedicationRepository {
  static const String REMINDERS_KEY = "medication_reminders";

  /// Save a reminder
  Future<void> saveReminder(Map<String, dynamic> data) async {
    final prefs = await SharedPreferences.getInstance();

    // Load existing reminders
    final String? saved = prefs.getString(REMINDERS_KEY);
    List<dynamic> all = saved != null ? jsonDecode(saved) : [];

    // Add new reminder
    all.add(data);

    // Save back to SharedPreferences
    await prefs.setString(REMINDERS_KEY, jsonEncode(all));
  }

  /// Load all reminders
  Future<List<Map<String, dynamic>>> loadReminders() async {
    final prefs = await SharedPreferences.getInstance();

    final String? saved = prefs.getString(REMINDERS_KEY);
    if (saved == null) return [];

    final List<dynamic> jsonList = jsonDecode(saved);
    return jsonList.map((e) => Map<String, dynamic>.from(e)).toList();
  }

  /// Delete a reminder (optional)
  Future<void> deleteReminder(int index) async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString(REMINDERS_KEY);
    if (saved == null) return;

    List<dynamic> all = jsonDecode(saved);
    all.removeAt(index);

    await prefs.setString(REMINDERS_KEY, jsonEncode(all));
  }
}
