import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/refill.dart';

/// Saves refills and settings on the phone with SharedPreferences,
/// so the data is still there after the app is closed.
class StorageService {
  static const _refillsKey = 'refills';
  static const _settingsKey = 'settings';

  /// Returns the saved refills, or null if nothing was saved yet.
  static Future<List<Refill>?> loadRefills() async {
    final prefs = await SharedPreferences.getInstance();
    final text = prefs.getString(_refillsKey);
    if (text == null) return null;
    try {
      final list = jsonDecode(text) as List<dynamic>;
      return list
          .map((item) => Refill.fromJson(item as Map<String, dynamic>))
          .toList();
    } on FormatException {
      return null;
    } on TypeError {
      return null;
    }
  }

  static Future<void> saveRefills(List<Refill> refills) async {
    final prefs = await SharedPreferences.getInstance();
    final text = jsonEncode(refills.map((r) => r.toJson()).toList());
    await prefs.setString(_refillsKey, text);
  }

  /// Returns the saved settings, or null if nothing was saved yet.
  static Future<UserSettings?> loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    final text = prefs.getString(_settingsKey);
    if (text == null) return null;
    try {
      return UserSettings.fromJson(jsonDecode(text) as Map<String, dynamic>);
    } on FormatException {
      return null;
    } on TypeError {
      return null;
    }
  }

  static Future<void> saveSettings(UserSettings settings) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_settingsKey, jsonEncode(settings.toJson()));
  }
}
