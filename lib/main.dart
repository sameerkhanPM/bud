import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:key_change_entertainment/app.dart';
import 'package:key_change_entertainment/firebase_options.dart';
import 'package:key_change_entertainment/core/services/iap_service.dart';

import 'core/managers/theme_manager.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Get.put(ThemeManager(), permanent: true).initThemeMode();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  IAPService.instance.initialize();
  runApp(const KeyChangeEntertainmentApp());
}
