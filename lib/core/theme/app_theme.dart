import 'package:flutter/material.dart';
import 'package:medyla/core/constants/colors.dart';

/// MEDYLA — Thème Material 3 (clair & sombre) aligné sur la capture.
/// Couleurs : vert sauge #8FBC8F / blanc ; coins arrondis 12/16/24 ; ombres douces ; jamais d’emoji dans l’UI.

/// Rayons d’angle (capture : cartes très arrondies)
const double kRadiusSmall = 8;
const double kRadiusMedium = 12;
const double kRadiusLarge = 16;
const double kRadiusXLarge = 24;

/// Ombres douces (capture : cartes flottantes, pas de bordure dure)
const List<BoxShadow> kShadowCardLight = [
  BoxShadow(color: kShadowLight, blurRadius: 12, offset: Offset(0, 4)),
];
const List<BoxShadow> kShadowCardMedium = [
  BoxShadow(color: kShadowMedium, blurRadius: 16, offset: Offset(0, 6)),
];
const List<BoxShadow> kShadowCardDark = [
  BoxShadow(color: kShadowDark, blurRadius: 20, offset: Offset(0, 8)),
];

/// Décoration de carte réutilisable (arrondie, ombre douce, fond blanc)
BoxDecoration kCardDecoration({
  Color color = kSurface,
  List<BoxShadow>? shadow,
  BoxBorder? border,
  double radius = kRadiusLarge,
}) {
  return BoxDecoration(
    color: color,
    borderRadius: BorderRadius.circular(radius),
    border: border,
    boxShadow: shadow ?? kShadowCardLight,
  );
}

class AppTheme {
  const AppTheme._();

  static ThemeData get lightTheme => _buildTheme(Brightness.light);
  static ThemeData get darkTheme => _buildTheme(Brightness.dark);

  static ThemeData _buildTheme(Brightness brightness) {
    final isDark = brightness == Brightness.dark;

    final colorScheme =
        ColorScheme.fromSeed(
          seedColor: kSagePrimary,
          brightness: brightness,
        ).copyWith(
          primary: kSagePrimary,
          onPrimary: kTextOnPrimary,
          primaryContainer: kSagePrimaryContainer,
          onPrimaryContainer: kTextPrimary,
          secondary: isDark ? kSagePrimaryDark : kSagePrimary,
          onSecondary: kTextOnPrimary,
          surface: isDark ? const Color(0xFF1A1F1A) : kSurface,
          surfaceContainerLowest: isDark
              ? const Color(0xFF151815)
              : kSurfaceVariant,
          onSurface: isDark ? kSurface : kOnSurface,
          onSurfaceVariant: isDark ? kOnSurfaceVariant : kOnSurfaceVariant,
          error: isDark ? kDoseMissed : const Color(0xFFC62828),
          onError: kSurface,
        );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: isDark ? const Color(0xFF121510) : kSurfaceCream,
      visualDensity: VisualDensity.standard,

      // Typographie système (SF Pro / Roboto) — taille/bold selon capture
      textTheme: const TextTheme(
        displayLarge: TextStyle(
          fontSize: 32,
          fontWeight: FontWeight.bold,
          height: 1.2,
        ),
        displayMedium: TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.bold,
          height: 1.2,
        ),
        headlineLarge: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          height: 1.3,
        ),
        headlineMedium: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          height: 1.3,
        ),
        titleLarge: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          height: 1.4,
        ),
        titleMedium: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          height: 1.4,
        ),
        bodyLarge: TextStyle(fontSize: 16, height: 1.5),
        bodyMedium: TextStyle(fontSize: 14, height: 1.5),
        bodySmall: TextStyle(fontSize: 12, height: 1.4),
        labelLarge: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          height: 1.4,
        ),
        labelMedium: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          height: 1.3,
        ),
        labelSmall: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w500,
          height: 1.2,
        ),
      ),

      appBarTheme: AppBarTheme(
        backgroundColor: isDark ? const Color(0xFF1A1F1A) : kSurface,
        foregroundColor: isDark ? kSurface : kTextPrimary,
        elevation: 0,
        scrolledUnderElevation: 0,
        titleTextStyle: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: isDark ? kSurface : kTextPrimary,
        ),
      ),

      cardTheme: CardThemeData(
        elevation: 0,
        color: isDark ? const Color(0xFF232823) : kSurface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(kRadiusLarge),
        ),
        margin: EdgeInsets.zero,
      ),

      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: kSagePrimary,
          foregroundColor: kTextOnPrimary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(kRadiusMedium),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: kSagePrimary,
          foregroundColor: kTextOnPrimary,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(kRadiusMedium),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: kTextPrimary,
          side: const BorderSide(color: kSagePrimary),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(kRadiusMedium),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: kSagePrimaryDark,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(kRadiusSmall),
          ),
        ),
      ),

      chipTheme: ChipThemeData(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(kRadiusMedium),
        ),
      ),

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: isDark ? const Color(0xFF232823) : kSurfaceVariant,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(kRadiusMedium),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(kRadiusMedium),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(kRadiusMedium),
          borderSide: const BorderSide(color: kSagePrimary, width: 1.5),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
      ),

      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: isDark ? const Color(0xFF1A1F1A) : kSurface,
        indicatorColor: kSagePrimaryLight,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: kTextPrimary,
            );
          }
          return const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: kTextSecondary,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const IconThemeData(color: kTextPrimary, size: 24);
          }
          return const IconThemeData(color: kTextSecondary, size: 24);
        }),
      ),

      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: kSagePrimary,
        foregroundColor: kSurface,
        shape: CircleBorder(),
      ),

      bottomSheetTheme: const BottomSheetThemeData(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(kRadiusLarge),
          ),
        ),
      ),

      dialogTheme: DialogThemeData(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(kRadiusLarge),
        ),
      ),
    );
  }
}
