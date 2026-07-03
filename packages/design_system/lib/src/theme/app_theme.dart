import 'package:flutter/material.dart';

import '../tokens/app_colors.dart';
import '../tokens/app_radius.dart';
import '../tokens/app_text_styles.dart';

/// Builds the MoneyWise [ThemeData]. Material 3, light only for MVP.
abstract final class AppTheme {
  static ThemeData light() {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: AppColors.accent,
      brightness: Brightness.light,
      surface: AppColors.surface,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.bg,
      cardTheme: const CardThemeData(
        color: AppColors.surface,
        shape: RoundedRectangleBorder(borderRadius: AppRadius.card),
        elevation: 0,
        margin: EdgeInsets.zero,
      ),
      textTheme: _textTheme(),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: AppColors.surface,
        indicatorColor: AppColors.accent.withValues(alpha: 0.12),
      ),
      inputDecorationTheme: const InputDecorationTheme(
        filled: true,
        fillColor: AppColors.surface2,
        border: OutlineInputBorder(
          borderRadius: AppRadius.card,
          borderSide: BorderSide.none,
        ),
        contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      ),
    );
  }

  /// Dark mode is a backlog item — returns [light] for now.
  static ThemeData dark() => light();

  static TextTheme _textTheme() => const TextTheme(
        displayMedium: AppTextStyles.amountHero,
        titleLarge: AppTextStyles.monthLabel,
        titleMedium: AppTextStyles.sectionTitle,
        bodyMedium: AppTextStyles.expenseDesc,
        bodySmall: AppTextStyles.expenseMeta,
        labelSmall: AppTextStyles.tabLabel,
      );
}
