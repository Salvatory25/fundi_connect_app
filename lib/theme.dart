// lib/theme.dart
import 'package:flutter/material.dart';

// Primary Brand Colors
const Color primaryBlue = Color(0xFF007bff); // A strong tech blue
const Color secondaryGreen = Color(0xFF28a745); // A supporting tech green
const Color textColor = Color(0xFF333333);
const Color backgroundLight = Color(0xFFF8F9FA);

ThemeData appTheme() {
  return ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: primaryBlue,
      primary: primaryBlue,
      secondary: secondaryGreen,
      onPrimary: Colors.white,
      onSecondary: Colors.white,
      background: backgroundLight,
      surface: Colors.white,
    ),
    useMaterial3: true,
    fontFamily: 'Roboto', // Example font
    appBarTheme: const AppBarTheme(
      backgroundColor: primaryBlue,
      foregroundColor: Colors.white,
      elevation: 0,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        foregroundColor: Colors.white,
        backgroundColor: primaryBlue,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    ),
    // Other custom theme settings for card, input decoration etc.
    cardTheme: CardTheme(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
    ),
    inputDecorationTheme: InputDecorationTheme(
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: Colors.grey),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: primaryBlue, width: 2),
      ),
      filled: true,
      fillColor: Colors.white,
    ),
  );
}