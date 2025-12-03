import 'package:key_change_entertainment/config/theme/app_colors.dart';
import 'package:key_change_entertainment/core/components/primary_button.dart';
import 'package:key_change_entertainment/core/components/smooth_corner/smooth_rectangle_border.dart';
import 'package:key_change_entertainment/core/extensions/sizedbox_extension.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ConfirmationDialog extends StatelessWidget {
  final String title;
  final String message;
  final Color? actionButtonColor;
  final String? actionText;
  final VoidCallback onConfirm;
  final VoidCallback? onCancel;
  final String? confirmationAlert;
  final bool? value;
  final void Function(bool?)? onChanged;
  const ConfirmationDialog({
    super.key,
    required this.title,
    required this.message,
    required this.onConfirm,
    this.onCancel,
    this.confirmationAlert,
    this.value,
    this.onChanged,
    this.actionButtonColor,
    this.actionText,
  });

  @override
  Widget build(BuildContext context) {
    ColorScheme colorScheme = Theme.of(context).colorScheme;
    TextTheme textTheme = Theme.of(context).textTheme;
    return AlertDialog(
      backgroundColor: colorScheme.surface,
      elevation: 0,
      shape: SmoothRectangleBorder(
        smoothness: 1,
        borderRadius: BorderRadius.circular(30),
      ),
      content: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 15,
          vertical: 20,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: textTheme.labelMedium!.copyWith(
                    fontWeight: FontWeight.bold,
                    fontSize: 25,
                    color: colorScheme.onSurface,
                  ),
                ),
              ],
            ),
            10.height,
            Text(
              message,
              maxLines: 2,
              style: textTheme.labelMedium!.copyWith(
                fontWeight: FontWeight.normal,
                fontSize: 15,
                color: colorScheme.onSurface.withValues(alpha: 0.7),
              ),
            ),
            if (confirmationAlert != null) 20.height,
            if (confirmationAlert != null)
              Row(
                children: [
                  Checkbox(
                    value: value,
                    onChanged: onChanged ?? (_) {},
                  ),
                  10.width,
                  Flexible(
                    child: Text(
                      confirmationAlert!,
                      maxLines: 3,
                      style: textTheme.labelMedium!.copyWith(
                        color: colorScheme.onSurface,
                        fontSize: 15,
                      ),
                    ),
                  ),
                ],
              ),
            20.height,
            Row(
              children: [
                Expanded(
                  child: PrimaryButton(
                    onPressed: () {
                      context.pop();
                      if (onCancel != null) {
                        onCancel!();
                      }
                    },
                    labelText: 'Cancel',
                    labelColor: colorScheme.onSurface,
                    backgroundColor: colorScheme.surface,
                    borderColor: colorScheme.onSurface,
                    fontSize: 15,
                  ),
                ),
                10.width,
                Expanded(
                  child: PrimaryButton(
                    isPrimary: false,
                    onPressed: onConfirm,
                    labelColor:
                        actionButtonColor == null ? AppColors.kWhite : null,
                    backgroundColor: actionButtonColor ?? AppColors.kErrorColor,
                    borderColor: actionButtonColor ?? AppColors.kErrorColor,
                    labelText: actionText ?? 'Confirm',
                    fontSize: 15,
                    icon: const Icon(Icons.check, color: AppColors.kWhite),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
