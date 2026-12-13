import 'package:flutter/material.dart';

/// Palette of the MEDYLA application: sage green (#8FBC8F) and white.
const Color kSageGreen = Color(0xFF8FBC8F);
const Color kSageGreenLight = Color(0xFFE8F5E9);
const Color kSageGreenDark = Color(0xFF6B9E6B);
const Color kWhite = Colors.white;
const Color kInk = Color(0xFF1A1F1A);

class AppTheme {
  const AppTheme._();

  static ThemeData get lightTheme => _buildTheme(Brightness.light);

  static ThemeData get darkTheme => _buildTheme(Brightness.dark);

  static ThemeData _buildTheme(Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    final colorScheme = ColorScheme.fromSeed(
      seedColor: kSageGreen,
      brightness: brightness,
    );
    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: isDark ? const Color(0xFF121510) : kWhite,
      appBarTheme: AppBarTheme(
        backgroundColor: isDark ? const Color(0xFF1A1F1A) : kSageGreenLight,
        foregroundColor: isDark ? kWhite : kInk,
      ),
      cardTheme: CardThemeData(
        elevation: isDark ? 0 : 1,
        color: isDark ? const Color(0xFF1A1F1A) : kSageGreenLight,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: kSageGreen,
          foregroundColor: kInk,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: kSageGreen,
          foregroundColor: kInk,
        ),
      ),
    );
  }
}
