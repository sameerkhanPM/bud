import 'dart:math';

import 'package:flutter/material.dart';

import 'smooth_rectangle_border.dart';

class SmoothClipRRect extends StatelessWidget {
  final BorderRadius borderRadius;

  final double smoothness;

  final BorderSide side;

  final Widget child;

  const SmoothClipRRect({
    super.key,
    this.smoothness = 0.6,
    this.borderRadius = BorderRadius.zero,
    this.side = BorderSide.none,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    var shaper = SmoothRectangleBorder(
      smoothness: smoothness,
      borderRadius: borderRadius - BorderRadius.circular(side.width),
    );
    return CustomPaint(
      foregroundPainter: _BorderPainter(side, borderRadius, shaper),
      child: Padding(
        padding: EdgeInsets.all(max(0.0, side.width - 1)),
        child: ClipPath(
          clipper: ShapeBorderClipper(shape: shaper),
          child: child,
        ),
      ),
    );
  }
}

class _BorderPainter extends CustomPainter {
  final BorderSide side;
  final BorderRadius borderRadius;
  final SmoothRectangleBorder shaper;

  _BorderPainter(this.side, this.borderRadius, this.shaper);
  @override
  void paint(Canvas canvas, Size size) {
    if (side != BorderSide.none &&
        side.style == BorderStyle.solid &&
        side.width > 0) {
      final Path path = shaper.getPath(
        borderRadius.toRRect(Offset.zero & size).deflate(side.width / 2),
      );
      final Paint paint = side.toPaint()..isAntiAlias = true;
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _BorderPainter old) {
    return old.side != side ||
        old.borderRadius != borderRadius ||
        old.shaper != shaper;
  }
}
