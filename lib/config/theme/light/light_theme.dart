import 'package:key_change_entertainment/config/theme/app_colors.dart';
import 'package:flutter/material.dart';

class LightTheme {
  static const ColorScheme lightColorScheme = ColorScheme(
    primary: AppColors.kYellow,
    onPrimary: AppColors.kWhite,
    secondary: AppColors.kWhite,
    onSecondary: AppColors.kBlack,
    error: AppColors.kErrorColor,
    onError: AppColors.kWhite,
    surface: AppColors.kWhite,
    onSurface: AppColors.kBlack,
    brightness: Brightness.light,
  );
}
