// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:key_change_entertainment/core/extensions/sizedbox_extension.dart';
import 'package:key_change_entertainment/core/managers/theme_manager.dart';
import 'package:key_change_entertainment/modules/auth/presentation/widgets/bg_widget.dart';
import 'package:key_change_entertainment/modules/dashboard/presentation/widgets/product_sheet.dart';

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
              for (int i = 0; i < 5; i++)
                if (i == 2)
                  GestureDetector(
                    onTap: () {
                      HapticFeedback.lightImpact();
                      showModalBottomSheet(
                        context: context,
                        isScrollControlled: true,
                        backgroundColor: Colors.transparent,
                        builder: (context) => const ProductSheet(),
                      );
                    },
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        23.height,
                        Icon(
                          Icons.shopping_bag_outlined,
                          color: colorScheme.onSurface,
                          size: 24,
                        ),
                      ],
                    ),
                  )
                else
                  Builder(
                    builder: (context) {
                      int branchIndex = i > 2 ? i - 1 : i;
                      return GestureDetector(
                        onTap: () {
                          HapticFeedback.lightImpact();
                          navigationShell.goBranch(branchIndex);
                        },
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            AnimatedContainer(
                              duration: Duration(milliseconds: 250),
                              decoration: BoxDecoration(
                                color:
                                    branchIndex == navigationShell.currentIndex
                                    ? colorScheme.onSurface
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              height: 3,
                              width: 25,
                            ),
                            20.height,
                            SvgPicture.asset(
                              'assets/icons/${_pageIcons[branchIndex]}_${branchIndex == navigationShell.currentIndex ? 'filled' : 'outlined'}.svg',
                              color: colorScheme.onSurface,
                            ),
                          ],
                        ),
                      );
                    },
                  ),
            ],
          ),
        ),
      ),
      // bottomNavigationBar: ,
    );
  }
}
