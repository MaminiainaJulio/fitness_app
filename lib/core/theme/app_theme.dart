import 'package:flutter/material.dart';
import 'theme_constants.dart';

class AppTheme {
  // Thème clair
  static ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    primaryColor: ThemeConstants.lightPrimary,
    scaffoldBackgroundColor: ThemeConstants.lightBackground,
      colorScheme: const ColorScheme.light(
      primary: ThemeConstants.lightPrimary,
      secondary: ThemeConstants.lightSecondary,
      error: ThemeConstants.lightError,
      surface: ThemeConstants.lightSurface,
    ),
    appBarTheme: const AppBarTheme(
      elevation: 0,
      centerTitle: true,
      backgroundColor: ThemeConstants.lightSurface,
      foregroundColor: ThemeConstants.lightText,
      titleTextStyle: TextStyle(
        color: ThemeConstants.lightText,
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
      iconTheme: IconThemeData(color: ThemeConstants.lightPrimary),
    ),
    cardTheme: CardThemeData(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      color: ThemeConstants.lightSurface,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: ThemeConstants.lightPrimary,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: ThemeConstants.lightPrimary,
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: ThemeConstants.lightSurface,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey.shade300),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: ThemeConstants.lightPrimary, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: ThemeConstants.lightError),
      ),
      labelStyle: const TextStyle(color: ThemeConstants.lightTextSecondary),
      hintStyle: TextStyle(color: Colors.grey.shade400),
    ),
    textTheme: const TextTheme(
      headlineLarge: TextStyle(
        fontSize: 32,
        fontWeight: FontWeight.bold,
        color: ThemeConstants.lightText,
      ),
      headlineMedium: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: ThemeConstants.lightText,
      ),
      titleLarge: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: ThemeConstants.lightText,
      ),
      bodyLarge: TextStyle(
        fontSize: 16,
        color: ThemeConstants.lightText,
      ),
      bodyMedium: TextStyle(
        fontSize: 14,
        color: ThemeConstants.lightTextSecondary,
      ),
    ),
    iconTheme: const IconThemeData(
      color: ThemeConstants.lightPrimary,
    ),
    dividerTheme: const DividerThemeData(
      color: Colors.grey,
      thickness: 0.5,
      space: 1,
    ),
  );
  
  // Thème sombre
  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    primaryColor: ThemeConstants.darkPrimary,
    scaffoldBackgroundColor: ThemeConstants.darkBackground,
    colorScheme: const ColorScheme.dark(
      primary: ThemeConstants.darkPrimary,
      secondary: ThemeConstants.darkSecondary,
      error: ThemeConstants.darkError,
      surface: ThemeConstants.darkSurface,
    ),
    appBarTheme: const AppBarTheme(
      elevation: 0,
      centerTitle: true,
      backgroundColor: ThemeConstants.darkSurface,
      foregroundColor: ThemeConstants.darkText,
      titleTextStyle: TextStyle(
        color: ThemeConstants.darkText,
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
      iconTheme: IconThemeData(color: ThemeConstants.darkPrimary),
    ),
    cardTheme: CardThemeData(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      color: ThemeConstants.darkSurface,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: ThemeConstants.darkPrimary,
        foregroundColor: Colors.black,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: ThemeConstants.darkPrimary,
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: ThemeConstants.darkSurface,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey.shade700),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: ThemeConstants.darkPrimary, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: ThemeConstants.darkError),
      ),
      labelStyle: const TextStyle(color: ThemeConstants.darkTextSecondary),
      hintStyle: TextStyle(color: Colors.grey.shade600),
    ),
    textTheme: const TextTheme(
      headlineLarge: TextStyle(
        fontSize: 32,
        fontWeight: FontWeight.bold,
        color: ThemeConstants.darkText,
      ),
      headlineMedium: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: ThemeConstants.darkText,
      ),
      titleLarge: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: ThemeConstants.darkText,
      ),
      bodyLarge: TextStyle(
        fontSize: 16,
        color: ThemeConstants.darkText,
      ),
      bodyMedium: TextStyle(
        fontSize: 14,
        color: ThemeConstants.darkTextSecondary,
      ),
    ),
    iconTheme: const IconThemeData(
      color: ThemeConstants.darkPrimary,
    ),
    dividerTheme: const DividerThemeData(
      color: Colors.grey,
      thickness: 0.5,
      space: 1,
    ),
  );
}