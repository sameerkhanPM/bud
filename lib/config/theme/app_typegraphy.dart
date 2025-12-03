import 'package:flutter/material.dart';

class AppTypography {
  static TextTheme textTheme(ColorScheme colorScheme) {
    return TextTheme(
      headlineMedium: const TextStyle(
        fontFamily: 'PlusJakartaSans-Bold',
        fontSize: 30,
      ),
      labelMedium: const TextStyle(fontFamily: 'Inter-Regular', fontSize: 12),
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
