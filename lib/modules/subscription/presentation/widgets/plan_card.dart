import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:key_change_entertainment/config/theme/app_colors.dart';
import 'package:key_change_entertainment/core/components/smooth_corner/smooth_rectangle_border.dart';
import 'package:key_change_entertainment/core/extensions/sizedbox_extension.dart';
import 'package:key_change_entertainment/core/managers/theme_manager.dart';

enum PlanType { silver, gold, platinum }

class PlanCard extends StatelessWidget {
  final PlanType planType;
  final bool isSelected;
  final String? price;
  final VoidCallback? onTap;
  const PlanCard({
    super.key,
    required this.planType,
    this.isSelected = false,
    this.price,
    this.onTap,
  });

  String get _planName {
    switch (planType) {
      case PlanType.silver:
        return 'Silver Plan';
      case PlanType.gold:
        return 'Gold Plan';
      case PlanType.platinum:
        return 'Platinum Plan';
    }
  }

  String get _planPrice {
    if (price != null) return price!;
    switch (planType) {
      case PlanType.silver:
        return '\$0.99';
      case PlanType.gold:
        return '\$1.99';
      case PlanType.platinum:
        return '\$19.99';
    }
  }

  String get _planPriceSuffix {
    switch (planType) {
      case PlanType.silver:
        return ' — One-Time Access';
      case PlanType.gold:
        return ' — Subscription';
      case PlanType.platinum:
        return ' — Premium Access';
    }
  }

  List<String> get _planFeatures {
    switch (planType) {
      case PlanType.silver:
        return [
          'Includes 7 base songs',
          'Ad-supported listening',
          'No subscription required',
          'Access to Marketplace Bundles',
          '30 days access',
        ];
      case PlanType.gold:
        return [
          'Includes 7 base songs',
          '3 free bundle downloads per year',
          'Additional bundles available for purchase',
          'Each bundle includes at least 3 songs or ambient soundscapes + bonus materials',
          '90 days access',
        ];
      case PlanType.platinum:
        return [
          'Full access to all songs',
          'Up to 5 Marketplace bundle downloads per year at no additional cost',
          'Additional bundles available for purchase',
          'Each bundle includes at least 3 songs or ambient soundscapes + bonus materials',
          '365 days access',
        ];
    }
  }

  String? get _planBadge {
    switch (planType) {
      case PlanType.silver:
        return null;
      case PlanType.gold:
        return null;
      case PlanType.platinum:
        return 'Best Value';
    }
  }

  @override
  Widget build(BuildContext context) {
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
                ? BorderSide(color: colorScheme.primary, width: 2)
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
                Text(
                  _planName,
                  style: textTheme.headlineSmall!.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                if (_planBadge != null)
                  Container(
                    padding: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                    decoration: ShapeDecoration(
                      shape: SmoothRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                        smoothness: 1,
                      ),
                      color: colorScheme.primary,
                    ),
                    child: Text(
                      _planBadge!,
                      style: textTheme.labelSmall!.copyWith(
                        color: colorScheme.onPrimary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
              ],
            ),
            10.height,
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  _planPrice,
                  style: textTheme.headlineMedium!.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  _planPriceSuffix,
                  style: textTheme.labelMedium!.copyWith(fontSize: 12),
                ),
              ],
            ),
            10.height,
            Divider(color: colorScheme.onSurface.withValues(alpha: 0.15)),
            10.height,
            ..._planFeatures.map(
              (e) => Padding(
                padding: EdgeInsets.only(top: 8),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.check_circle,
                      size: 18,
                      color: colorScheme.primary,
                    ),
                    8.width,
                    Expanded(
                      child: Text(
                        e,
                        style: textTheme.labelMedium!.copyWith(
                          fontWeight: FontWeight.normal,
                        ),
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
