import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:key_change_entertainment/core/components/smooth_corner/smooth_rectangle_border.dart';
import 'package:key_change_entertainment/core/extensions/sizedbox_extension.dart';

class PrimaryButton extends StatefulWidget {
  final String labelText;
  final Function() onPressed;
  final Widget? icon;
  final Color? backgroundColor;
  final Color? labelColor;
  final BorderSide? borderSide;
  final Color? borderColor;
  final Size? fixedSize;
  final double? borderRadius;
  final bool isExpanded;
  final bool isDisabled;
  final bool isLoading;
  final Function? onDisabledTap;
  final IconAlignment? iconAlignment;
  final bool hapticFeedback;
  final double? fontSize;
  final bool isPrimary;
  final FontWeight? fontWeight;
  const PrimaryButton({
    super.key,
    required this.labelText,
    required this.onPressed,
    this.icon,
    this.backgroundColor,
    this.labelColor,
    this.borderSide,
    this.borderColor,
    this.fixedSize,
    this.borderRadius,
    this.isDisabled = false,
    this.isLoading = false,
    this.onDisabledTap,
    this.iconAlignment,
    this.hapticFeedback = true,
    this.isExpanded = false,
    this.fontSize,
    this.fontWeight,
    this.isPrimary = true,
  });

  @override
  PrimaryButtonState createState() => PrimaryButtonState();
}

class PrimaryButtonState extends State<PrimaryButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  final double borderRadius = 10;
  final double smoothness = 1;
  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 150),
      vsync: this,
      lowerBound: 0.8,
      upperBound: 1.0,
    );
    _scaleAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onTapDown(TapDownDetails details) {
    _controller.reverse();
  }

  void _onTapUp(TapUpDetails details) async {
    if (widget.hapticFeedback) {
      HapticFeedback.lightImpact();
    }
    await Future.delayed(const Duration(milliseconds: 150));
    _controller.forward();
    if (!widget.isDisabled) {
      widget.onPressed();
    } else {
      widget.onDisabledTap?.call();
    }
  }

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    ColorScheme colorScheme = Theme.of(context).colorScheme;
    // ButtonStyle buttonStyle = ElevatedButton.styleFrom(
    //   fixedSize: widget.fixedSize ?? const Size.fromHeight(40),
    //   backgroundColor: widget.backgroundColor ?? colorScheme.primary,
    //   elevation: 0,
    //   padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 0),
    //   shape: SmoothRectangleBorder(
    //     smoothness: smoothness,
    //     borderRadius: BorderRadius.circular(
    //       widget.borderRadius ?? borderRadius,
    //     ),
    //   ),
    // );
    Widget child = Text(
      widget.labelText,
      style: textTheme.labelMedium!.copyWith(
        color: widget.labelColor ?? colorScheme.onPrimary,
        fontSize: widget.fontSize ?? 12.sp,
        fontWeight: widget.fontWeight ?? FontWeight.bold,
      ),
    );
    return AnimatedOpacity(
      duration: const Duration(milliseconds: 300),
      opacity: widget.isDisabled ? 0.5 : 1,
      child: SizedBox(
        width: widget.isExpanded ? double.infinity : null,
        child: GestureDetector(
          onTapDown: _onTapDown,
          onTapUp: _onTapUp,
          child: ScaleTransition(
            scale: _scaleAnimation,
            child: AnimatedContainer(
              height: widget.fixedSize?.height ?? 40,
              width:
                  widget.fixedSize?.width ??
                  (widget.isExpanded ? double.infinity : null),
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              decoration: ShapeDecoration(
                color: widget.backgroundColor ?? colorScheme.primary,
                shape: SmoothRectangleBorder(
                  smoothness: smoothness,
                  borderRadius: BorderRadius.circular(
                    widget.borderRadius ?? borderRadius,
                  ),
                  side:
                      widget.borderSide ??
                      BorderSide(
                        color: widget.borderColor ?? colorScheme.primary,
                      ),
                ),
              ),
              child: Material(
                // enables ripple effects if you need later
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: BorderRadius.circular(
                    widget.borderRadius ?? borderRadius,
                  ),
                  splashColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  onTap: null, // tap is handled by GestureDetector already
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child:
                          widget.isLoading
                              ? Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  SizedBox(
                                    height: 15,
                                    width: 15,
                                    child: CircularProgressIndicator(
                                      color:
                                          widget.labelColor ??
                                          colorScheme.onPrimary,
                                      strokeWidth: 2,
                                    ),
                                  ),
                                  10.width,
                                  Text(
                                    'Please wait...',
                                    style: textTheme.labelMedium!.copyWith(
                                      color:
                                          widget.labelColor ??
                                          colorScheme.onPrimary,
                                      fontSize: widget.fontSize ?? 12.sp,
                                      fontWeight:
                                          widget.fontWeight ?? FontWeight.bold,
                                    ),
                                  ),
                                ],
                              )
                              : Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  if (widget.icon != null) ...[
                                    widget.icon!,
                                    const SizedBox(width: 6),
                                  ],
                                  child, // same text widget as before
                                ],
                              ),
                    ),
                ),
              ),
             
            ),
          ),
        ),
      ),
    );
  }
}
