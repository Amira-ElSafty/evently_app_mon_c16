import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_styles.dart';

class AppTheme {
  static final ThemeData lightTheme = ThemeData(
    primaryColor: AppColors.primaryLight,
      scaffoldBackgroundColor: AppColors.whiteBgColor,
      appBarTheme: const AppBarTheme(
          iconTheme: IconThemeData(color: AppColors.primaryLight)),
      focusColor: AppColors.whiteColor,
      dividerColor: AppColors.whiteColor,
      indicatorColor: AppColors.greyColor,
      splashColor: AppColors.greyColor,
      cardColor: AppColors.blackColor,
      textTheme: TextTheme(
          headlineLarge: AppStyles.bold20Black,
          headlineMedium: AppStyles.medium16Primary,
          headlineSmall: AppStyles.bold14Black,
          titleLarge: AppStyles.bold14Primary,
          titleMedium: AppStyles.bold16White,
          titleSmall: AppStyles.medium16Black,
          bodyLarge: AppStyles.medium16Grey),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: AppColors.primaryLight,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: AppColors.whiteColor,
        unselectedItemColor: AppColors.whiteColor,
        selectedLabelStyle: AppStyles.bold12White,
        unselectedLabelStyle: AppStyles.bold12White,
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: AppColors.primaryLight,
        shape: StadiumBorder(
            side: BorderSide(color: AppColors.whiteColor, width: 6)),
        // RoundedRectangleBorder(
        //   borderRadius: BorderRadius.circular(35),
        //   side: BorderSide(
        //     color: AppColors.whiteColor,
        //     width: 6
        //   )
        // )
      ));

  static final ThemeData darkTheme = ThemeData(
    primaryColor: AppColors.primaryDark,
    scaffoldBackgroundColor: AppColors.primaryDark,
      appBarTheme: const AppBarTheme(
          iconTheme: IconThemeData(color: AppColors.primaryLight)),
      focusColor: AppColors.primaryLight,
      dividerColor: AppColors.primaryDark,
      indicatorColor: AppColors.whiteColor,
      splashColor: AppColors.primaryLight,
      cardColor: AppColors.whiteColor,
      textTheme: TextTheme(
          headlineLarge: AppStyles.bold20White,
          headlineMedium: AppStyles.medium16White,
          headlineSmall: AppStyles.bold14White,
          titleLarge: AppStyles.bold14PrimaryDark,
          titleMedium: AppStyles.bold16PrimaryDark,
          titleSmall: AppStyles.medium16White,
          bodyLarge: AppStyles.medium16White),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
          backgroundColor: AppColors.primaryDark,
          type: BottomNavigationBarType.fixed,
          selectedItemColor: AppColors.whiteColor,
          unselectedItemColor: AppColors.whiteColor,
          selectedLabelStyle: AppStyles.bold12White,
          unselectedLabelStyle: AppStyles.bold12White),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: AppColors.primaryDark,
        shape: StadiumBorder(
            side: BorderSide(color: AppColors.whiteColor, width: 6)),
        // RoundedRectangleBorder(
        //   borderRadius: BorderRadius.circular(35),
        //   side: BorderSide(
        //     color: AppColors.whiteColor,
        //     width: 6
        //   )
        // )
      ));
}
