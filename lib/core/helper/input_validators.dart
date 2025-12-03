// lib/core/utils/input_validators.dart

class InputValidators {
  /// Email Validation
  static String? email(String? value) {
    if (value == null || value.isEmpty) return 'Email is required';

    // Basic email regex
    final regex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!regex.hasMatch(value.trim())) return 'Enter a valid email';

    return null;
  }

  /// Password validation (min 6 chars recommended)
  static String? password(String? value, {int minLength = 6}) {
    if (value == null || value.isEmpty) return 'Password is required';
    if (value.length < minLength) return 'Password must be at least $minLength characters';

    return null;
  }

  /// Confirm password -> Pass the original password
  static String? confirmPassword(String? value, String originalPassword) {
    if (value == null || value.isEmpty) return 'Confirm Password is required';
    if (value != originalPassword) return 'Passwords do not match';

    return null;
  }

  /// Validation for empty fields
  static String? isRequired(String? value, {String fieldName = "Field"}) {
    if (value == null || value.trim().isEmpty) return '$fieldName is required';
    return null;
  }
}