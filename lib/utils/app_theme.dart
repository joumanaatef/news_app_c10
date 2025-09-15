import 'package:flutter/material.dart';
import 'package:news_application/utils/app_colors.dart';
import 'package:news_application/utils/app_styles.dart';

class AppTheme{
  static final ThemeData lightTheme=ThemeData(
    primaryColor: AppColors.whiteColor,
    indicatorColor: AppColors.blackColor,
    scaffoldBackgroundColor:  AppColors.whiteColor,
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.whiteColor,
      iconTheme: IconThemeData(color: AppColors.blackColor),
      centerTitle: true
    ),
    textTheme: TextTheme(
      labelLarge:AppStyles.bold16Black,
      labelMedium: AppStyles.medium14Black,
      labelSmall: AppStyles.medium12Gray,
      headlineMedium: AppStyles.bold24Black,
      headlineLarge: AppStyles.bold20Black,
        headlineSmall: AppStyles.bold16White
    )
  );
  static final ThemeData darkTheme=ThemeData(
      primaryColor: AppColors.blackColor,
      indicatorColor: AppColors.whiteColor,
      scaffoldBackgroundColor:  AppColors.blackColor,
      appBarTheme: AppBarTheme(
          backgroundColor: AppColors.blackColor,
          iconTheme: IconThemeData(color: AppColors.whiteColor),
          centerTitle: true
      ),
      textTheme: TextTheme(
        labelLarge:AppStyles.bold16White,
        labelMedium: AppStyles.medium14White,
        labelSmall: AppStyles.medium12Gray,
        headlineMedium: AppStyles.bold24White,
        headlineLarge: AppStyles.bold20White,
        headlineSmall: AppStyles.bold16Black
      )
  );
}