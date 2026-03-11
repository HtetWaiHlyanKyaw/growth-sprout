import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // generic
  static const Color black = Colors.black;
  static const Color white = Colors.white;
  static final Color greyLight = Colors.grey.shade700;
  static final Color greyDark = Colors.grey.shade900;
  static const Color transparent = Colors.transparent;

  // green
  static const Color greenBackground = Color(0xFFF0F5F5);
  static const Color greenDarkBackground = Color(0xFF030F0F);
  // static const Color greenDarkText = Color(0xFF030F0F);
  static const Color greenText = Color(0xFF2bba5a);
  // static const Color greenText = Color(0xFF0b9a3a);
  static const Color greenDarkText = Color(0xFF083D08);

  // purple
  static const Color purpleAccent = Color(0xFFA877F6);
  static const Color red = Colors.red;
  static final Color redBackground = Colors.red.withAlpha((0.2 * 255).toInt());
}

class DarkAppColors {
  DarkAppColors._();

  // generic
  static const Color black = Colors.black;
  static const Color white = Colors.white;
  static const Color transparent = Colors.transparent;

  // green
  static const Color greenBackground = Color(0xFF030F0F);
  static const Color greenText = Color(0xFF2bba5a);

  static const Color greenDarkText = Color(0xFF083D08);

  // static const Color greenText = Color(0xFF25D366);
  // 2CC295
  // purple
  static const Color purpleAccent = Color(0xFF7E57C2);
  static const Color red = Colors.red;
  static final Color redBackground = Colors.red.withAlpha((0.2 * 255).toInt());
}
