import 'package:flutter/material.dart';

// ===========================================
// Ecommerce App Color Theme
// Ek hi jagah colors define kiye gaye hain
// taake poori app mein same theme use ho
// ===========================================

class AppColors {
  AppColors._(); // private constructor - sirf static use hoga

  static const Color primary = Color(0xFFFF6B35);     // Orange - buttons, CTA
  static const Color dark = Color(0xFF1A1B41);        // Navy - text, headings
  static const Color accent = Color(0xFFFFD23F);      // Yellow - badges, ratings
  static const Color success = Color(0xFF06D6A0);     // Green - in stock, success
  static const Color background = Color(0xFFF7F7FB);  // Off-white - scaffold bg
  static const Color error = Color(0xFFEF476F);       // Pink/Red - errors, sale
  static const Color white = Color(0xFFFFFFFF);
  static const Color grey = Color(0xFF9A9AA8);         // secondary text
}

class AppTheme {
  AppTheme._();

  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: AppColors.background,

    colorScheme: ColorScheme.light(
      primary: AppColors.primary,
      secondary: AppColors.accent,
      error: AppColors.error,
      surface: AppColors.white,
    ),

    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.primary,
      foregroundColor: AppColors.white,
      elevation: 0,
      centerTitle: true,
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    ),

    textTheme: const TextTheme(
      headlineLarge: TextStyle(
        color: AppColors.dark,
        fontWeight: FontWeight.bold,
      ),
      bodyMedium: TextStyle(
        color: AppColors.dark,
      ),
    ),

    fontFamily: 'Roboto',
  );
}