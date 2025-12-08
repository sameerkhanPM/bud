import 'package:flutter/material.dart';
import 'package:key_change_entertainment/config/theme/app_colors.dart';

class PrimarySwitch extends StatelessWidget {
  final bool value;
  final ValueChanged<bool>? onChanged;

  const PrimarySwitch({super.key, required this.value, this.onChanged});

  @override
  Widget build(BuildContext context) {
    ColorScheme colorScheme = Theme.of(context).colorScheme;
    return GestureDetector(
      onTap: onChanged != null ? () => onChanged!(!value) : null,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeInOut,
        width: 40,
        padding: EdgeInsets.all(2),
        height: 23,
        decoration: BoxDecoration(
          color: value
              ? colorScheme.primary
              : const Color(0xFFE0E0E0), // Light gray track
          borderRadius: BorderRadius.circular(9), // Pill-like shape
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            AnimatedPositioned(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeInOut,
              left: value ? 15 : 2,

              child: Container(
                width: 19,
                height: 19,
                decoration: BoxDecoration(
                  color: AppColors.kBlack, // Solid black thumb
                  borderRadius: BorderRadius.circular(7), // Rounded square
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
