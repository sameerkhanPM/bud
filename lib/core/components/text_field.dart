import 'package:flutter/material.dart';

class ApierTextField extends StatelessWidget {
  const ApierTextField({
    required this.controller,
    this.hintText,
    super.key,
    this.onChanged,
    this.validator,
    this.label,
    this.helperText,
    this.borderRadius = 5,
  });
  final TextEditingController controller;
  final void Function(String?)? onChanged;
  final String? Function(String?)? validator;
  final String? hintText;
  final Widget? label;
  final String? helperText;
  final double borderRadius;
  @override
  Widget build(BuildContext context) {
    ColorScheme colorScheme = Theme.of(context).colorScheme;

    return TextFormField(
      onChanged: onChanged,
      validator:
          validator ?? (value) => value!.isEmpty ? 'Required $hintText' : null,
      controller: controller,
      style: const TextStyle(
        color: Color(0xff969B9F),
      ),
      cursorColor: colorScheme.primary,
      cursorOpacityAnimates: true,
      textAlignVertical: TextAlignVertical.center,
      decoration: InputDecoration(
        hintText: hintText,
        label: label,
        hintStyle: const TextStyle(
          color: Color(0xff969B9F),
        ),
        fillColor: Colors.transparent,
        filled: true,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius),
          borderSide: BorderSide(
            color: colorScheme.onSurface.withValues(alpha: 0.3),
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius),
          borderSide: BorderSide(
            color: colorScheme.error,
          ),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius),
          borderSide: BorderSide(
            color: colorScheme.error,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius),
          borderSide: BorderSide(
            color: colorScheme.primary,
          ),
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius),
          borderSide: BorderSide(
            color: colorScheme.onSurface.withValues(alpha: 0.3),
          ),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius),
          borderSide: BorderSide(
            color: colorScheme.onSurface.withValues(alpha: 0.3),
          ),
        ),
      ),
    );
  }
}
