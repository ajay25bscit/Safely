import 'package:flutter/material.dart';

/// App-wide constants, preference keys and design tokens.
class AppConstants {
  AppConstants._();

  static const String appName = 'SAFELY';
  static const String tagline = 'Know Your Rights. Stay Safe.';
  static const String fallbackVersion = '1.0.0';

  // Database
  static const String databaseName = 'safely.db';
  static const int databaseVersion = 1;
  static const String seedVersion = '1';
  static const String contentLastReviewed = '2026-12-23';

  // SharedPreferences keys
  static const String prefLanguage = 'safely_language';
  static const String prefThemeMode = 'safely_theme_mode';
  static const String prefOnboardingComplete = 'safely_onboarding_complete';
  static const String prefNotificationsEnabled = 'safely_notifications_enabled';

  // Supported language codes
  static const String langEnglish = 'en';
  static const String langTamil = 'ta';
  static const List<Locale> supportedLocales = [
    Locale(langEnglish),
    Locale(langTamil),
  ];

  // Brand colours
  static const Color navy = Color(0xFF123B65);
  static const Color navyDeep = Color(0xFF09203A);
  static const Color sky = Color(0xFF2196F3);
  static const Color skyLight = Color(0xFF64B5F6);
  static const Color background = Color(0xFFF7F9FC);
  static const Color darkBackground = Color(0xFF08131F);
  static const Color darkSurface = Color(0xFF102132);
  static const Color accent = Color(0xFFE3F2FD);
  static const Color success = Color(0xFF1B9C6B);
  static const Color warning = Color(0xFFE58A1F);
  static const Color danger = Color(0xFFD64545);
  static const Color textDark = Color(0xFF10243E);

  static const Color emergencyRed = Color(0xFFD64545);
  static const Color emergencyRedSoft = Color(0xFFFFECEC);

  static const String phoneErss = '112';
  static const String phoneWomen = '181';
  static const String phoneChild = '1098';
  static const String phoneCyber = '1930';
  static const String phoneLegalAid = '15100';
  static const String phoneElderLine = '14567';

  static const String erssUrl = 'https://112.gov.in';
  static const String womenHelplineUrl = 'https://wcd.gov.in/women/help';
  static const String childHelplineUrl = 'https://childlineindia.org.in';
  static const String cyberCrimeUrl = 'https://www.cybercrime.gov.in';

  static const int featuredTopicId = 1;

  static bool isTamil(String languageCode) => languageCode == langTamil;
}

/// Visual identity of a safety category. The DB stores the [key].
class CategoryVisual {
  final IconData icon;
  final Color color;
  const CategoryVisual(this.icon, this.color);
}

const Map<String, CategoryVisual> kCategoryVisuals = {
  'personal': CategoryVisual(Icons.verified_user_rounded, Color(0xFF1E88E5)),
  'women': CategoryVisual(Icons.female_rounded, Color(0xFFD81B60)),
  'child': CategoryVisual(Icons.child_care_rounded, Color(0xFFF57C00)),
  'senior': CategoryVisual(Icons.elderly_rounded, Color(0xFF7E57C2)),
  'work': CategoryVisual(Icons.work_rounded, Color(0xFF00897B)),
  'cyber': CategoryVisual(Icons.shield_rounded, Color(0xFF3949AB)),
  'public': CategoryVisual(Icons.account_balance_rounded, Color(0xFF00838F)),
  'consumer': CategoryVisual(Icons.shopping_bag_rounded, Color(0xFFB7791F)),
  'road': CategoryVisual(Icons.directions_car_rounded, Color(0xFF546E7A)),
  'emergency': CategoryVisual(Icons.emergency_rounded, Color(0xFFD64545)),
};

CategoryVisual categoryVisual(String key) =>
    kCategoryVisuals[key] ??
    const CategoryVisual(Icons.shield_rounded, Color(0xFF2196F3));

/// Escapes a string for safe use in a SQL LIKE pattern with ESCAPE '\'.
String escapeLikePattern(String input) {
  return input
      .replaceAll('\\', '\\\\')
      .replaceAll('%', '\\%')
      .replaceAll('_', '\\_');
}
