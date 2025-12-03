import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:key_change_entertainment/config/theme/app_colors.dart';
import 'package:key_change_entertainment/core/constants/constants.dart';
import 'package:key_change_entertainment/core/managers/cache_manager.dart';

class ThemeManager extends GetxController {
  late ThemeMode _themeMode;
  final CacheManager _cacheManager = CacheManager.instance;
  ThemeMode get themeMode => _themeMode;

  bool get isDarkMode => _themeMode == ThemeMode.dark;
  void updateThemeMode(ThemeMode mode) {
    _themeMode = mode;
    _cacheManager.saveData(AppConstants.themeMode, mode.name);
    update();
  }

  Future<void> initThemeMode() async {
    await _cacheManager.getData(AppConstants.themeMode).then((value) {
      if (value == null || value.isEmpty) {
        _themeMode = ThemeMode.light;
      } else {
        _themeMode = ThemeMode.values.firstWhere(
          (e) => e.name == value,
          orElse: () => ThemeMode.light,
        );
      }
      update();
    });
  }

  Widget getThemeModeSwitch(BuildContext context) {
    ColorScheme colorScheme = Theme.of(context).colorScheme;
    return GetBuilder(
      init: ThemeManager(),
      builder: (controller) {
        return Row(
          children: ThemeMode.values.map((e) {
            return Expanded(
              child: GestureDetector(
                onTap: () {
                  controller.updateThemeMode(e);
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  padding: const EdgeInsets.symmetric(
                    vertical: 5,
                    horizontal: 10,
                  ),
                  margin: const EdgeInsets.only(right: 10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: controller.themeMode == e
                        ? colorScheme.primary
                        : Colors.transparent,
                    border: Border.all(color: colorScheme.primary),
                  ),
                  child: Text(
                    e.name.capitalize!,
                    textAlign: TextAlign.center,
                    style: context.textTheme.labelMedium!.copyWith(
                      color: controller.themeMode == e
                          ? AppColors.kBlack
                          : AppColors.kWhite,
                      fontSize: 11,
                      fontWeight: controller.themeMode == e
                          ? FontWeight.bold
                          : null,
                      fontFamily: 'Poppins',
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        );
      },
    );
  }
}
