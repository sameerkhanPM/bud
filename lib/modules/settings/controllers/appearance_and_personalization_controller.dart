import 'package:get/get.dart';

class AppearanceAndPersonalizationController extends GetxController {
  // Dropdown states
  String _language = 'English';
  String _animations = 'On';

  // Getters
  String get language => _language;
  String get animations => _animations;

  // Method to update language
  void updateLanguage(String? value) {
    if (value != null) {
      _language = value;
      update();
    }
  }

  // Method to update animations
  void updateAnimations(String? value) {
    if (value != null) {
      _animations = value;
      update();
    }
  }
}
