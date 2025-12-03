
import 'package:flutter/material.dart';

import 'smooth_rectangle_border.dart';

class SmoothCard extends Card {
  final BorderRadiusGeometry borderRadius;

  final double smoothness;

  final BorderSide side;

  SmoothCard({
    super.key,
    this.smoothness = 0.6,
    this.borderRadius = BorderRadius.zero,
    this.side = BorderSide.none,
    super.child,
    super.color,
    super.shadowColor,
    super.elevation,
    super.borderOnForeground,
    super.margin,
    super.semanticContainer,
  }) : super(
         clipBehavior: Clip.antiAlias,
         shape: SmoothRectangleBorder(
           side: side,
           borderRadius: borderRadius,
           smoothness: smoothness,
         ),
       );
}
