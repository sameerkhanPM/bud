import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:key_change_entertainment/app.dart';
import 'package:key_change_entertainment/firebase_options.dart';
import 'package:key_change_entertainment/core/services/iap_service.dart';
import 'package:key_change_entertainment/modules/music_player/controllers/music_player_controller.dart';

import 'core/managers/theme_manager.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Get.put(ThemeManager(), permanent: true).initThemeMode();
  Get.put(MusicPlayerController(), permanent: true);
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await IAPService.instance.initialize();
  runApp(const KeyChangeEntertainmentApp());
}
