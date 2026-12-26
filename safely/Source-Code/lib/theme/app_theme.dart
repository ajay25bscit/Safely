import 'package:flutter/material.dart';

import '../utils/constants.dart';

/// Light and dark Material 3 themes for SAFELY.
class AppTheme {
  AppTheme._();

  static const String _font = 'PlusJakartaSans';
  static const List<String> _fallback = ['NotoSansTamil'];

  static ThemeData light() => _build(Brightness.light);

  static ThemeData dark() => _build(Brightness.dark);

  static ThemeData _build(Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    final seeded = ColorScheme.fromSeed(
      seedColor: AppConstants.navy,
      brightness: brightness,
    );
    final scheme = seeded.copyWith(
      primary: isDark ? AppConstants.skyLight : AppConstants.navy,
      onPrimary: isDark ? AppConstants.navyDeep : Colors.white,
      primaryContainer: isDark
          ? const Color(0xFF17395C)
          : const Color(0xFFD9E9FB),
      onPrimaryContainer: isDark
          ? const Color(0xFFD9E9FB)
          : AppConstants.navyDeep,
      secondary: AppConstants.sky,
      onSecondary: Colors.white,
      secondaryContainer: isDark
          ? const Color(0xFF123B65)
          : AppConstants.accent,
      onSecondaryContainer: isDark
          ? const Color(0xFFD9E9FB)
          : AppConstants.navy,
      tertiary: isDark ? const Color(0xFF8FD0FF) : const Color(0xFF1976D2),
      onTertiary: isDark ? AppConstants.navyDeep : Colors.white,
      surface: isDark ? AppConstants.darkSurface : Colors.white,
      onSurface: isDark ? const Color(0xFFE8F1FA) : AppConstants.textDark,
      onSurfaceVariant: isDark
          ? const Color(0xFFB5C8DB)
          : const Color(0xFF4B6078),
      outline: isDark ? const Color(0xFF3A536B) : const Color(0xFFB6C6D9),
      outlineVariant: isDark
          ? const Color(0xFF243B50)
          : const Color(0xFFDDE6F0),
      error: isDark ? const Color(0xFFFF6B6B) : AppConstants.danger,
      onError: isDark ? const Color(0xFF2B0000) : Colors.white,
      errorContainer: isDark
          ? const Color(0xFF4A1F1F)
          : const Color(0xFFFFE9E9),
      onErrorContainer: isDark
          ? const Color(0xFFFFDAD6)
          : const Color(0xFF7A1212),
      surfaceTint: Colors.transparent,
    );
    final scaffold = isDark
        ? AppConstants.darkBackground
        : AppConstants.background;
    final onSurface = scheme.onSurface;
    final muted = scheme.onSurfaceVariant;

    final baseText =
        Typography.material2021(
          platform: TargetPlatform.android,
          colorScheme: scheme,
        ).englishLike.apply(
          bodyColor: onSurface,
          displayColor: onSurface,
          fontFamily: _font,
          fontFamilyFallback: _fallback,
        );

    TextStyle titleStyle({
      double size = 20,
      FontWeight weight = FontWeight.w700,
    }) => TextStyle(
      fontFamily: _font,
      fontFamilyFallback: _fallback,
      fontSize: size,
      fontWeight: weight,
      color: onSurface,
      letterSpacing: -0.2,
    );

    final roundedCard = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(20),
      side: BorderSide(color: scheme.outlineVariant),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor: scaffold,
      canvasColor: scaffold,
      fontFamily: _font,
      fontFamilyFallback: _fallback,
      textTheme: baseText,
      dividerColor: scheme.outlineVariant,
      dividerTheme: DividerThemeData(
        color: scheme.outlineVariant,
        thickness: 1,
        space: 1,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: scaffold,
        foregroundColor: onSurface,
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        centerTitle: false,
        titleSpacing: 20,
        titleTextStyle: titleStyle(size: 20),
        iconTheme: IconThemeData(color: onSurface),
        actionsIconTheme: IconThemeData(color: onSurface),
      ),
      cardTheme: CardThemeData(
        color: isDark ? AppConstants.darkSurface : Colors.white,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: roundedCard,
        clipBehavior: Clip.antiAlias,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: isDark ? const Color(0xFF13283C) : Colors.white,
        hintStyle: TextStyle(
          color: muted,
          fontWeight: FontWeight.w500,
          fontFamily: _font,
          fontFamilyFallback: _fallback,
        ),
        labelStyle: TextStyle(
          color: muted,
          fontFamily: _font,
          fontFamilyFallback: _fallback,
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide(color: scheme.outlineVariant),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide(color: scheme.outlineVariant),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide(color: scheme.primary, width: 1.6),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide(color: scheme.error),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide(color: scheme.error, width: 1.6),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(64, 52),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          textStyle: const TextStyle(
            fontFamily: _font,
            fontFamilyFallback: _fallback,
            fontWeight: FontWeight.w700,
            fontSize: 15,
          ),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          minimumSize: const Size(64, 52),
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          textStyle: const TextStyle(
            fontFamily: _font,
            fontFamilyFallback: _fallback,
            fontWeight: FontWeight.w700,
            fontSize: 15,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(64, 52),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          side: BorderSide(color: scheme.outline),
          textStyle: const TextStyle(
            fontFamily: _font,
            fontFamilyFallback: _fallback,
            fontWeight: FontWeight.w700,
            fontSize: 15,
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: const TextStyle(
            fontFamily: _font,
            fontFamilyFallback: _fallback,
            fontWeight: FontWeight.w700,
            fontSize: 14,
          ),
        ),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(
          foregroundColor: onSurface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: isDark ? AppConstants.darkSurface : Colors.white,
        surfaceTintColor: Colors.transparent,
        indicatorColor: isDark ? const Color(0xFF1B4570) : AppConstants.accent,
        elevation: 0,
        height: 72,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return TextStyle(
            fontFamily: _font,
            fontFamilyFallback: _fallback,
            fontSize: 11.5,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            color: selected ? scheme.primary : muted,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(
            size: 24,
            color: selected ? scheme.primary : muted,
          );
        }),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: isDark ? AppConstants.darkSurface : Colors.white,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        titleTextStyle: titleStyle(size: 20),
        contentTextStyle: TextStyle(
          fontFamily: _font,
          fontFamilyFallback: _fallback,
          fontSize: 14.5,
          height: 1.5,
          color: muted,
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: isDark ? const Color(0xFF1B334A) : AppConstants.navy,
        contentTextStyle: const TextStyle(
          color: Colors.white,
          fontFamily: _font,
          fontFamilyFallback: _fallback,
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: scheme.primary,
        linearTrackColor: scheme.outlineVariant,
        circularTrackColor: scheme.outlineVariant,
      ),
      listTileTheme: ListTileThemeData(
        iconColor: scheme.primary,
        textColor: onSurface,
        titleTextStyle: TextStyle(
          fontFamily: _font,
          fontFamilyFallback: _fallback,
          fontSize: 15,
          fontWeight: FontWeight.w600,
          color: onSurface,
        ),
        subtitleTextStyle: TextStyle(
          fontFamily: _font,
          fontFamilyFallback: _fallback,
          fontSize: 13,
          height: 1.4,
          color: muted,
        ),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: isDark ? AppConstants.darkSurface : Colors.white,
        surfaceTintColor: Colors.transparent,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
      ),
    );
  }
}
