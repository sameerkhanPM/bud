import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:key_change_entertainment/core/extensions/sizedbox_extension.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LabeledWidget extends StatelessWidget {
  final Widget child;
  final String label;
  final String? subtitle;
  final double? spacing;
  final double? labelFontSize;
  final Color? subtitleColor;
  const LabeledWidget({
    super.key,
    required this.child,
    required this.label,
    this.subtitle,
    this.spacing,
    this.labelFontSize,
    this.subtitleColor,
  });

  @override
  Widget build(BuildContext context) {
    ColorScheme colorScheme = Theme.of(context).colorScheme;

    return Builder(
      builder: (context) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: context.textTheme.labelMedium!.copyWith(
                color: colorScheme.onSurface,
                fontSize: 12.sp,
                fontWeight: FontWeight.normal,
                fontFamily: 'Inter-Regular',
              ),
            ),
            5.height,
            if (subtitle != null)
              Text(
                subtitle!,
                style: context.textTheme.labelMedium!.copyWith(
                  color:
                      subtitleColor ??
                      colorScheme.onSurface.withValues(alpha: 0.7),
                  fontSize: 13,
                  fontWeight: FontWeight.w400,
                  fontFamily: 'Poppins',
                ),
              ),
            spacing?.height ?? 5.height,
            child,
          ],
        );
      },
    );
  }
}
