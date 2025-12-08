import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:key_change_entertainment/core/managers/theme_manager.dart';

class ThemeModeSwitch extends StatelessWidget {
  const ThemeModeSwitch({super.key});

  @override
  Widget build(BuildContext context) {
    ColorScheme colorScheme = Theme.of(context).colorScheme;
    return GetBuilder(
      init: ThemeManager(),
      builder: (controller) {
        return GestureDetector(
          onTap: () {
            controller.updateThemeMode(
              controller.themeMode == ThemeMode.light
                  ? ThemeMode.dark
                  : ThemeMode.light,
            );
          },
          child: Container(
            decoration: BoxDecoration(
              color: colorScheme.surface,
              borderRadius: BorderRadius.circular(9),
            ),
            padding: EdgeInsets.all(2),
            child: Row(
              children: [ThemeMode.light, ThemeMode.dark].map((e) {
                bool isSelected = e == controller.themeMode;
                return AnimatedContainer(
                  duration: Duration(milliseconds: 250),
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? colorScheme.onSurface
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(7),
                  ),
                  child: SvgPicture.asset(
                    'assets/icons/${e.name}_mode_icon.svg',
                    color: isSelected
                        ? colorScheme.surface
                        : colorScheme.onSurface,
                    height: 18,
                    width: 18,
                  ),
                );
              }).toList(),
            ),
          ),
        );
      },
    );
  }
}
