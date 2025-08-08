import 'package:flutter/material.dart';

class AppColors {
  // Clean Monochrome theme
  static const Color background = Color(0xFFFFFFFF);      // Pure white
  static const Color surface = Color(0xFFF8F9FA);         // Very light gray
  static const Color surfaceVariant = Color(0xFFE9ECEF);  // Light gray
  static const Color primary = Color(0xFF212529);         // Dark charcoal (main accent)
  static const Color primaryVariant = Color(0xFF495057);  // Medium dark gray
  static const Color secondary = Color(0xFF6C757D);       // Medium gray
  static const Color accent = Color(0xFF868E96);          // Light medium gray
  static const Color error = Color(0xFFDC3545);           // Clean red
  static const Color success = Color(0xFF198754);         // Clean green
  static const Color warning = Color(0xFFFFC107);         // Clean yellow
  
  // Text colors
  static const Color textPrimary = Color(0xFF212529);     // Dark charcoal
  static const Color textSecondary = Color(0xFF6C757D);   // Medium gray
  static const Color textDisabled = Color(0xFFADB5BD);    // Light gray
  static const Color textOnPrimary = Color(0xFFFFFFFF);   // White on dark
}

class AppTheme {
  static ThemeData get cleanMonochrome => ThemeData(
    brightness: Brightness.light,
    scaffoldBackgroundColor: AppColors.background,
    
    // Color scheme
    colorScheme: const ColorScheme.light(
      brightness: Brightness.light,
      primary: AppColors.primary,
      onPrimary: Colors.white,
      secondary: AppColors.secondary,
      onSecondary: Colors.white,
      error: AppColors.error,
      onError: Colors.white,
      surface: AppColors.surface,
      onSurface: AppColors.textPrimary,
    ),
    
    // App bar theme
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.surface,
      foregroundColor: AppColors.textPrimary,
      elevation: 2,
      centerTitle: true,
      shadowColor: Colors.black12,
      titleTextStyle: TextStyle(
        color: AppColors.textPrimary,
        fontSize: 24,
        fontWeight: FontWeight.bold,
      ),
    ),
    
    // Elevated button theme
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.textOnPrimary,
        elevation: 3,
        shadowColor: Colors.black26,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        textStyle: const TextStyle(
          fontWeight: FontWeight.bold,
        ),
      ),
    ),
    
    // Card theme
    cardTheme: CardThemeData(
      color: AppColors.surface,
      elevation: 3,
      shadowColor: Colors.black12,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
    ),
    
    // Input decoration theme
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.surfaceVariant,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.textSecondary),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.textSecondary),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.primary, width: 2),
      ),
    ),
    
    // Icon theme
    iconTheme: const IconThemeData(
      color: AppColors.textPrimary,
    ),
    
    // Text theme
    textTheme: const TextTheme(
      displayLarge: TextStyle(color: AppColors.textPrimary),
      displayMedium: TextStyle(color: AppColors.textPrimary),
      displaySmall: TextStyle(color: AppColors.textPrimary),
      headlineLarge: TextStyle(color: AppColors.textPrimary),
      headlineMedium: TextStyle(color: AppColors.textPrimary),
      headlineSmall: TextStyle(color: AppColors.textPrimary),
      titleLarge: TextStyle(color: AppColors.textPrimary),
      titleMedium: TextStyle(color: AppColors.textPrimary),
      titleSmall: TextStyle(color: AppColors.textPrimary),
      bodyLarge: TextStyle(color: AppColors.textPrimary),
      bodyMedium: TextStyle(color: AppColors.textPrimary),
      bodySmall: TextStyle(color: AppColors.textSecondary),
      labelLarge: TextStyle(color: AppColors.textPrimary),
      labelMedium: TextStyle(color: AppColors.textSecondary),
      labelSmall: TextStyle(color: AppColors.textSecondary),
    ),
  );
}
