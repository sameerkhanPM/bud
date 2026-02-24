import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:key_change_entertainment/config/theme/app_colors.dart';
import 'package:key_change_entertainment/core/components/primary_button.dart';
import 'package:key_change_entertainment/core/components/smooth_corner/smooth_rectangle_border.dart';
import 'package:key_change_entertainment/core/extensions/sizedbox_extension.dart';
import 'package:key_change_entertainment/core/managers/theme_manager.dart';
import 'package:key_change_entertainment/modules/subscription/presentation/views/demo_songs_view.dart';

class DemoSongsWidget extends StatelessWidget {
  const DemoSongsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    ColorScheme colorScheme = Theme.of(context).colorScheme;
    bool isDarkMode = Get.find<ThemeManager>().isDarkMode;
    return GestureDetector(
      onTap: () {
        HapticFeedback.lightImpact();
      },
      child: AnimatedContainer(
        duration: Duration(milliseconds: 250),
        padding: EdgeInsets.all(15),
        decoration: ShapeDecoration(
          shape: SmoothRectangleBorder(
            borderRadius: BorderRadius.circular(15),
            smoothness: 1,
            side: BorderSide(color: colorScheme.primary),
          ),
          color: isDarkMode
              ? colorScheme.onSurface.withValues(alpha: 0.09)
              : colorScheme.surface,

          shadows: isDarkMode
              ? null
              : [
                  BoxShadow(
                    offset: Offset(0, 10),
                    color: AppColors.kBlack.withValues(alpha: 0.06),
                    blurRadius: 148.4,
                  ),
                ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
              'Want to know what we have for you?',
              style: textTheme.headlineSmall,
            ),
            5.height,
            Text(
              'Here are some of the songs that you can enjoy',
              style: textTheme.labelMedium,
            ),
            15.height,
            PrimaryButton(
              labelText: 'View Demo Songs ->',
              borderRadius: 10,
              onPressed: () {
                context.goNamed(DemoSongsView.name);
              },
              isExpanded: true,
            ),
          ],
        ),
      ),
    );
  }
}
