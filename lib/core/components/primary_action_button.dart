import 'package:flutter/material.dart';

class PrimaryActionButton extends StatelessWidget {
  final String actionText;
  final Color? textColor;
  final WidgetStateProperty<Color?>? overlayColor;
  final VoidCallback onPressed;
  final Widget? icon;
  final double? fontSize;
  const PrimaryActionButton({
    super.key,
    required this.actionText,
    this.textColor,
    this.icon,
    this.overlayColor,
    this.fontSize,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    ColorScheme colorScheme = Theme.of(context).colorScheme;
    return TextButton.icon(
      style: ButtonStyle(
        overlayColor: overlayColor,
      ),
      icon: icon,
      onPressed: onPressed,
      label: Text(
        actionText,
        style: TextStyle(
          color: textColor ?? colorScheme.primary,
          decoration: TextDecoration.underline,
          decorationColor: textColor ?? colorScheme.primary,
          fontSize: fontSize ?? 16,
          fontWeight: FontWeight.bold,
          fontFamily: 'Poppins',
        ),
      ),
    );
  }
}
