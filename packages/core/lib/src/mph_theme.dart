import 'package:flutter/material.dart';

import 'colors.dart';

abstract final class MphTheme {
  static ThemeData light() {
    final scheme = ColorScheme.fromSeed(
      seedColor: MphColors.navy,
      brightness: Brightness.light,
    ).copyWith(
      primary: MphColors.navy,
      onPrimary: Colors.white,
      secondary: MphColors.green,
      onSecondary: Colors.white,
      tertiary: MphColors.red,
      onTertiary: Colors.white,
      surface: MphColors.surface,
      onSurface: MphColors.ink,
      error: MphColors.red,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: MphColors.background,
      appBarTheme: const AppBarTheme(
        backgroundColor: MphColors.navy,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: MphColors.green,
          foregroundColor: Colors.white,
          minimumSize: const Size.fromHeight(52),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          textStyle: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
        ),
      ),
      chipTheme: ChipThemeData(
        selectedColor: MphColors.navy,
        labelStyle: const TextStyle(fontWeight: FontWeight.w600),
        secondaryLabelStyle: const TextStyle(color: Colors.white),
        checkmarkColor: Colors.white,
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: Colors.white,
        indicatorColor: const Color(0x22073464),
        labelTextStyle: WidgetStateProperty.all(
          const TextStyle(fontWeight: FontWeight.w600, fontSize: 12),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        isDense: true,
      ),
    );
  }
}

/// Standard rounded white card decoration used across screens.
BoxDecoration mphCardDecoration() => BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: const Color(0xFFDDE5F0)),
    );
