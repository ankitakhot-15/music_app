import 'package:flutter/material.dart';
import 'package:music_library_app/constants/app_colors.dart';

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      primaryColor: AppColors.primary,
      scaffoldBackgroundColor: Colors.white,
      fontFamily: 'Roboto',
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.primary,
        elevation: 0,
        titleTextStyle: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: AppColors.whitecolor,
        ),
        iconTheme: IconThemeData(color: AppColors.whitecolor),
      ),
      textTheme: const TextTheme(
        bodyLarge: TextStyle(color: AppColors.blackColor),
        bodyMedium: TextStyle(color: AppColors.blackColor87),
      ),
      colorScheme: ColorScheme.fromSwatch().copyWith(
        secondary: AppColors.secondary,
      ),
    );
  }
}
