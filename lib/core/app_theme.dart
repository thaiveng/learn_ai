import 'package:flutter/material.dart';

class AppTheme {
  static const _primary = Color(0xFF0E1D44);
  static const _accent = Color(0xFF6C63FF);
  static const _surface = Color(0xFF0F1B36);
  static const _background = Color(0xFFF7F8FF);

  static final light = ThemeData(
    brightness: Brightness.light,
    primaryColor: _primary,
    scaffoldBackgroundColor: _background,
    appBarTheme: const AppBarTheme(
      backgroundColor: _primary,
      foregroundColor: Colors.white,
      elevation: 0,
    ),
    colorScheme: ColorScheme.fromSeed(
      seedColor: _accent,
      primary: _primary,
      secondary: _accent,
      background: _background,
    ),
    cardTheme: CardThemeData(
      color: Colors.white,
      elevation: 6,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
    ),
    textTheme: const TextTheme(
      headlineLarge: TextStyle(fontSize: 46, fontWeight: FontWeight.bold, color: _primary),
      headlineMedium: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: _primary),
      titleLarge: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: _primary),
      bodyLarge: TextStyle(fontSize: 16, color: Colors.black87, height: 1.5),
    ),
  );
}
