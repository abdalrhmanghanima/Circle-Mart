
import 'package:circle_mart_app/core/app_theme/app_colors.dart';
import 'package:circle_mart_app/core/extensions/num_extensions.dart';
import 'package:circle_mart_app/core/utils/preferences.dart';
import 'package:flutter/material.dart';


class AppTheme {
  static bool isDarkMode() {
    Preferences preferences = Preferences();
    return preferences.isDarkMode();
  }

  ThemeData themeLight() {
    return ThemeData(
        brightness:  Brightness.light,
        primaryColor: AppColors.primary,
        splashColor: Colors.transparent,
        hoverColor: Colors.transparent,
        highlightColor: Colors.transparent,
        focusColor: Colors.transparent,
        scaffoldBackgroundColor: AppColors.white,
        canvasColor: AppColors.white,
        textSelectionTheme:  const TextSelectionThemeData(cursorColor: AppColors.primary,selectionHandleColor: AppColors.primary,selectionColor: AppColors.primary),
        cardTheme: const CardThemeData(surfaceTintColor: Colors.transparent),
        bottomSheetTheme:  BottomSheetThemeData(backgroundColor:Colors.white,surfaceTintColor: Colors.transparent,shape: RoundedRectangleBorder(borderRadius: BorderRadius.only(topLeft: Radius.circular(24.r),topRight: Radius.circular(24.r)))),
      dialogTheme: DialogThemeData(backgroundColor: AppColors.white),


    );
  }
}
