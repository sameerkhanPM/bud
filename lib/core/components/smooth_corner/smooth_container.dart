import 'package:flutter/material.dart';

import 'smooth_rectangle_border.dart';

class SmoothContainer extends Container {
  final BorderRadiusGeometry borderRadius;

  final double smoothness;

  final BorderSide side;

  SmoothContainer({
    super.key,
    this.smoothness = 0.6,
    this.borderRadius = BorderRadius.zero,
    this.side = BorderSide.none,
    super.child,
    super.width,
    super.height,
    super.alignment,
    EdgeInsetsGeometry? padding,
    Color? color,
    super.foregroundDecoration,
    super.constraints,
    super.margin,
    super.transform,
    super.transformAlignment,
  }) : super(
         padding: padding ?? EdgeInsets.all(side.width),
         decoration: ShapeDecoration(
           shape: SmoothRectangleBorder(
             side: side,
             borderRadius: borderRadius,
             smoothness: smoothness,
           ),
           color: color,
         ),
       );
}
