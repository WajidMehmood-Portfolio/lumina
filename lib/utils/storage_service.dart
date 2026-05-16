import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/aura_entry.dart';

class StorageService {
  static const String _historyKey = 'aura_history';
  static const String _userNameKey = 'user_name';
  static const String _onboardingKey = 'onboarding_complete';

  static Future<void> saveHistory(List<AuraEntry> history) async {
    final prefs = await SharedPreferences.getInstance();
    final String encoded = jsonEncode(history.map((e) => e.toJson()).toList());
    await prefs.setString(_historyKey, encoded);
  }

  static Future<List<AuraEntry>> getHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final String? encoded = prefs.getString(_historyKey);
    if (encoded == null) return [];
    final List<dynamic> decoded = jsonDecode(encoded);
    return decoded.map((item) => AuraEntry.fromJson(item)).toList();
  }

  static Future<void> setUserName(String name) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_userNameKey, name);
  }

  static Future<String?> getUserName() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_userNameKey);
  }

  static Future<void> setOnboardingComplete() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_onboardingKey, true);
  }

  static Future<bool> isOnboardingComplete() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_onboardingKey) ?? false;
  }

  static Future<void> clearAll() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }
}
