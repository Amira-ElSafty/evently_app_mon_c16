import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_styles.dart';

class AppTheme {
  static final ThemeData lightTheme = ThemeData(
    primaryColor: AppColors.primaryLight,
      scaffoldBackgroundColor: AppColors.whiteBgColor,
      textTheme: TextTheme(headlineLarge: AppStyles.bold20Black));

  static final ThemeData darkTheme = ThemeData(
    primaryColor: AppColors.primaryDark,
    scaffoldBackgroundColor: AppColors.primaryDark,
    textTheme: TextTheme(headlineLarge: AppStyles.bold20White),
  );
}
