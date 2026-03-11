import 'package:flutter/material.dart';

import '../constants/app_colors.dart';

class AppBarThemes {
  AppBarThemes._();

  static const AppBarTheme lightAppBarTheme = AppBarTheme(
    elevation: 0,
    scrolledUnderElevation: 0,
    surfaceTintColor: AppColors.transparent,
    backgroundColor: AppColors.greenBackground,
    centerTitle: false,

    titleTextStyle: TextStyle(
      fontFamily: 'Manrope',
      fontWeight: FontWeight.bold,
      fontSize: 20,
      color: AppColors.greenText,
    ),
  );

  static const AppBarTheme darkAppBarTheme = AppBarTheme(
    elevation: 0,
    scrolledUnderElevation: 0,
    surfaceTintColor: DarkAppColors.transparent,
    backgroundColor: DarkAppColors.greenBackground,
    centerTitle: false,
    titleTextStyle: TextStyle(
      fontFamily: 'Manrope',
      fontWeight: FontWeight.bold,
      fontSize: 20,
      color: DarkAppColors.greenText,
    ),
  );
}
