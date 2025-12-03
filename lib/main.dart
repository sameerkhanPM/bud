import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:key_change_entertainment/app.dart';

import 'core/managers/theme_manager.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Get.put(ThemeManager(), permanent: true).initThemeMode();
  runApp(const KeyChangeEntertainmentApp());
}
