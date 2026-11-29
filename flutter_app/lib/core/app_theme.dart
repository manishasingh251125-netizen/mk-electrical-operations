import 'package:flutter/material.dart';

class AppTheme {
  static const navy = Color(0xFF123B67);
  static const gold = Color(0xFFF2B544);
  static ThemeData light() => ThemeData(
    colorScheme: ColorScheme.fromSeed(seedColor: navy, primary: navy, secondary: gold, surface: const Color(0xFFF7F9FC)),
    scaffoldBackgroundColor: const Color(0xFFF7F9FC),
    useMaterial3: true,
    appBarTheme: const AppBarTheme(backgroundColor: navy, foregroundColor: Colors.white),
    cardTheme: CardThemeData(elevation: 1, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
  );
}
