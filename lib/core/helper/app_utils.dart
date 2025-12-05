import 'package:flutter/material.dart';
import 'package:key_change_entertainment/core/components/smooth_corner/smooth_rectangle_border.dart';

class AppUtils {
  static Future<T?> showAppBottomSheet<T>({
    required BuildContext context,
    required Widget child,
  }) {
    ColorScheme colorScheme = Theme.of(context).colorScheme;
    return showModalBottomSheet(
      useSafeArea: true,
      backgroundColor: colorScheme.surface,
      useRootNavigator: true,
      shape: SmoothRectangleBorder(
        borderRadius: BorderRadiusGeometry.only(
          topLeft: Radius.circular(10),
          topRight: Radius.circular(10),
        ),
        smoothness: 1,
      ),
      context: context,
      builder: (context) {
        return child;
      },
    );
  }
}
