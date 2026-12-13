import 'package:flutter/material.dart';

ThemeData lightMode = ThemeData(
  colorScheme: ColorScheme.light(
    surface: Color(0xFFF8FAFC),
    primary: Color(0xFF2563EB),
    secondary: Color(0xFF64748B),
    onSecondary: Colors.white,
    surfaceContainer: Color(0xFFF1F5F9),
    onSurface: Color(0xFF1E293B),
    outline: Color(0xFFCBD5E1),
    inversePrimary: Color(0xFF93C5FD),
    error: Color(0xFFDC2626),
  ),
  scaffoldBackgroundColor: const Color(0xFFF8FAFC),

  appBarTheme: const AppBarTheme(
    backgroundColor: Color(0xFFF8FAFC),
    foregroundColor: Color(0xFF1E293B),
    elevation: 0,
    centerTitle: true,
  ),

  cardTheme: CardThemeData(
    color: Colors.white,
    elevation: 1,
    margin: const EdgeInsets.all(8),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
  ),

  dividerColor: const Color(0xFFE2E8F0),
);
