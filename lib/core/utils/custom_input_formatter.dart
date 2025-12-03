import 'package:flutter/services.dart';

class CustomTextInputFormatter extends TextInputFormatter {
  final RegExp allowedCharacters;

  CustomTextInputFormatter(this.allowedCharacters);

  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    // Filter only the new text and preserve valid parts of the old text
    final filteredText = newValue.text
        .split('')
        .where((char) => allowedCharacters.hasMatch(char))
        .join();

    return TextEditingValue(
      text: filteredText,
      selection: TextSelection.collapsed(offset: filteredText.length),
    );
  }
}
