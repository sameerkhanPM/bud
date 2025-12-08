import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppTypography {
  static TextTheme textTheme(ColorScheme colorScheme) {
    return TextTheme(
      headlineMedium: TextStyle(
        fontFamily: 'PlusJakartaSans-Bold',
        fontSize: 30.sp,
        color: colorScheme.onSurface,
      ),
      headlineSmall: TextStyle(
        fontFamily: 'PlusJakartaSans-Bold',
        fontSize: 18.sp,
        fontWeight: FontWeight.bold,
        color: colorScheme.onSurface,
      ),
      labelMedium: TextStyle(
        fontFamily: 'Inter-Regular',
        fontSize: 12.sp,
        color: colorScheme.onSurface,
      ),
      labelSmall: TextStyle(
        fontFamily: 'Inter-Bold',
        fontSize: 10.sp,
        fontWeight: FontWeight.bold,
        color: colorScheme.onSurface,
      ),

      titleMedium: const TextStyle(
        fontFamily: 'Poppins',
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: Color(0xffFFFFFF),
      ),
      bodyMedium: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: colorScheme.onSurface,
        fontFamily: 'Poppins-Semibold',
      ),
      displayMedium: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        color: colorScheme.onSurface,
        fontFamily: 'Poppins-Regular',
      ),
    );
  }
}
