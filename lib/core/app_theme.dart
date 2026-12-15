import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData get industrialTheme {
    const surfaceDark = Color(0xFF14171A);
    const panelDark = Color(0xFF1E2328);
    const amberAccent = Color(0xFFF59E0B);

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: surfaceDark,
      colorScheme: const ColorScheme.dark(
        primary: amberAccent,
        surface: panelDark,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: panelDark,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      cardTheme: CardThemeData(
        color: panelDark,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(4),
          side: const BorderSide(color: Color(0xFF333A42)),
        ),
      ),
    );
  }
}