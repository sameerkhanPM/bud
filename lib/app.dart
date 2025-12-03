import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:key_change_entertainment/config/routes/router.dart';
import 'package:key_change_entertainment/config/theme/app_theme.dart';
import 'package:key_change_entertainment/core/managers/theme_manager.dart';
import 'package:key_change_entertainment/core/utils/toastification.dart';

GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

class KeyChangeEntertainmentApp extends StatelessWidget {
  const KeyChangeEntertainmentApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
      init: ThemeManager(),
      builder: (controller) {
        return ToastificationWrapper(
          child: GestureDetector(
            onTap: () {
              FocusScope.of(context).unfocus();
            },
            child: MaterialApp.router(
              title: 'Key Change Entertainment',
              theme: AppThemeData.lightThemeData,
              darkTheme: AppThemeData.darkThemeData,
              themeMode: ThemeMode.light,
              // themeMode: controller.themeMode,
              debugShowCheckedModeBanner: false,
              routerConfig: AppRouter.router,
            ),
          ),
        );
      },
    );
  }
}
