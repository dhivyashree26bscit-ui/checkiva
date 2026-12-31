import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'app_typography.dart';

class AppTheme {
  AppTheme._();

  static ThemeData get lightTheme {
    const colorScheme = ColorScheme.light(
      primary: AppColors.peacockTeal,
      onPrimary: Colors.white,
      primaryContainer: Color(0xFFCCFBF1),
      onPrimaryContainer: AppColors.peacockTealDark,
      secondary: AppColors.saffronGold,
      onSecondary: Colors.white,
      secondaryContainer: AppColors.saffronGoldSoft,
      onSecondaryContainer: Color(0xFF78350F),
      tertiary: AppColors.royalIndigo,
      onTertiary: Colors.white,
      surface: AppColors.ivoryBackground,
      onSurface: AppColors.slateInk,
      surfaceContainerHighest: AppColors.sandstoneSurface,
      outline: AppColors.lightBorder,
      error: AppColors.kumkumError,
      onError: Colors.white,
    );

    final textTheme = AppTypography.buildTextTheme(
      AppColors.slateInk,
      AppColors.mutedInk,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.ivoryBackground,
      textTheme: textTheme,
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.royalIndigo,
        foregroundColor: AppColors.ivoryInk,
        centerTitle: false,
        elevation: 0,
      ),
      cardTheme: CardThemeData(
        color: Colors.white,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: AppColors.lightBorder),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.peacockTeal,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: AppColors.saffronGold,
        foregroundColor: Colors.white,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.sandstoneSurface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.lightBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.peacockTeal, width: 1.5),
        ),
      ),
    );
  }

  static ThemeData get darkTheme {
    const colorScheme = ColorScheme.dark(
      primary: AppColors.peacockTealLight,
      onPrimary: AppColors.nightBackground,
      primaryContainer: AppColors.peacockTealDark,
      onPrimaryContainer: Color(0xFFCCFBF1),
      secondary: AppColors.saffronGoldLight,
      onSecondary: AppColors.nightBackground,
      secondaryContainer: Color(0xFF451A03),
      onSecondaryContainer: AppColors.saffronGoldSoft,
      tertiary: AppColors.royalIndigoSoft,
      onTertiary: AppColors.ivoryInk,
      surface: AppColors.nightBackground,
      onSurface: AppColors.ivoryInk,
      surfaceContainerHighest: AppColors.nightSurface,
      outline: AppColors.nightBorder,
      error: Color(0xFFF87171),
      onError: AppColors.nightBackground,
    );

    final textTheme = AppTypography.buildTextTheme(
      AppColors.ivoryInk,
      const Color(0xFF9CA3AF),
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.nightBackground,
      textTheme: textTheme,
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.nightSurface,
        foregroundColor: AppColors.ivoryInk,
        centerTitle: false,
        elevation: 0,
      ),
      cardTheme: CardThemeData(
        color: AppColors.nightCard,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: AppColors.nightBorder),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.peacockTealLight,
          foregroundColor: AppColors.nightBackground,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: AppColors.saffronGoldLight,
        foregroundColor: AppColors.nightBackground,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.nightSurface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.nightBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide:
              const BorderSide(color: AppColors.peacockTealLight, width: 1.5),
        ),
      ),
    );
  }
}
