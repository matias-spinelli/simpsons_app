import 'package:flutter/material.dart';

class AppColors {
  static const yellow = Color(0xFFFFEB3B);
  static const blue = Color(0xFF2196F3);
  static const red = Color(0xFFF44336);
  static const white = Color(0xFFFFFFFF);
  static const black = Color(0xFF000000);
  static const lightYellow = Color(0xFFFFF9C4);
}

class AppSpaces {
  static const small = EdgeInsets.all(8);
  static const medium = EdgeInsets.all(16);
  static const large = EdgeInsets.all(24);
}

class AppRadius {
  static const small = BorderRadius.all(Radius.circular(8));
  static const medium = BorderRadius.all(Radius.circular(16));
  static const large = BorderRadius.all(Radius.circular(32));
}

class AppShadows {
  static const normal = [
    BoxShadow(
      color: Colors.black12,
      blurRadius: 8,
      offset: Offset(0, 4),
    ),
  ];
}

class AppTextStyles {
  static const title = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.bold,
    color: AppColors.blue,
  );

  static const subtitle = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: AppColors.black,
  );
}

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    primaryColor: AppColors.blue,
    scaffoldBackgroundColor: AppColors.white,
    colorScheme: const ColorScheme.light(
      primary: AppColors.blue,
      secondary: AppColors.yellow,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.blue,
      foregroundColor: AppColors.white,
      elevation: 4,
      titleTextStyle: TextStyle(
        fontFamily: 'Arial',
        fontWeight: FontWeight.bold,
        fontSize: 22,
        color: AppColors.white,
      ),
    ),
    textTheme: const TextTheme(
      bodyLarge: TextStyle(fontSize: 18, color: AppColors.black),
      bodyMedium: TextStyle(fontSize: 16, color: AppColors.black),
      titleLarge: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: AppColors.blue,
      ),
    ),
    cardTheme: const CardThemeData(
      color: AppColors.lightYellow,
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(16)),
      ),
    ),
  );
}
