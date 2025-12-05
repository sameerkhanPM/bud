import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:key_change_entertainment/core/components/smooth_corner/smooth_rectangle_border.dart';
import 'package:key_change_entertainment/core/constants/app_assets.dart';
import 'package:key_change_entertainment/core/extensions/sizedbox_extension.dart';
import 'package:key_change_entertainment/modules/home/presentation/views/home_view.dart';

class SuccessDialog extends StatelessWidget {
  const SuccessDialog({super.key});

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
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            decoration: ShapeDecoration(
              shape: SmoothRectangleBorder(
                borderRadius: BorderRadius.circular(10),
                smoothness: 1,
              ),
              color: colorScheme.primary,
            ),
            padding: EdgeInsets.all(15),
            child: Icon(Icons.done, color: colorScheme.onPrimary, size: 20),
          ),
          15.height,
          Text(
            'Congratulations!',
            style: textTheme.headlineSmall!.copyWith(fontSize: 20.sp),
          ),
          5.height,
          Text(
            'Your Premium Subscription is now active.',
            style: textTheme.labelMedium!.copyWith(
              fontWeight: FontWeight.normal,
            ),
          ),
          5.height,
          GestureDetector(
            onTap: () {
              HapticFeedback.lightImpact();
              context.goNamed(HomeView.name);
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  'Continue to App',
                  style: textTheme.labelMedium!.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                5.width,
                SvgPicture.asset(
                  AppAssets.forwardIcon,
                  color: colorScheme.onSurface,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
