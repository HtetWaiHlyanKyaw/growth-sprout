import 'package:flutter/material.dart';
import 'package:growth_sprout_e_learning_app/core/constants/app_font_sizes.dart';

class AppTextThemes {
  AppTextThemes._();

  static TextTheme appTextTheme(ColorScheme colorScheme) {
    return TextTheme(
      displayLarge: TextStyle(
        fontSize: AppFontSizes.display,
        fontWeight: FontWeight.bold,
        color: colorScheme.inversePrimary,
        fontFamily: 'Manrope',
      ),
      headlineLarge: TextStyle(
        fontSize: AppFontSizes.headline,
        fontWeight: FontWeight.w800,
        color: colorScheme.primary,
        fontFamily: 'Manrope',
      ),
      headlineMedium: TextStyle(
        fontSize: AppFontSizes.x2Large,
        fontWeight: FontWeight.w800,
        color: colorScheme.primary,
        fontFamily: 'Manrope',
      ),
      headlineSmall: TextStyle(
        fontSize: AppFontSizes.extraLarge,
        fontWeight: FontWeight.w800,
        color: colorScheme.primary,
        fontFamily: 'Manrope',
      ),

      titleLarge: TextStyle(
        fontSize: AppFontSizes.titleLarge,
        fontWeight: FontWeight.w600,
        color: colorScheme.inversePrimary,
        fontFamily: 'Manrope',
      ),
      titleMedium: TextStyle(
        fontSize: AppFontSizes.titleMedium,
        fontWeight: FontWeight.w600,
        color: colorScheme.inversePrimary,
        fontFamily: 'Manrope',
      ),
      titleSmall: TextStyle(
        fontSize: AppFontSizes.titleSmall,
        fontWeight: FontWeight.w600,
        color: colorScheme.inversePrimary,
        fontFamily: 'Manrope',
      ),

      // body
      bodyLarge: TextStyle(
        fontSize: AppFontSizes.bodyLarge,
        color: colorScheme.inversePrimary,
      ),
      bodyMedium: TextStyle(
        fontSize: AppFontSizes.bodyMedium,
        color: colorScheme.inversePrimary,
      ),
      bodySmall: TextStyle(
        fontSize: AppFontSizes.bodySmall,
        color: colorScheme.inversePrimary,
      ),
      labelLarge: TextStyle(
        fontSize: AppFontSizes.regular,
        color: colorScheme.secondary,
      ),
      labelMedium: TextStyle(
        fontSize: AppFontSizes.small,
        color: colorScheme.secondary,
      ),
      labelSmall: TextStyle(
        fontSize: AppFontSizes.extraSmall,
        color: colorScheme.secondary,
      ),
    );
  }
}
