import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../utils/constants.dart';

/// Provider for managing app settings
class SettingsProvider extends ChangeNotifier {
  // Settings values
  ThemeMode _themeMode = ThemeMode.system;
  String _language = 'en';
  bool _isAdFree = false;
  int _decimalPlaces = 4;
  bool _hapticFeedback = true;
  bool _soundEffects = false;
  String _lastUsedCategory = 'length';

  // Getters
  ThemeMode get themeMode => _themeMode;
  bool get isDarkMode => _themeMode == ThemeMode.dark;
  bool get isLightMode => _themeMode == ThemeMode.light;
  bool get isSystemMode => _themeMode == ThemeMode.system;
  String get language => _language;
  bool get isArabic => _language == 'ar';
  bool get isEnglish => _language == 'en';
  bool get isAdFree => _isAdFree;
  int get decimalPlaces => _decimalPlaces;
  bool get hapticFeedback => _hapticFeedback;
  bool get soundEffects => _soundEffects;
  String get lastUsedCategory => _lastUsedCategory;

  /// Load all settings from SharedPreferences
  Future<void> loadSettings() async {
    try {
      final prefs = await SharedPreferences.getInstance();

      // Theme mode
      final themeModeIndex =
          prefs.getInt(AppConstants.keyThemeMode) ?? ThemeMode.system.index;
      _themeMode = ThemeMode
          .values[themeModeIndex.clamp(0, ThemeMode.values.length - 1)];

      // Language
      _language = prefs.getString(AppConstants.keyLanguage) ?? 'en';

      // Ad-free status
      _isAdFree = prefs.getBool(AppConstants.keyAdFree) ?? false;

      // Decimal places (2-6)
      _decimalPlaces = (prefs.getInt(AppConstants.keyDecimalPlaces) ?? 4).clamp(
        2,
        6,
      );

      // Haptic feedback
      _hapticFeedback = prefs.getBool(AppConstants.keyHapticFeedback) ?? true;

      // Sound effects
      _soundEffects = prefs.getBool(AppConstants.keySoundEffects) ?? false;

      // Last used category
      _lastUsedCategory =
          prefs.getString(AppConstants.keyLastCategory) ?? 'length';

      notifyListeners();
    } catch (e) {
      debugPrint('Error loading settings: $e');
    }
  }

  /// Set the theme mode
  Future<void> setThemeMode(ThemeMode mode) async {
    if (_themeMode == mode) return;

    _themeMode = mode;
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setInt(AppConstants.keyThemeMode, mode.index);
    } catch (e) {
      debugPrint('Error saving theme mode: $e');
    }
  }

  /// Set the language
  Future<void> setLanguage(String value) async {
    if (_language == value) return;

    _language = value;
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(AppConstants.keyLanguage, value);
    } catch (e) {
      debugPrint('Error saving language: $e');
    }
  }

  /// Set ad-free status
  Future<void> setAdFree(bool value) async {
    if (_isAdFree == value) return;

    _isAdFree = value;
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(AppConstants.keyAdFree, value);
    } catch (e) {
      debugPrint('Error saving ad-free status: $e');
    }
  }

  /// Set decimal places (2-6)
  Future<void> setDecimalPlaces(int value) async {
    final clampedValue = value.clamp(2, 6);
    if (_decimalPlaces == clampedValue) return;

    _decimalPlaces = clampedValue;
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setInt(AppConstants.keyDecimalPlaces, clampedValue);
    } catch (e) {
      debugPrint('Error saving decimal places: $e');
    }
  }

  /// Set haptic feedback
  Future<void> setHapticFeedback(bool value) async {
    if (_hapticFeedback == value) return;

    _hapticFeedback = value;
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(AppConstants.keyHapticFeedback, value);
    } catch (e) {
      debugPrint('Error saving haptic feedback: $e');
    }
  }

  /// Set sound effects
  Future<void> setSoundEffects(bool value) async {
    if (_soundEffects == value) return;

    _soundEffects = value;
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(AppConstants.keySoundEffects, value);
    } catch (e) {
      debugPrint('Error saving sound effects: $e');
    }
  }

  /// Set last used category
  Future<void> setLastUsedCategory(String categoryId) async {
    if (_lastUsedCategory == categoryId) return;

    _lastUsedCategory = categoryId;
    // Don't notify listeners for this - it's just for persistence

    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(AppConstants.keyLastCategory, categoryId);
    } catch (e) {
      debugPrint('Error saving last category: $e');
    }
  }

  /// Reset all settings to defaults
  Future<void> resetToDefaults() async {
    _themeMode = ThemeMode.system;
    _language = 'en';
    _decimalPlaces = 4;
    _hapticFeedback = true;
    _soundEffects = false;
    _lastUsedCategory = 'length';
    // Note: _isAdFree is NOT reset as it's a purchase

    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setInt(AppConstants.keyThemeMode, ThemeMode.system.index);
      await prefs.setString(AppConstants.keyLanguage, 'en');
      await prefs.setInt(AppConstants.keyDecimalPlaces, 4);
      await prefs.setBool(AppConstants.keyHapticFeedback, true);
      await prefs.setBool(AppConstants.keySoundEffects, false);
      await prefs.setString(AppConstants.keyLastCategory, 'length');
    } catch (e) {
      debugPrint('Error resetting settings: $e');
    }
  }

  /// Toggle dark mode (convenience method)
  Future<void> toggleDarkMode() async {
    await setThemeMode(
      _themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark,
    );
  }

  /// Toggle language between English and Arabic
  Future<void> toggleLanguage() async {
    await setLanguage(_language == 'en' ? 'ar' : 'en');
  }
}
