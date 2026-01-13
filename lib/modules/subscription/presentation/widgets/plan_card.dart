import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:key_change_entertainment/config/theme/app_colors.dart';
import 'package:key_change_entertainment/core/components/smooth_corner/smooth_rectangle_border.dart';
import 'package:key_change_entertainment/core/constants/app_assets.dart';
import 'package:key_change_entertainment/core/extensions/sizedbox_extension.dart';
import 'package:key_change_entertainment/core/managers/theme_manager.dart';

enum PlanType { monthly, yearly }

class PlanCard extends StatelessWidget {
  final PlanType planType;
  final bool isSelected;
  final VoidCallback? onTap;
  const PlanCard({
    super.key,
    required this.planType,
    this.isSelected = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    bool isYearly = planType == PlanType.yearly;
    TextTheme textTheme = Theme.of(context).textTheme;
    ColorScheme colorScheme = Theme.of(context).colorScheme;
    bool isDarkMode = Get.find<ThemeManager>().isDarkMode;
    return GestureDetector(
      onTap: () {
        HapticFeedback.lightImpact();
        onTap?.call();
      },
      child: AnimatedContainer(
        duration: Duration(milliseconds: 250),
        padding: EdgeInsets.all(15),
        decoration: ShapeDecoration(
          shape: SmoothRectangleBorder(
            borderRadius: BorderRadius.circular(10),
            smoothness: 1,
            side: isSelected
                ? BorderSide(
                    color: colorScheme.onSurface.withValues(alpha: 0.5),
                  )
                : BorderSide.none,
          ),
          color: isDarkMode
              ? colorScheme.onSurface.withValues(alpha: 0.07)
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
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SvgPicture.asset(
                  isYearly ? AppAssets.yearlyPlan : AppAssets.monthlyPlan,
                  color: colorScheme.onSurface,
                ),
                if (isYearly)
                  Container(
                    padding: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                    decoration: ShapeDecoration(
                      shape: SmoothRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                        smoothness: 1,
                      ),
                      color: colorScheme.primary,
                    ),
                    child: Text('Save 30%', style: textTheme.labelSmall!.copyWith(color: colorScheme.onPrimary)),
                  ),
              ],
            ),
            10.height,
            Row(
              children: [
                Text(
                  isYearly ? 'Annual Plan' : 'Monthly Plan',
                  style: textTheme.headlineSmall,
                ),
                Spacer(),
                Text(
                  isYearly ? '\$39.99' : '\$4.99',
                  style: textTheme.headlineSmall,
                ),
                Text(
                  isYearly ? ' /year' : ' /month',
                  style: textTheme.headlineSmall!.copyWith(fontSize: 12),
                ),
              ],
            ),
            10.height,

            Divider(color: colorScheme.onSurface.withValues(alpha: 0.15)),
            10.height,
            ...[
              'Unlimited pet relaxation playlists',
              'Offline playback',
              'Ad-free experience',
              'Pet photo gallery',
              'Customize music thumbnail',
            ].map(
              (e) => Padding(
                padding: EdgeInsetsGeometry.only(top: 5),
                child: Row(
                  children: [
                    Icon(Icons.done_sharp),
                    3.width,
                    Text(
                      e,
                      style: textTheme.labelMedium!.copyWith(
                        fontWeight: FontWeight.normal,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
