import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:key_change_entertainment/config/theme/app_colors.dart';
import 'package:key_change_entertainment/core/components/primary_animated_list.dart';
import 'package:key_change_entertainment/core/components/primary_drop_down_button.dart';
import 'package:key_change_entertainment/core/components/smooth_corner/smooth_rectangle_border.dart';
import 'package:key_change_entertainment/core/managers/theme_manager.dart';
import 'package:key_change_entertainment/modules/home/presentation/widgets/theme_mode_switch.dart';
import 'package:key_change_entertainment/modules/settings/controllers/appearance_and_personalization_controller.dart';

class AppearanceAndPersonalization extends StatelessWidget {
  const AppearanceAndPersonalization.builder(
    BuildContext context,
    GoRouterState state, {
    super.key,
  });

  static const String name = 'appearance-and-personalization';
  static const String path = 'appearance-and-personalization';

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AppearanceAndPersonalizationController>(
      init: AppearanceAndPersonalizationController(),
      builder: (controller) {
        return Scaffold(
          appBar: AppBar(title: Text('Appearance & Personalization')),
          body: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 15, vertical: 20),
            child: PrimaryAnimatedList(
              spacing: 10,
              children: [
                _card(
                  context: context,
                  title: 'Theme Mode',
                  child: ThemeModeSwitch(),
                ),
                _card(
                  context: context,
                  title: 'Language',
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 2),
                    child: PrimaryDropDownButton(
                      items: [
                        'English',
                        'Spanish',
                        'French',
                        'German',
                        'Italian',
                        'Portuguese',
                        'Russian',
                        'Turkish',
                        'Arabic',
                        'Japanese',
                        'Korean',
                        'Chinese',
                        'Hindi',
                        'Telugu',
                        'Marathi',
                        'Bengali',
                        'Punjabi',
                      ],
                      onChanged: (value) {
                        controller.updateLanguage(value);
                      },
                      selectedValue: controller.language,
                    ),
                  ),
                ),
                _card(
                  context: context,
                  title: 'Animations',
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 2),
                    child: PrimaryDropDownButton(
                      items: ['On', 'Off'],
                      onChanged: (value) {
                        controller.updateAnimations(value);
                      },
                      selectedValue: controller.animations,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _card({
    required BuildContext context,
    required String title,
    required Widget child,
  }) {
    bool isDarkMode = Get.find<ThemeManager>().isDarkMode;
    ColorScheme colorScheme = Theme.of(context).colorScheme;
    TextTheme textTheme = Theme.of(context).textTheme;
    return Container(
      padding: EdgeInsets.symmetric(vertical: 7, horizontal: 8),
      decoration: ShapeDecoration(
        shape: SmoothRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          smoothness: 1,
        ),
        shadows: isDarkMode
            ? null
            : [
                BoxShadow(
                  offset: Offset(0, 10),
                  color: AppColors.kBlack.withValues(alpha: 0.06),
                  blurRadius: 148.4,
                ),
              ],
        color: colorScheme.onSurface.withValues(alpha: 0.05),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(title, style: textTheme.labelMedium),
          child,
        ],
      ),
    );
  }
}
