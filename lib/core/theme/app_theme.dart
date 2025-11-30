import 'package:flutter/material.dart';
import '../constants/color_constants.dart';

class AppTheme {
  AppTheme._();

  // ===================== LIGHT THEME =====================
  static ThemeData get light => ThemeData(
        brightness: Brightness.light,
        primaryColor: AppColors.primaryBlue,
        scaffoldBackgroundColor: AppColors.background,
        appBarTheme: const AppBarTheme(
          elevation: 0,
          backgroundColor: AppColors.white,
          foregroundColor: AppColors.textPrimary,
          centerTitle: true,
        ),
        colorScheme: const ColorScheme(
          brightness: Brightness.light,
          primary: AppColors.primaryBlue,
          onPrimary: AppColors.white,
          secondary: AppColors.primaryBlueDark,
          onSecondary: AppColors.white,
          background: AppColors.background,
          onBackground: AppColors.textPrimary,
          surface: AppColors.white,
          onSurface: AppColors.textPrimary,
          error: AppColors.error,
          onError: AppColors.white,
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: AppColors.inputBackground,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          hintStyle: const TextStyle(color: AppColors.textHint),
          labelStyle: const TextStyle(color: AppColors.textPrimary),
        ),
        checkboxTheme: CheckboxThemeData(
          fillColor: MaterialStateProperty.all(AppColors.primaryBlue),
          checkColor: MaterialStateProperty.all(AppColors.white),
        ),
      );

  // ===================== DARK THEME =====================
  static ThemeData get dark => ThemeData(
        brightness: Brightness.dark,
        primaryColor: AppColors.primaryBlue,
        scaffoldBackgroundColor: AppColors.darkBackground,
        appBarTheme: const AppBarTheme(
          elevation: 0,
          backgroundColor: AppColors.darkBackground,
          foregroundColor: AppColors.white,
          centerTitle: true,
        ),
        colorScheme: const ColorScheme(
          brightness: Brightness.dark,
          primary: AppColors.primaryBlue,
          onPrimary: AppColors.white,
          secondary: AppColors.primaryBlueDark,
          onSecondary: AppColors.white,
          background: AppColors.darkBackground,
          onBackground: AppColors.white,
          surface: AppColors.darkSurface,
          onSurface: AppColors.white,
          error: AppColors.error,
          onError: AppColors.white,
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: AppColors.darkInputBackground,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          hintStyle: const TextStyle(color: AppColors.textHint),
          labelStyle: const TextStyle(color: AppColors.white),
        ),
        checkboxTheme: CheckboxThemeData(
          fillColor: MaterialStateProperty.all(AppColors.primaryBlue),
          checkColor: MaterialStateProperty.all(AppColors.white),
        ),
      );
}
