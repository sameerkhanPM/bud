// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:key_change_entertainment/core/extensions/sizedbox_extension.dart';
import 'package:key_change_entertainment/core/managers/theme_manager.dart';
import 'package:key_change_entertainment/modules/auth/presentation/widgets/bg_widget.dart';

class DashboardView extends StatelessWidget {
  final StatefulNavigationShell navigationShell;
  const DashboardView({super.key, required this.navigationShell});
  static final List<String> _pageIcons = ['home', 'music', 'photo', 'setting'];
  @override
  Widget build(BuildContext context) {
    ColorScheme colorScheme = Theme.of(context).colorScheme;
    bool isDarkMode = Get.find<ThemeManager>().isDarkMode;

    return Scaffold(
      body: BgWidget(child: navigationShell),
      bottomNavigationBar: SafeArea(
        child: Container(
          decoration: BoxDecoration(
            border: Border(
              top: BorderSide(
                color: colorScheme.onSurface.withValues(alpha: 0.1),
              ),
            ),
            color: isDarkMode
                ? colorScheme.onSurface.withValues(alpha: 0.03)
                : colorScheme.surface,
          ),
          padding: EdgeInsets.only(left: 40, right: 40, bottom: 25),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              for (int i = 0; i < 4; i++)
                GestureDetector(
                  onTap: () {
                    HapticFeedback.lightImpact();
                    navigationShell.goBranch(i);
                  },
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      AnimatedContainer(
                        duration: Duration(milliseconds: 250),
                        decoration: BoxDecoration(
                          color: i == navigationShell.currentIndex
                              ? colorScheme.onSurface
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        height: 3,
                        width: 25,
                      ),
                      20.height,
                      SvgPicture.asset(
                        'assets/icons/${_pageIcons[i]}_${i == navigationShell.currentIndex ? 'filled' : 'outlined'}.svg',
                        color: colorScheme.onSurface,
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
      // bottomNavigationBar: ,
    );
  }
}
