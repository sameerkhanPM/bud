import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:key_change_entertainment/config/theme/app_typography.dart';
import 'package:key_change_entertainment/config/theme/dark/dark_theme.dart';
import 'package:key_change_entertainment/config/theme/light/light_theme.dart';
import 'package:flutter/material.dart';

class AppThemeData {
  static final Color _lightFocusColor = Colors.black.withValues(alpha: 0.12);
  static final Color _darkFocusColor = Colors.white.withValues(alpha: 0.12);

  static ThemeData lightThemeData = themeData(
    LightTheme.lightColorScheme,
    _lightFocusColor,
  );

  static ThemeData darkThemeData = themeData(
    DarkTheme.darkColorScheme,
    _darkFocusColor,
  );

  /// method to return the theme data
  static ThemeData themeData(ColorScheme colorScheme, Color focusColor) {
    TextTheme textTheme = AppTypography.textTheme(colorScheme);
    return ThemeData(
      colorScheme: colorScheme,
      focusColor: focusColor,
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        titleTextStyle: textTheme.headlineMedium!.copyWith(fontSize: 20.sp),
        centerTitle: false,
        titleSpacing: 0,
      ),
    );
  }
}
