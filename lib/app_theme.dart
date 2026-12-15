
import 'package:flutter/material.dart';

ThemeData buildAppTheme(Brightness brightness) {
  final isLight = brightness == Brightness.light;

  final colorScheme = ColorScheme.fromSeed(
    seedColor: const Color(0xFF247BC1),
    brightness: brightness,
  );

  return ThemeData(
    useMaterial3: true,
    brightness: brightness,
    colorScheme: colorScheme,

    scaffoldBackgroundColor: isLight
        ? const Color(0xFFEFF7FF)
        : const Color(0xFF101820),

    appBarTheme: AppBarTheme(
      centerTitle: false,
      elevation: 0,
      backgroundColor: isLight
          ? const Color(0xFFEFF7FF)
          : const Color(0xFF101820),
      foregroundColor: colorScheme.onSurface,
    ),

    cardTheme: CardThemeData(
      elevation: isLight ? 2 : 0,
      color: isLight
          ? Colors.white
          : const Color(0xFF1E2935),
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
    ),

    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: isLight
          ? Colors.white
          : const Color(0xFF1E2935),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(
          color: colorScheme.outline.withValues(alpha: 0.4),
        ),
      ),
    ),

    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: colorScheme.surface,
      selectedItemColor: colorScheme.primary,
      unselectedItemColor: colorScheme.onSurfaceVariant,
      type: BottomNavigationBarType.fixed,
    ),

    dividerTheme: DividerThemeData(
      color: colorScheme.outline.withValues(alpha: 0.2),
    ),
  );
}
