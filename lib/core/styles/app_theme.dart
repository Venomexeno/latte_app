import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:latte_shop_app/core/styles/app_colors.dart';

abstract final class AppTheme {
  static ThemeData light() {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: AppColors.espresso,
      brightness: Brightness.light,
      primary: AppColors.espresso,
      onPrimary: AppColors.foam,
      secondary: AppColors.caramel,
      onSecondary: AppColors.espresso,
      tertiary: AppColors.mocha,
      surface: AppColors.scaffold,
      onSurface: AppColors.title,
      surfaceContainerHighest: AppColors.latte,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.scaffold,
      splashColor: AppColors.caramel.withValues(alpha: 0.18),
      highlightColor: AppColors.latte.withValues(alpha: 0.35),
      textTheme: GoogleFonts.latoTextTheme().apply(
        bodyColor: AppColors.title,
        displayColor: AppColors.title,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: AppColors.transparent,
        foregroundColor: AppColors.title,
        iconTheme: IconThemeData(color: AppColors.title, size: 22),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.espresso,
          foregroundColor: AppColors.foam,
          disabledBackgroundColor: AppColors.roast.withValues(alpha: 0.4),
          minimumSize: const Size.fromHeight(56),
          padding: const EdgeInsets.symmetric(horizontal: 24),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          textStyle: GoogleFonts.lato(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.2,
          ),
        ),
      ),
    );
  }
}
