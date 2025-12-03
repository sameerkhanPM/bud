import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';

class PrimaryAnimatedList extends StatelessWidget {
  final List<Widget> children;
  final Duration? duration;
  final MainAxisAlignment? mainAxisAlignment;
  final MainAxisSize? mainAxisSize;
  final CrossAxisAlignment? crossAxisAlignment;
  final AxisDirection? axisDirection;
  

  final double? spacing;
  const PrimaryAnimatedList({
    super.key,
    required this.children,
    this.duration,
    this.mainAxisAlignment,
    this.mainAxisSize,
    this.crossAxisAlignment,
    this.spacing,
    this.axisDirection = AxisDirection.up,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: crossAxisAlignment ?? CrossAxisAlignment.center,
      mainAxisAlignment: mainAxisAlignment ?? MainAxisAlignment.start,
      mainAxisSize: mainAxisSize ?? MainAxisSize.max,
      spacing: spacing ?? 0.0,
      children: AnimationConfiguration.toStaggeredList(
        duration: duration ?? const Duration(milliseconds: 600),
        childAnimationBuilder: (widget) => SlideAnimation(
          verticalOffset: axisDirection == AxisDirection.up ? 50.0 : -50.0,
          child: FadeInAnimation(child: widget),
        ),
        children: children,
      ),
    );
  }
}
