import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../utils/constants.dart';

/// Persists language, theme, onboarding and notification choices.
class PreferencesProvider extends ChangeNotifier {
  PreferencesProvider(this._prefs) {
    _load();
  }

  final SharedPreferences _prefs;

  String _languageCode = AppConstants.langEnglish;
  ThemeMode _themeMode = ThemeMode.system;
  bool _onboardingComplete = false;
  bool _notificationsEnabled = false;

  String get languageCode => _languageCode;
  Locale get locale => Locale(_languageCode);
  ThemeMode get themeMode => _themeMode;
  bool get onboardingComplete => _onboardingComplete;
  bool get notificationsEnabled => _notificationsEnabled;

  void _load() {
    final storedLanguage = _prefs.getString(AppConstants.prefLanguage);
    if (storedLanguage == AppConstants.langEnglish ||
        storedLanguage == AppConstants.langTamil) {
      _languageCode = storedLanguage!;
    }
    _themeMode = _themeModeFromStorage(
      _prefs.getString(AppConstants.prefThemeMode),
    );
    _onboardingComplete =
        _prefs.getBool(AppConstants.prefOnboardingComplete) ?? false;
    _notificationsEnabled =
        _prefs.getBool(AppConstants.prefNotificationsEnabled) ?? false;
  }

  static ThemeMode _themeModeFromStorage(String? value) {
    switch (value) {
      case 'light':
        return ThemeMode.light;
      case 'dark':
        return ThemeMode.dark;
      case 'system':
      default:
        return ThemeMode.system;
    }
  }

  static String _themeModeToStorage(ThemeMode mode) {
    switch (mode) {
      case ThemeMode.light:
        return 'light';
      case ThemeMode.dark:
        return 'dark';
      case ThemeMode.system:
        return 'system';
    }
  }

  Future<void> setLanguage(String code) async {
    if (code == _languageCode) return;
    if (code != AppConstants.langEnglish && code != AppConstants.langTamil) {
      return;
    }
    _languageCode = code;
    notifyListeners();
    await _prefs.setString(AppConstants.prefLanguage, code);
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    if (mode == _themeMode) return;
    _themeMode = mode;
    notifyListeners();
    await _prefs.setString(
      AppConstants.prefThemeMode,
      _themeModeToStorage(mode),
    );
  }

  Future<void> setOnboardingComplete(bool value) async {
    if (_onboardingComplete == value) return;
    _onboardingComplete = value;
    notifyListeners();
    await _prefs.setBool(AppConstants.prefOnboardingComplete, value);
  }

  Future<void> setNotificationsEnabled(bool value) async {
    if (_notificationsEnabled == value) return;
    _notificationsEnabled = value;
    notifyListeners();
    await _prefs.setBool(AppConstants.prefNotificationsEnabled, value);
  }
}
