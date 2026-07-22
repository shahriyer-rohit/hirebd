import 'package:flutter/material.dart';

class AppColors {
  static const primary = Color(0xFF1556C4);
  static const accent = Color(0xFFFFB300);
  static const background = Color(0xFFF4F7FB);
  static const surface = Colors.white;
  static const success = Color(0xFF2E7D32);
  static const danger = Color(0xFFC62828);
}

class AppSpacing {
  static const xs = 4.0;
  static const sm = 8.0;
  static const md = 16.0;
  static const lg = 24.0;
}

class AppTheme {
  static final TextTheme textTheme = Typography.material2018().black.apply(
    bodyColor: Colors.black87,
    displayColor: Colors.black87,
  );

  static final ThemeData lightTheme = ThemeData(
    colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
    primaryColor: AppColors.primary,
    scaffoldBackgroundColor: AppColors.background,
    cardColor: AppColors.surface,
    textTheme: textTheme,
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      filled: true,
      fillColor: const Color(0xFFF7F9FC),
    ),
    visualDensity: VisualDensity.adaptivePlatformDensity,
  );
}

