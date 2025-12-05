import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:key_change_entertainment/core/components/smooth_corner/smooth_rectangle_border.dart';
import 'package:key_change_entertainment/core/extensions/sizedbox_extension.dart';
import 'package:key_change_entertainment/modules/home/presentation/widgets/theme_mode_switch.dart';

class ThemeModeModal extends StatelessWidget {
  const ThemeModeModal({super.key});

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    ColorScheme colorScheme = Theme.of(context).colorScheme;
    return AlertDialog(
      shape: SmoothRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        smoothness: 1,
      ),
      contentPadding: EdgeInsets.all(25),
      backgroundColor: colorScheme.primary,
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'Select Theme Mode',
            style: textTheme.headlineSmall!.copyWith(
              fontSize: 20.sp,
              color: colorScheme.onPrimary,
            ),
          ),
          5.height,
          Text(
            'Select Your Preferred theme mode for the app',
            style: textTheme.labelMedium!.copyWith(
              fontWeight: FontWeight.normal,
              color: colorScheme.onPrimary,
            ),
          ),
          20.height,
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [ThemeModeSwitch()],
          ),
        ],
      ),
    );
  }
}
