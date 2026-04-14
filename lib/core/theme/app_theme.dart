import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_dimens.dart';
import '../constants/app_text_styles.dart';

ThemeData _baseTheme(Brightness brightness) {
  final isDark = brightness == Brightness.dark;
  final background = isDark ? const Color(0xFF0B0F14) : AppColors.background;
  final surface = isDark ? const Color(0xFF12161C) : AppColors.surface;
  final textPrimary = isDark ? Colors.white : AppColors.textPrimary;
  final textSecondary = isDark ? Colors.white70 : AppColors.textSecondary;

  return ThemeData(
    brightness: brightness,
    scaffoldBackgroundColor: background,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      brightness: brightness,
      primary: AppColors.primary,
      secondary: AppColors.secondary,
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: surface,
      elevation: 0.5,
      surfaceTintColor: surface,
      titleTextStyle: AppTextStyles.h2.copyWith(color: textPrimary),
      iconTheme: IconThemeData(color: textPrimary),
    ),
    cardTheme: CardThemeData(
      color: surface,
      elevation: 0.5,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimens.cardRadius),
        side: BorderSide(color: AppColors.border),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: isDark ? const Color(0xFF0F1319) : Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: AppColors.border),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: AppColors.border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      hintStyle: AppTextStyles.body.copyWith(color: textSecondary),
      labelStyle: AppTextStyles.body.copyWith(color: textSecondary),
    ),
    textTheme: TextTheme(
      bodyMedium: AppTextStyles.body.copyWith(color: textPrimary),
    ),
    useMaterial3: true,
  );
}

class AppTheme {
  static ThemeData light() => _baseTheme(Brightness.light);
  static ThemeData dark() => _baseTheme(Brightness.dark);
}
