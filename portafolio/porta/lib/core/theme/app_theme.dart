import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTheme {
  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.background,
    colorScheme: ColorScheme.dark(
      primary: AppColors.primary,

      secondary: AppColors.secondary,
    ),
    textTheme: const TextTheme(bodyMedium: TextStyle(color: AppColors.text)),
  );
}

class carga {
  static const String imagePath = 'assets/images/carga.png';
}
