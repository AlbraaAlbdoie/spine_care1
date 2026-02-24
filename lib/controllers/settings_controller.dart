import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsController extends GetxController {
  // Observable variables
  var isDarkMode = false.obs;
  var currentLanguage = 'ar'.obs; // 'ar' for Arabic, 'en' for English
  
  static const String _darkModeKey = 'isDarkMode';
  static const String _languageKey = 'language';

  @override
  void onInit() {
    super.onInit();
    loadSettings();
  }

  // Load settings from shared preferences
  Future<void> loadSettings() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      isDarkMode.value = prefs.getBool(_darkModeKey) ?? false;
      currentLanguage.value = prefs.getString(_languageKey) ?? 'ar';
      
      // Apply theme
      Get.changeThemeMode(isDarkMode.value ? ThemeMode.dark : ThemeMode.light);
      
      // Apply language
      Get.updateLocale(Locale(currentLanguage.value));
    } catch (e) {
      debugPrint('Error loading settings: $e');
    }
  }

  // Toggle dark mode
  Future<void> toggleDarkMode(bool value) async {
    try {
      isDarkMode.value = value;
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_darkModeKey, value);
      
      // Change theme
      Get.changeThemeMode(value ? ThemeMode.dark : ThemeMode.light);
    } catch (e) {
      debugPrint('Error saving dark mode: $e');
    }
  }

  // Change language
  Future<void> changeLanguage(String langCode) async {
    try {
      currentLanguage.value = langCode;
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_languageKey, langCode);
      
      // Update locale
      Get.updateLocale(Locale(langCode));
    } catch (e) {
      debugPrint('Error changing language: $e');
    }
  }

  // Get display name for current language
  String get languageDisplayName {
    return currentLanguage.value == 'ar' ? 'العربية' : 'English';
  }
}
