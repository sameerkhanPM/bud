import 'package:key_change_entertainment/config/theme/app_colors.dart';
import 'package:flutter/material.dart';

class DarkTheme {
  static const ColorScheme darkColorScheme = ColorScheme(
    primary: AppColors.kYellow,
    onPrimary: AppColors.kWhite,
    secondary: AppColors.kWhite,
    onSecondary: AppColors.kBlack,
    error: AppColors.kErrorColor,
    onError: AppColors.kWhite,
    surface: AppColors.kBlack,
    onSurface: AppColors.kWhite,
    brightness: Brightness.dark,
  );
}
