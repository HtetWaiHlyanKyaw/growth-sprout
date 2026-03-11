import 'package:flutter/material.dart';
import 'package:growth_sprout_e_learning_app/core/constants/app_colors.dart';
import 'package:growth_sprout_e_learning_app/core/themes/app_bar_themes.dart';
import 'package:growth_sprout_e_learning_app/core/themes/app_text_themes.dart';

class AppThemes {
  AppThemes._();
  static final ColorScheme colorScheme = ColorScheme.light(
    surface: AppColors.greenBackground,

    primary: AppColors.greenText,
    secondary: Colors.grey.shade600,
    tertiary: Colors.grey.shade200,
    inversePrimary: Colors.grey.shade900,
    inverseSurface: AppColors.greenDarkText,
    error: AppColors.red,
    errorContainer: AppColors.redBackground,
  );

  static final ThemeData lightTheme = ThemeData(
    colorScheme: colorScheme,
    scaffoldBackgroundColor: AppColors.greenBackground,
    textTheme: AppTextThemes.appTextTheme(colorScheme),
    // useMaterial3: true,
    // scaffoldBackgroundColor: AppColors.greenBackground,
    appBarTheme: AppBarThemes.lightAppBarTheme,
    fontFamily: 'Noto-Sans',
    dividerColor: Colors.transparent,

    // drawerTheme: DrawerThemeData(
    //     backgroundColor: AppColors.greenBackground.withOpacity(0.2))
  );

  static final ThemeData darkTheme = ThemeData(
    colorScheme: darkColorScheme,
    textTheme: AppTextThemes.appTextTheme(darkColorScheme),

    appBarTheme: AppBarThemes.darkAppBarTheme,
    scaffoldBackgroundColor: DarkAppColors.greenBackground,
    fontFamily: 'Noto-Sans',
    dividerColor: Colors.transparent,
  );

  static final ColorScheme darkColorScheme = ColorScheme.dark(
    primary: DarkAppColors.greenText,
    // primary: Colors.purple,
    surface: DarkAppColors.greenBackground,
    secondary: Colors.grey.shade700,
    tertiary: Colors.grey.shade900,
    inversePrimary: Colors.grey.shade300,
    inverseSurface: AppColors.greenBackground,
    error: DarkAppColors.red,
    errorContainer: DarkAppColors.redBackground,
  );
}
