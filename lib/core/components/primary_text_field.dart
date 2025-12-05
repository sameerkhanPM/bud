import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:key_change_entertainment/core/managers/theme_manager.dart';

class PrimaryTextField extends StatefulWidget {
  const PrimaryTextField({
    required this.controller,
    super.key,
    this.prefix,
    this.suffixText,
    this.hintText,
    this.textColor,
    this.onChanged,
    this.hintTextColor,
    this.validatorErrorMessage,
    this.backgroundColor,
    this.keyboardType,
    this.borderRadius,
    this.focusNode,
    this.enable,
    this.onFieldSubmitted,
    this.autofocus,
    this.validator,
    this.inputFormatters,
    this.suffix,
    this.maxLength,
    this.shouldValidate = true,
    this.maxLines = 1,
    this.isPasswordField = false,
  });

  final TextEditingController controller;
  final Widget? prefix;
  final Widget? suffix;
  final String? suffixText;
  final int? maxLines;
  final String? hintText;
  final String? validatorErrorMessage;
  final TextInputType? keyboardType;
  final Color? backgroundColor;
  final Color? hintTextColor;
  final Color? textColor;
  final bool? enable;
  final bool? autofocus;
  final double? borderRadius;
  final FocusNode? focusNode;
  final void Function(String)? onChanged;
  final void Function(String)? onFieldSubmitted;
  final String? Function(String?)? validator;
  final bool shouldValidate;
  final bool isPasswordField;
  final int? maxLength;
  final List<TextInputFormatter>? inputFormatters;

  @override
  State<PrimaryTextField> createState() => _PrimaryTextFieldState();
}

class _PrimaryTextFieldState extends State<PrimaryTextField> {
  Timer? _debounce;
  final bool _obscureText = true;

  void _onSearchChanged(String query) {
    if (_debounce?.isActive ?? false) _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () {
      widget.onChanged?.call(query);
    });
  }

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ColorScheme colorScheme = Theme.of(context).colorScheme;
    bool isDarkMode = Get.find<ThemeManager>().isDarkMode;
    return Container(
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06), // 6% opacity
            offset: const Offset(0, 10), // 0 from x-axis, 10 from y-axis
            blurRadius: 148.4, // blur value
          ),
        ],
      ),
      child: TextFormField(
        controller: widget.controller,
        focusNode: widget.focusNode,
        inputFormatters: widget.inputFormatters,
        maxLines: widget.isPasswordField ? 1 : widget.maxLines,
        obscureText: widget.isPasswordField ? _obscureText : false,
        onFieldSubmitted: widget.onFieldSubmitted,
        onChanged: _onSearchChanged,
        keyboardType: widget.keyboardType,
        enabled: widget.enable,
        maxLength: widget.maxLength,
        autofocus: widget.autofocus ?? false,
        validator:
            widget.validator ??
            (value) {
              if (value!.isEmpty && widget.shouldValidate) {
                return '${widget.validatorErrorMessage ?? widget.hintText} ';
              }
              return null;
            },
        style: TextStyle(
          color: widget.textColor ?? Theme.of(context).colorScheme.onSurface,
          fontSize: 12.sp,
          fontFamily: 'Inter-Regular',
        ),
        decoration: InputDecoration(
          hintText: widget.hintText,
          filled: true,
          fillColor: isDarkMode
              ? Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.07)
              : widget.backgroundColor ?? Theme.of(context).colorScheme.surface,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(color: colorScheme.primary),
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide.none,
            borderRadius: BorderRadius.circular(10),
          ),
          disabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide.none,
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(color: colorScheme.error, width: 0.5),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderSide: BorderSide(color: colorScheme.error),
            borderRadius: BorderRadius.circular(10),
          ),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 15,
            vertical: 15,
          ),
          suffixIcon: widget.suffix,
          prefixIcon: widget.prefix != null
              ? Padding(
                  padding: const EdgeInsets.only(left: 15, right: 5),
                  child: widget.prefix,
                )
              : null,
        ),
      ),
    );
  }
}
