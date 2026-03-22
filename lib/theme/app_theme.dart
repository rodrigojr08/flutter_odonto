import 'package:flutter/material.dart';

class AppTheme {
  static const Color primary = Color(0xFF006D4E);
  static const Color primaryFixedDim = Color(0xFF78E9BB);
  static const Color secondaryFixedDim = Color(0xFF97DEFC);
  static const Color tertiaryContainer = Color(0xFFBFEAF7);
  static const Color urgentContainer = Color(0xFFD7EEF8);
  static const Color infoContainer = Color(0xFFE0F2FB);
  static const Color successContainer = Color(0xFFD9F5E8);

  static const Color background = Color(0xFFF6FAF8);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceLow = Color(0xFFEFF5F3);
  static const Color surfaceContainer = Color(0xFFE8EFED);

  static const Color onSurface = Color(0xFF2B3433);
  static const Color onSurfaceVariant = Color(0xFF58615F);
  static const Color onInfo = Color(0xFF184A5D);

  static ThemeData lightTheme() {
    final colorScheme = const ColorScheme.light(
      primary: primary,
      secondary: Color(0xFF0E6781),
      tertiary: Color(0xFF2B7DA0),
      surface: surface,
      onSurface: onSurface,
      error: Color(0xFFAC3434),
      onPrimary: Color(0xFFE5FFF0),
    );

    final baseTextTheme = Typography.material2021().black;
    final bodyStyle = const TextStyle(
      color: onSurfaceVariant,
      fontSize: 16,
      height: 1.45,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: background,
      textTheme: baseTextTheme.copyWith(
        headlineLarge: baseTextTheme.headlineLarge?.copyWith(
          fontWeight: FontWeight.w800,
          color: onSurface,
          letterSpacing: -0.5,
        ),
        headlineMedium: baseTextTheme.headlineMedium?.copyWith(
          fontWeight: FontWeight.w700,
          color: onSurface,
          letterSpacing: -0.3,
        ),
        titleLarge: baseTextTheme.titleLarge?.copyWith(
          fontWeight: FontWeight.w700,
          color: onSurface,
        ),
        bodyLarge: bodyStyle,
        bodyMedium: bodyStyle.copyWith(fontSize: 15),
        labelLarge: baseTextTheme.labelLarge?.copyWith(
          fontWeight: FontWeight.w700,
          letterSpacing: 0.4,
        ),
      ),
      appBarTheme: AppBarTheme(
        elevation: 0,
        centerTitle: true,
        backgroundColor: background,
        foregroundColor: primary,
        scrolledUnderElevation: 0,
        iconTheme: const IconThemeData(color: primary),
        titleTextStyle: const TextStyle(
          fontWeight: FontWeight.w700,
          fontSize: 24,
          color: primary,
        ),
      ),
      cardTheme: CardThemeData(
        color: surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(28),
        ),
        margin: EdgeInsets.zero,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          elevation: 0,
          foregroundColor: colorScheme.onPrimary,
          overlayColor: primary.withAlpha(30),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(999),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: primary,
          side: const BorderSide(color: Color(0x33006D4E)),
          minimumSize: const Size.fromHeight(52),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(999),
          ),
        ),
      ),
    );
  }
}
