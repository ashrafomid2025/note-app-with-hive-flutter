import 'package:flutter/material.dart';

ThemeData darkMode = ThemeData(
  useMaterial3: true,
  brightness: Brightness.dark,

  colorScheme: const ColorScheme.dark(
    surface: Color(0xFF0F172A),

    primary: Color(0xFF60A5FA),

    onPrimary: Color(0xFF0F172A),

    secondary: Color(0xFF94A3B8),

    onSecondary: Color(0xFF0F172A),

    surfaceContainer: Color(0xFF1E293B),

    onSurface: Color(0xFFE2E8F0),

    outline: Color(0xFF475569),

    inversePrimary: Color(0xFF2563EB),

    error: Color(0xFFF87171),
  ),

  scaffoldBackgroundColor: const Color(0xFF0F172A),

  appBarTheme: const AppBarTheme(
    backgroundColor: Color(0xFF0F172A),
    foregroundColor: Color(0xFFE2E8F0),
    elevation: 0,
    centerTitle: true,
  ),

  cardTheme: CardThemeData(
    color: const Color(0xFF1E293B),
    elevation: 1,
    margin: const EdgeInsets.all(8),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
  ),

  dividerColor: const Color(0xFF334155),
);
